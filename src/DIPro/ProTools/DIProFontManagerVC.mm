// ============================================================================
//  DIProFontManagerVC.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProFontManagerVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UIDocumentPickerDelegate>
//  Layout    : Binary Class @ 0x8837c0 | Instance Size: 32 bytes
//  Members   : 3 ivars, 7 properties, 23 methods, 37 helper/hook funcs
//  Pref Keys : DYInsPro_SaveCommentAudio, DYInsPro_SavedAudioList, DYInsPro_VoiceChangerEnabled, DYInsPro_VoiceChangerPitch, DYInsPro_VoiceChangerPreset, DYInsPro_VoiceChangerRate, DYInsPro_VoicePackEnabled, DYInsPro_VoicePackManage (+1 more)
//  Class Refs: AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController, DAITheme, DIProAudioBannerTarget, DIProCommentWaveBtn, DIProVoiceHubVC, NSArray, NSDictionary, NSLayoutConstraint (+26 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1e6a24..0x1e6a84]
DYVal hook_or_fn_0x1e6a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v19;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return v19;
}

// [0x1e6a84..0x1e6ecc] // Refs: DIProAudioBannerTarget, UIButton, UIColor, UIFont
DYVal hook_or_fn_0x1e6a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    double d0 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x1de16c(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x1f7600(r1, v30, arg2, arg3);
    if (!r2) goto label_0x1e6ec0;
    r3 = [DIProAudioBannerTarget new];
    g_data_0x88dbe0 = r3;
    r4 = [(id)g_data_0x88dbe0 setUrlStr:arg0[0x20]];
    r5 = [(id)g_data_0x88dbe0 setAuthor:arg0[0x28]];
    r6 = [(id)r2 safeAreaInsets];
    r7 = [(id)r2 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, v30, arg0[0x28], arg3);
    r9 = [[UIView alloc] initWithFrame:CGRectMake(20, -40, ((d0 + 8) + -40), d3)];
    r10 = [UIColor colorWithWhite:arg0[0x28] alpha:arg3];
    r11 = [(id)r9 setBackgroundColor:r10];
    r12 = [(id)r9 layer];
    r13 = [(id)r12 setCornerRadius:22];
    r14 = [(id)r9 layer];
    r15 = [(id)r14 setBorderWidth:0.7];
    r16 = [UIColor colorWithWhite:r10 alpha:arg3];
    r17 = [(id)r16 CGColor];
    r18 = [(id)r9 layer];
    r19 = [(id)r18 setBorderColor:r17];
    r20 = [(id)r9 layer];
    r21 = [(id)r20 setZPosition:r17];
    r22 = [(id)r9 setAlpha:0.0];
    r23 = [(id)r9 bounds];
    r24 = DY_SDK_CALL(CGRectGetWidth, r23, v30, r17, arg3);
    r25 = [[UILabel alloc] initWithFrame:CGRectMake(16, 0.0, (0.0 + -122), d3)];
    r26 = [(id)r25 setText:@"检测到评论区语音"];
    r27 = [UIColor whiteColor];
    r28 = [(id)r25 setTextColor:r27];
    r29 = [UIFont systemFontOfSize:r27 weight:arg3];
    r30 = [(id)r25 setFont:r29];
    r31 = [(id)r9 addSubview:r25];
    r32 = [UIButton buttonWithType:1];
    r33 = [(id)r9 bounds];
    r34 = DY_SDK_CALL(CGRectGetWidth, r33, v30, 1, arg3);
    r35 = [(id)r32 setFrame:CGRectMake((13.5 + -102), 7, 62, 30)];
    r36 = [UIColor whiteColor];
    r37 = [(id)r32 setBackgroundColor:r36];
    r38 = [(id)r32 layer];
    r39 = [(id)r38 setCornerRadius:15];
    r40 = [(id)r32 setTitle:@"保存" forState:0];
    r41 = [UIColor blackColor];
    r42 = [(id)r32 setTitleColor:r41 forState:0];
    r43 = [UIFont systemFontOfSize:r41 weight:0];
    r44 = [(id)r32 titleLabel];
    r45 = [(id)r44 setFont:r43];
    r46 = [(id)r32 addTarget:g_data_0x88dbe0 action:@selector(onSaveTap) forControlEvents:64];
    r47 = [(id)r9 addSubview:r32];
    r48 = [UIButton buttonWithType:1];
    r49 = [(id)r9 bounds];
    r50 = DY_SDK_CALL(CGRectGetWidth, r49, v30, 1, @selector(onSaveTap));
    r51 = [(id)r48 setFrame:CGRectMake((13 + -36), 7, 30, 30)];
    r52 = [(id)r48 setTitle:@"×" forState:0];
    r53 = [UIColor colorWithWhite:@"×" alpha:0];
    r54 = [(id)r48 setTitleColor:r53 forState:0];
    r55 = [UIFont systemFontOfSize:r53 weight:0];
    r56 = [(id)r48 titleLabel];
    r57 = [(id)r56 setFont:r55];
    r58 = [(id)r48 addTarget:g_data_0x88dbe0 action:@selector(onCloseTap) forControlEvents:64];
    r59 = [(id)r9 addSubview:r48];
    r60 = [(id)r2 addSubview:r9];
    g_data_0x88dbd8 = r9;
    r61 = [UIView animateWithDuration:&local_0x28 animations:@selector(onCloseTap)];
    r62 = DY_SDK_CALL(dispatch_time, 0, 0x10c388d00, &local_0x28, @selector(onCloseTap));
    r63 = DY_SDK_CALL(dispatch_after, r62, dispatch_main_q, &local_0x0, @selector(onCloseTap));
    return r2;

label_0x1e6ec0: ;
    return (DYVal)DYVal();
}

// [0x1e6ecc..0x1e6ed0]
DYVal hook_or_fn_0x1e6ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setAlpha:1];
}

// [0x1e6ed0..0x1e6eec]
DYVal hook_or_fn_0x1e6ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88dbd8 == arg0[0x20]) goto label_0x1e6ee8;
    return arg0;

label_0x1e6ee8: ;
    return hook_or_fn_0x1de16c();
}

// [0x1e6eec..0x1e6f0c] // GlobalBlock struct @ 0x741d08 | Keys: DYInsPro_VoicePackManage
DYVal __global_block_invoke_0x1e6eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsPro_VoicePackManage", @"语音包列表与管理", 0, __global_block_0x1e6f0c);
}

// [0x1e6f0c..0x1e6f18] // GlobalBlock struct @ 0x741d28
DYVal __global_block_invoke_0x1e6f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1e6f18(arg2, 0, arg2, arg3);
}

// [0x1e6f18..0x1e7068] // Refs: DIProVoiceHubVC, NSArray, UINavigationController, UISheetPresentationControllerDetent
DYVal hook_or_fn_0x1e6f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    if (!arg0) goto label_0x1e6f44;
    goto label_0x1e6f58;

label_0x1e6f44: ;
    r1 = hook_or_fn_0x1f79ac();
    if (!r1) goto label_0x1e7050;
    r2 = [DIProVoiceHubVC new];
    r3 = [(id)r2 setInitialTab:arg1];
    r4 = [(id)r2 setPackListOnlySheet:0];
    r5 = [(id)r1 navigationController];
    if (!r5) goto label_0x1e6fa0;
    r6 = [(id)r1 navigationController];
    r7 = [(id)r6 pushViewController:r2 animated:1];
    goto label_0x1e7044;
    r8 = [[UINavigationController alloc] initWithRootViewController:r2];
    r9 = [(id)r8 setNavigationBarHidden:1];
    r10 = [(id)r8 setModalPresentationStyle:1];
    r11 = hook_or_fn_0x038560(r10, 15, 0, 0);
    if (!r11) goto label_0x1e703c;
    r12 = [(id)r8 sheetPresentationController];
    if (!r12) goto label_0x1e7038;
    r13 = [UISheetPresentationControllerDetent mediumDetent];
    r14 = [UISheetPresentationControllerDetent largeDetent];
    r15 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r16 = [(id)r12 setDetents:r15];
    r17 = [(id)r12 setPrefersGrabberVisible:1];
    r18 = [(id)r12 setPreferredCornerRadius:1];

label_0x1e703c: ;
    r19 = [(id)r1 presentViewController:r8 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1e7064;
    return arg0;

label_0x1e7064: ;

label_0x1e6f58: ;
label_0x1e6fa0: ;
label_0x1e7038: ;
label_0x1e7044: ;
label_0x1e7050: ;
    return (DYVal)DYVal();
}

// [0x1e7068..0x1e707c] // GlobalBlock struct @ 0x741ce8 | Keys: DYInsPro_VoicePackOneShot
DYVal __global_block_invoke_0x1e7068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsPro_VoicePackOneShot", @"语音包发完自动复位", 0, arg3);
}

// [0x1e707c..0x1e70d0] // GlobalBlock struct @ 0x741ca8 | Keys: DYInsPro_VoicePackEnabled
DYVal __global_block_invoke_0x1e707c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_VoicePackEnabled", @"评论区语音包直发", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1e70d0, 0, arg3);
    return r1;
}

// [0x1e70d0..0x1e70ec] // GlobalBlock struct @ 0x741cc8
DYVal __global_block_invoke_0x1e70d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1e37bc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e70e4;
    r2 = hook_or_fn_0x1e5c80(r1, arg1, arg2, arg3);

label_0x1e70e4: ;
    return hook_or_fn_0x4b5278();
}

// [0x1e70ec..0x1e7118] // GlobalBlock struct @ 0x741c88 | Keys: DYInsPro_VoiceChangerRate
DYVal __global_block_invoke_0x1e70ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsPro_VoiceChangerRate", @"语速调节", 0, 50);
}

// [0x1e7118..0x1e7144] // GlobalBlock struct @ 0x741c68 | Keys: DYInsPro_VoiceChangerPitch
DYVal __global_block_invoke_0x1e7118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsPro_VoiceChangerPitch", @"音调微调", 0, -1200);
}

// [0x1e7144..0x1e7160] // GlobalBlock struct @ 0x741c48 | Keys: DYInsPro_VoiceChangerPreset
DYVal __global_block_invoke_0x1e7144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsPro_VoiceChangerPreset", @"变声音色预设", @[@"原声", @"萝莉音", @"御姐音", @"大叔音", @"正太音", @"空灵回响", @"机械电音"], arg3);
}

// [0x1e7160..0x1e71b4] // GlobalBlock struct @ 0x741c08 | Keys: DYInsPro_VoiceChangerEnabled
DYVal __global_block_invoke_0x1e7160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_VoiceChangerEnabled", @"评论区 AI 录音变声", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1e71b4, 0, arg3);
    return r1;
}

// [0x1e71b4..0x1e71d0] // GlobalBlock struct @ 0x741c28
DYVal __global_block_invoke_0x1e71b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1e383c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e71c8;
    r2 = hook_or_fn_0x1e5c80(r1, arg1, arg2, arg3);

label_0x1e71c8: ;
    return hook_or_fn_0x4b5278();
}

// [0x1e71d0..0x1e71f0] // GlobalBlock struct @ 0x741bc8 | Keys: DYInsPro_SavedAudioList
DYVal __global_block_invoke_0x1e71d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsPro_SavedAudioList", @"已保存评论区语音", 0, __global_block_0x1e71f0);
}

// [0x1e71f0..0x1e71fc] // GlobalBlock struct @ 0x741be8
DYVal __global_block_invoke_0x1e71f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1e6f18(arg2, 2, arg2, arg3);
}

// [0x1e71fc..0x1e7250] // GlobalBlock struct @ 0x741b88 | Keys: DYInsPro_SaveCommentAudio
DYVal __global_block_invoke_0x1e71fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_SaveCommentAudio", @"保存评论区语音", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1e7250, 0, arg3);
    return r1;
}

// [0x1e7250..0x1e726c] // GlobalBlock struct @ 0x741ba8
DYVal __global_block_invoke_0x1e7250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1e5c3c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e7264;
    r2 = hook_or_fn_0x1e5c80(r1, arg1, arg2, arg3);

label_0x1e7264: ;
    return hook_or_fn_0x4b5278();
}

// [0x1e726c..0x1e72e8] // GlobalBlock struct @ 0x741d68 | Refs: AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController
DYVal __global_block_invoke_0x1e726c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController")) goto label_0x1e72e0;
    r1 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(viewDidLayoutSubviews), arg2, arg3);
    if (!r1) goto label_0x1e72e0;
    r2 = DY_SDK_CALL(method_getImplementation, r1, @selector(viewDidLayoutSubviews), arg2, arg3);
    g_data_0x88bac0 = r2;
    r3 = DY_SDK_CALL(method_getTypeEncoding, r1, @selector(viewDidLayoutSubviews), arg2, arg3);
    DY_SDK_CALL(class_addMethod, DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x1e72e8, r3);
    if ((DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController") & 1)) goto label_0x1e72e0;
    DY_SDK_CALL(method_setImplementation, r1, &hook_or_fn_0x1e72e8, &hook_or_fn_0x1e72e8, r3);
    g_data_0x88bac0 = r1;

label_0x1e72e0: ;
    return v0;
}

// [0x1e72e8..0x1e7924] // Refs: DIProCommentWaveBtn, NSNotificationCenter, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x1e72e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x38;
    DYVal v0, v12, v2, v3, v30, v4, v5;
    double d0 = 0.0, d1 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!g_data_0x88bac0) goto label_0x1e7314;
    return (g_data_0x88bac0)(arg0, arg1, v30, arg3);
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = [(id)r2 isEqualToString:@"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"];
    if (!r3) goto label_0x1e7918;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController", arg3);
    if (!(r5 & 1)) goto label_0x1e7918;
    r6 = [(id)arg0 isViewLoaded];
    if (!r6) goto label_0x1e7918;
    r7 = [(id)arg0 view];
    if (!r7) goto label_0x1e7910;
    r8 = hook_or_fn_0x1e37bc(r7, r4, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController", arg3);
    if ((r8 & 1)) goto label_0x1e7380;
    r9 = hook_or_fn_0x1e383c(r8, r4, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController", arg3);
    if (!(r9 & 1)) goto label_0x1e7388;

label_0x1e7380: ;
    goto label_0x1e7390;

label_0x1e7388: ;
    r10 = hook_or_fn_0x1e5c3c();

label_0x1e7390: ;
    r11 = [(id)r7 viewWithTag:0x4d9a];
    if (!(r10 & 1)) goto label_0x1e7430;
    r12 = hook_or_fn_0x1e7924(r7, @"CommentPanelCloseButton", 0);
    r13 = hook_or_fn_0x1e7924(r7, @"CommentPanelMagnifyButton", 0);
    r14 = hook_or_fn_0x1e7924(r7, @"CommentPanelShrinkButton", 0);
    if (!r13) goto label_0x1e7410;
    r15 = [(id)r13 isHidden];
    if (!r15) goto label_0x1e7460;

label_0x1e7410: ;
    if (!r14) goto label_0x1e7420;
    r16 = [(id)r14 isHidden];
    if (!(r16 & 1)) goto label_0x1e7460;
    if (r12) goto label_0x1e7464;
    goto label_0x1e78fc;

label_0x1e7430: ;
    if (!r11) goto label_0x1e790c;
    r17 = [(id)r11 removeFromSuperview];
    r18 = NSNotificationCenter.defaultCenter;
    r19 = [(id)r18 postNotificationName:@"DIProCommentWaveLayoutDidUpdate" object:0];
    goto label_0x1e7908;

label_0x1e7464: ;
    r20 = [(id)r12 superview];
    if (!r20) goto label_0x1e78fc;
    r21 = [(id)r12 superview];
    r22 = [(id)r21 viewWithTag:0x4d9a];
    if (r22) goto label_0x1e74e8;
    r23 = [DIProCommentWaveBtn buttonWithType:1];
    r24 = [(id)r23 setTag:0x4d9a];
    r25 = [(id)r23 setClipsToBounds:1];
    r26 = [(id)r23 addTarget:r23 action:@selector(onWaveTap) forControlEvents:64];
    r27 = [(id)r21 addSubview:r23];
    r28 = [(id)r12 frame];
    r29 = DY_SDK_CALL(CGRectGetHeight, r28, r23, @selector(onWaveTap));
    if (d1 <= 10) goto label_0x1e750c;
    r30 = DY_SDK_CALL(CGRectGetHeight, r29, r23, @selector(onWaveTap));

label_0x1e750c: ;
    if (!r18) goto label_0x1e7558;
    if (r12 == r18) goto label_0x1e7558;
    r31 = [(id)r18 frame];
    r32 = DY_SDK_CALL(CGRectGetMinX, r31);
    r33 = DY_SDK_CALL(CGRectGetMaxX, r32);

label_0x1e7558: ;
    r34 = DY_SDK_CALL(CGRectGetMinX);
    r35 = DY_SDK_CALL(CGRectGetMinY, r34);
    r36 = [(id)r23 frame];
    r37 = DY_SDK_CALL(CGRectEqualToRect, r36);
    r38 = [(id)r23 setFrame:CGRectMake(((d0 - d13) - d8), 8, d2, d3)];
    r39 = [(id)r12 layer];
    r40 = [(id)r39 cornerRadius];
    if (d9 <= 1) goto label_0x1e75e4;
    r41 = [(id)r12 layer];
    r42 = [(id)r41 cornerRadius];
    goto label_0x1e75e8;

label_0x1e75e8: ;
    r43 = [(id)r23 layer];
    r44 = [(id)r43 setCornerRadius:d0];
    if (d9 <= 1) goto label_0x1e7610;

label_0x1e7610: ;
    r45 = [(id)r23 layer];
    r46 = [(id)r45 setZPosition:v2];
    r47 = [(id)r12 backgroundColor];
    if (!r47) goto label_0x1e7664;
    r48 = [(id)r47 getRed:0 green:0 blue:0 alpha:&local_0x38];

label_0x1e7664: ;
    r49 = [(id)r21 traitCollection];
    r50 = [(id)r49 userInterfaceStyle];
    if (!r47) goto label_0x1e76c8;
    if (d0 <= 0.02) goto label_0x1e76c8;
    goto label_0x1e7720;

label_0x1e76c8: ;
    if (r50 != 2) goto label_0x1e76f4;
    r51 = [v12[0xbb0] colorWithWhite:v2 alpha:v3];
    goto label_0x1e7714;

label_0x1e76f4: ;
    r52 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x1e7714: ;
    r53 = [(id)r23 setBackgroundColor:v0];
    if (!(r50 != 2)) goto label_0x1e7730;

label_0x1e7730: ;
    if (!0) goto label_0x1e7738;

label_0x1e7738: ;
    r54 = hook_or_fn_0x1e37bc();
    if ((r54 & 1)) goto label_0x1e774c;
    r55 = hook_or_fn_0x1e383c(r54);
    if (!r55) goto label_0x1e77c4;

label_0x1e774c: ;
    if (r50 != 2) goto label_0x1e7784;
    r56 = [v12[0xbb0] colorWithWhite:v2 alpha:v3];
    goto label_0x1e7830;

label_0x1e7784: ;
    r57 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x1e7830;

label_0x1e77c4: ;
    if (r57 != 2) goto label_0x1e77fc;
    r58 = [v12[0xbb0] colorWithWhite:v2 alpha:v3];
    goto label_0x1e7830;

label_0x1e77fc: ;
    r59 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x1e7830: ;
    r60 = [(id)r23 setTintColor:r59];
    if (!1) goto label_0x1e7844;

label_0x1e7844: ;
    if (!0) goto label_0x1e784c;

label_0x1e784c: ;
    if (!0) goto label_0x1e7858;

label_0x1e7858: ;
    if (!0) goto label_0x1e7864;

label_0x1e7864: ;
    r61 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r62 = [UIImage systemImageNamed:@"waveform" withConfiguration:r61];
    r63 = [(id)r23 setImage:r62 forState:0];
    r64 = [(id)r21 bringSubviewToFront:r23];
    if ((r37 & 1)) goto label_0x1e78e8;
    r65 = NSNotificationCenter.defaultCenter;
    r66 = [(id)r65 postNotificationName:@"DIProCommentWaveLayoutDidUpdate" object:0];
    return arg0;

label_0x1e7314: ;
label_0x1e7420: ;
label_0x1e7460: ;
label_0x1e74e8: ;
label_0x1e75e4: ;
label_0x1e7720: ;
label_0x1e78e8: ;
label_0x1e78fc: ;
label_0x1e7908: ;
label_0x1e790c: ;
label_0x1e7910: ;
label_0x1e7918: ;
    return (DYVal)DYVal();
}

// [0x1e7924..0x1e7a14]
DYVal hook_or_fn_0x1e7924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x1e79e8;
    r1 = [(id)arg1 length];
    if (arg2 > 20) goto label_0x1e79ec;
    if (!r1) goto label_0x1e79ec;
    r2 = [(id)arg0 accessibilityIdentifier];
    r3 = [(id)r2 isEqualToString:arg1];
    if (!r3) goto label_0x1e7988;
    goto label_0x1e79ec;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x1e79e4;

label_0x1e79a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1e79b4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x1e7924((*v8)[0], arg1, (arg2 + 1));
    if (r7) goto label_0x1e7a08;
    if ((0 + 1) < r5) goto label_0x1e79a8;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x1e79a4;

label_0x1e79e8: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e7a10;
    return 0;
    goto label_0x1e79ec;

label_0x1e7a10: ;

label_0x1e7988: ;
label_0x1e79a8: ;
label_0x1e79b4: ;
label_0x1e79e4: ;
label_0x1e79ec: ;
label_0x1e7a08: ;
    return (DYVal)DYVal();
}

// [0x1e9020..0x1e9044]
DYVal hook_or_fn_0x1e9020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1e9044(arg0, arg1, arg2, arg3);
    r2 = DYins_HookGate_FlushDeferredModules(r1, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x1e914c, arg2, arg3);
}

// [0x1e9044..0x1e914c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1e9044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1e90b8;
    r3 = [(id)r1 hasCustomFont];
    if (!r3) goto label_0x1e90b8;
    r4 = [(id)r1 customFontPostScriptName];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x1e9144;
    r6 = [(id)r1 customFontPostScriptName];
    r7 = [(id)r6 copy];
    goto label_0x1e90c0;

label_0x1e90b8: ;
    g_data_0x88dc58 = 0;
    if (!0) goto label_0x1e90e0;

label_0x1e90e0: ;
    r8 = [(id)r1 globalFontScale];
    g_data_0x88a6e8 = d0;
    g_data_0x88be22 = 0;
    g_data_0x88be23 = (((d0 + -1) < 0.005) ? 0 : r2);
    return r1;

label_0x1e9144: ;
    goto label_0x1e90c0;

label_0x1e90c0: ;
    return (DYVal)DYVal();
}

// [0x1e914c..0x1e9260] // GlobalBlock struct @ 0x741de8 | Refs: UIApplication, UIWindowScene
DYVal __global_block_invoke_0x1e914c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x1e9248;

label_0x1e91a8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1e91b8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x1e91b8: ;
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x1e9230;
    r7 = [v8[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r8) goto label_0x1e922c;

label_0x1e91f0: ;
    if ((*v8) == (*v8)) goto label_0x1e9200;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] isHidden];
    if ((r10 & 1)) goto label_0x1e9214;
    r11 = hook_or_fn_0x1e9260((*v8)[0], 0);
    if ((0 + 1) < r8) goto label_0x1e91f4;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r12) goto label_0x1e91f0;
    if ((0 + 1) < r3) goto label_0x1e91ac;
    r13 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x1e91a8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1e925c;
    return r2;

label_0x1e925c: ;

label_0x1e91ac: ;
label_0x1e91f4: ;
label_0x1e9200: ;
label_0x1e9214: ;
label_0x1e922c: ;
label_0x1e9230: ;
label_0x1e9248: ;
    return (DYVal)DYVal();
}

// [0x1e9260..0x1e94a4] // Refs: UILabel, UITextField, UITextView, YYLabel
DYVal hook_or_fn_0x1e9260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1e931c;
    if (arg1 > 28) goto label_0x1e931c;
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e9330;
    r3 = [(id)arg0 font];
    r4 = hook_or_fn_0x1e94a4(arg0, r3, v30, arg3);
    if (!r4) goto label_0x1e92dc;
    return (g_data_0x88b660)(0x88b660, r3, v30, arg3);
    g_data_0x88b660 = 1;
    r5 = [(id)arg0 setFont:r4];
    g_data_0x88b660 = 0;

label_0x1e92dc: ;
    r6 = [(id)arg0 attributedText];
    r7 = hook_or_fn_0x1e9650(r6);
    if (!r7) goto label_0x1e930c;
    r8 = [(id)arg0 setAttributedText:r7];

label_0x1e9314: ;

label_0x1e9318: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e94a0;
    return arg0;

label_0x1e9330: ;
    r9 = [UITextField class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r9);
    if (!(r10 & 1)) goto label_0x1e9388;
    r11 = [(id)arg0 font];
    r12 = hook_or_fn_0x1e94a4(arg0, r11);
    if (!r12) goto label_0x1e9310;
    return (g_data_0x88b660)(0x88b660, r11);
    g_data_0x88b660 = 1;
    r13 = [(id)arg0 setFont:r12];
    g_data_0x88b660 = 0;
    goto label_0x1e9310;

label_0x1e9388: ;
    r14 = [UITextView class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r14);
    if ((r15 & 1)) goto label_0x1e929c;
    if (!DY_SDK_CALL(NSClassFromString, @"YYLabel")) goto label_0x1e944c;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"YYLabel"));
    if (!(r16 & 1)) goto label_0x1e944c;
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(font));
    if (!(r17 & 1)) goto label_0x1e9408;
    r18 = [(id)arg0 font];
    r19 = hook_or_fn_0x1e94a4(arg0, r18);
    if (!r19) goto label_0x1e9404;
    return (g_data_0x88b660)(0x88b660, r18);
    g_data_0x88b660 = 1;
    r20 = [(id)arg0 setFont:r19];
    g_data_0x88b660 = 0;

label_0x1e9408: ;
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r21 & 1)) goto label_0x1e9314;
    r22 = [(id)arg0 attributedText];
    r23 = hook_or_fn_0x1e9650(r22, @selector(attributedText));
    if (!r23) goto label_0x1e9310;
    r24 = [(id)arg0 setAttributedText:r23];
    goto label_0x1e9310;
    r25 = [(id)arg0 subviews];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r26) goto label_0x1e9498;

label_0x1e9468: ;
    if ((*v8) == @selector(arrayWithObject:)) goto label_0x1e9478;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = hook_or_fn_0x1e9260((*v8)[0], (r23 + 1));
    if ((0 + 1) < r26) goto label_0x1e946c;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r29) goto label_0x1e9468;

label_0x1e9498: ;
    goto label_0x1e9318;

label_0x1e94a0: ;

label_0x1e929c: ;
label_0x1e930c: ;
label_0x1e9310: ;
label_0x1e931c: ;
label_0x1e9404: ;
label_0x1e944c: ;
label_0x1e946c: ;
label_0x1e9478: ;
    return (DYVal)DYVal();
}

// [0x1e94a4..0x1e9650] // Refs: NSNumber, UIFont
DYVal hook_or_fn_0x1e94a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v2, v3, v30;
    double d8 = 0.0, d9 = 0.0;
    return (g_data_0x88b660)(0x88b660, arg1, v30, arg3);
    if (!arg1) goto label_0x1e963c;
    if ((g_data_0x88b660 & 1)) goto label_0x1e963c;
    r1 = [(id)arg1 fontName];
    r2 = hook_or_fn_0x1e99a4(r1, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e94fc;
    goto label_0x1e963c;

label_0x1e94fc: ;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be21);
    if (!r3) goto label_0x1e9528;
    r4 = [(id)r3 doubleValue];
    goto label_0x1e9564;
    r5 = [(id)arg1 pointSize];
    if (d8 <= 0.5) goto label_0x1e9564;
    r6 = [NSNumber numberWithDouble:0.5];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be21, r6, 1);
    if (d8 ls 0.5) goto label_0x1e95f0;
    if (!(g_data_0x88be22 & 1)) goto label_0x1e95e0;
    r8 = [(id)g_data_0x88dc58 length];
    if (!r8) goto label_0x1e95e0;
    r9 = [(id)arg1 fontName];
    r10 = [(id)r9 isEqualToString:g_data_0x88dc58];
    if (!r10) goto label_0x1e9610;
    r11 = [(id)arg1 pointSize];
    if (d9 > 0.25) goto label_0x1e95f0;
    goto label_0x1e9614;
    r12 = [(id)arg1 pointSize];
    if (0.25 <= 0.25) goto label_0x1e95f8;

label_0x1e95f0: ;
    goto label_0x1e9638;
    g_data_0x88b660 = 1;
    r13 = [(id)arg1 fontWithSize:v2];
    goto label_0x1e9630;
    g_data_0x88b660 = 1;
    r14 = [UIFont fontWithName:g_data_0x88dc58 size:v3];

label_0x1e9630: ;
    g_data_0x88b660 = 0;
    return v0;

label_0x1e9528: ;
label_0x1e9564: ;
label_0x1e95e0: ;
label_0x1e95f8: ;
label_0x1e9610: ;
label_0x1e9614: ;
label_0x1e9638: ;
label_0x1e963c: ;
    return (DYVal)DYVal();
}

// [0x1e9650..0x1e977c]
DYVal hook_or_fn_0x1e9650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x40;
    DYVal v29, v30;
    r1 = (g_data_0x88b660)(0x88b660, v30, arg2, arg3);
    if (!(g_data_0x88be22 & 1)) goto label_0x1e9760;
    if (((*r1) & 1)) goto label_0x1e9760;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x1e9740;
    r3 = [(id)arg0 length];
    r4 = [(id)arg0 enumerateAttribute:(*NSFontAttributeName) inRange:0 options:r3 usingBlock:0];
    if (g_data_0x1e979c != 1) goto label_0x1e9748;
    goto label_0x1e974c;

label_0x1e9740: ;
    goto label_0x1e9760;

label_0x1e9748: ;
    r5 = __Block_object_dispose(&local_0x40, 8);
    r6 = __Block_object_dispose((v29 - 0x50), 8);
    return 0;
    r7 = __Block_object_dispose(&local_0x40, 8);
    r8 = __Block_object_dispose((v29 - 0x50), 8);
    r9 = __Unwind_Resume(0, 8);

label_0x1e974c: ;
label_0x1e9760: ;
    return (DYVal)DYVal();
}

// [0x1e977c..0x1e9780]
DYVal hook_or_fn_0x1e977c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x1e9780..0x1e9784]
DYVal hook_or_fn_0x1e9780(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1e9784..0x1e9814] // Refs: UIFont
DYVal hook_or_fn_0x1e9784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [UIFont class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1e9808;
    r3 = hook_or_fn_0x1e9814(arg1, r1, arg2, arg3);
    if (!r3) goto label_0x1e9804;
    if (arg0[0x28][0x8][0x28]) goto label_0x1e97e8;
    r4 = [arg0[0x20] mutableCopy];
    *(arg0[0x28][0x8] + 0x28) = r4;
    r5 = [arg0[0x28][0x8][0x28] addAttribute:(*NSFontAttributeName) value:r3 range:arg2];
    *(arg0[0x30][0x8] + 0x18) = 1;

label_0x1e9808: ;
    return arg1;

label_0x1e97e8: ;
label_0x1e9804: ;
    return (DYVal)DYVal();
}

// [0x1e9814..0x1e98e0]
DYVal hook_or_fn_0x1e9814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (!arg0) goto label_0x1e9870;
    if ((g_data_0x88b660 & 1)) goto label_0x1e9870;
    if (!(g_data_0x88be22 & 1)) goto label_0x1e986c;
    r1 = [(id)arg0 fontName];
    r2 = [(id)r1 isEqualToString:g_data_0x88dc58];
    if (!(r2 & 1)) goto label_0x1e9880;

label_0x1e986c: ;
    return 0;

label_0x1e9880: ;
    r3 = [(id)arg0 fontName];
    r4 = hook_or_fn_0x1e98e0(r3);
    if (!r4) goto label_0x1e98a4;
    goto label_0x1e98c8;

label_0x1e98a4: ;
    r5 = [(id)arg0 familyName];
    r6 = hook_or_fn_0x1e98e0(r5);
    if (!r6) goto label_0x1e986c;
    r7 = [(id)arg0 pointSize];
    r8 = hook_or_fn_0x1e9930(r7);
    goto label_0x1e9870;

label_0x1e9870: ;
label_0x1e98c8: ;
    return (DYVal)DYVal();
}

// [0x1e98e0..0x1e9930]
DYVal hook_or_fn_0x1e98e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1e990c;
    r2 = [(id)g_data_0x88dc58 length];
    if (!r2) goto label_0x1e990c;
    r3 = [(id)arg0 isEqualToString:g_data_0x88dc58];
    if (!(r3 & 1)) goto label_0x1e9920;

label_0x1e990c: ;
    return 0;

label_0x1e9920: ;
    r4 = hook_or_fn_0x1e99a4(arg0);
    goto label_0x1e9910;

label_0x1e9910: ;
    return (DYVal)DYVal();
}

// [0x1e9930..0x1e99a4] // Refs: UIFont
DYVal hook_or_fn_0x1e9930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d8 = 0.0;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (d8 ls 0.5) goto label_0x1e999c;
    if (!(g_data_0x88be22 & 1)) goto label_0x1e999c;
    if ((g_data_0x88b660 & 1)) goto label_0x1e999c;
    r1 = [(id)g_data_0x88dc58 length];
    if (!r1) goto label_0x1e999c;
    g_data_0x88b660 = 1;
    r2 = [UIFont fontWithName:g_data_0x88dc58 size:arg3];
    g_data_0x88b660 = 0;

label_0x1e999c: ;
    return v0;
}

// [0x1e99a4..0x1e9aa8]
DYVal hook_or_fn_0x1e99a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1e9a80;
    r2 = [(id)arg0 lowercaseString];
    r3 = [(id)r2 containsString:@"icon"];
    if ((r3 & 1)) goto label_0x1e9a74;
    r4 = [(id)r2 containsString:@"emoji"];
    if ((r4 & 1)) goto label_0x1e9a74;
    r5 = [(id)r2 containsString:@"symbol"];
    if ((r5 & 1)) goto label_0x1e9a74;
    r6 = [(id)r2 containsString:@"awesome"];
    if ((r6 & 1)) goto label_0x1e9a74;
    r7 = [(id)r2 containsString:@"glyph"];
    if ((r7 & 1)) goto label_0x1e9a74;
    r8 = [(id)r2 containsString:@"zapf"];
    if ((r8 & 1)) goto label_0x1e9a74;
    r9 = [(id)r2 containsString:@"wingding"];
    if ((r9 & 1)) goto label_0x1e9a74;
    r10 = [(id)r2 containsString:@"webding"];
    if ((r10 & 1)) goto label_0x1e9a74;
    r11 = [(id)r2 containsString:@"dingbat"];
    if ((r11 & 1)) goto label_0x1e9a74;
    r12 = [(id)r2 containsString:@"duxfont"];
    if (!(r12 & 1)) goto label_0x1e9a94;

label_0x1e9a74: ;
    goto label_0x1e9a84;

label_0x1e9a80: ;
    return 0;

label_0x1e9a94: ;
    r13 = [(id)r2 containsString:@"lastresort"];
    goto label_0x1e9a78;

label_0x1e9a78: ;
label_0x1e9a84: ;
    return (DYVal)DYVal();
}

// [0x1e9da8..0x1e9e58]
DYVal hook_or_fn_0x1e9da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d8 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e9de4;
    goto label_0x1e9e0c;
    if (g_data_0x88be23 == 1) goto label_0x1e9e1c;

label_0x1e9dec: ;
    r2 = (g_data_0x88dc70)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d8 <= 0.5) goto label_0x1e9dec;
    if ((g_data_0x88b660 & 1)) goto label_0x1e9dec;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dc70)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1e9e0c;

label_0x1e9de4: ;
label_0x1e9e0c: ;
label_0x1e9e1c: ;
    return (DYVal)DYVal();
}

// [0x1e9e58..0x1e9f08]
DYVal hook_or_fn_0x1e9e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d8 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e9e94;
    goto label_0x1e9ebc;
    if (g_data_0x88be23 == 1) goto label_0x1e9ecc;

label_0x1e9e9c: ;
    r2 = (g_data_0x88dc78)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d8 <= 0.5) goto label_0x1e9e9c;
    if ((g_data_0x88b660 & 1)) goto label_0x1e9e9c;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dc78)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1e9ebc;

label_0x1e9e94: ;
label_0x1e9ebc: ;
label_0x1e9ecc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProFontManagerVC

@implementation DIProFontManagerVC

// [0x1e7a14..0x1e7a60]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x1e7a60..0x1e7d7c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x78;
    DYVal stack_chk_guard, v29;
    r1 = [super viewDidLoad];
    r2 = [DAITheme applyAmberStyleToViewController:self];
    r3 = [DAITheme makeTopBarPillButtonWithTitle:@"+ 导入" target:self action:@selector(onImportFont)];
    r4 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    r5 = [DAITheme buildDYinsTopBarForViewController:self title:@"字体管理" rightButtons:r4];
    self->_topBarView = r5;
    r6 = [self view];
    r7 = [(id)r6 addSubview:self->_topBarView];
    r8 = [self->_topBarView topAnchor];
    r9 = [self view];
    r10 = [(id)r9 topAnchor];
    r11 = [(id)r8 constraintEqualToAnchor:r10];
    r12 = [self->_topBarView leadingAnchor];
    r13 = [self view];
    r14 = [(id)r13 leadingAnchor];
    r15 = [(id)r12 constraintEqualToAnchor:r14];
    r16 = [self->_topBarView trailingAnchor];
    r17 = [self view];
    r18 = [(id)r17 trailingAnchor];
    r19 = [(id)r16 constraintEqualToAnchor:r18];
    r20 = [self->_topBarView bottomAnchor];
    r21 = [self view];
    r22 = [(id)r21 safeAreaLayoutGuide];
    r23 = [(id)r22 topAnchor];
    r24 = [(id)r20 constraintEqualToAnchor:r23 constant:@"字体管理"];
    r25 = [NSArray arrayWithObjects:&local_0x78 count:4];
    r26 = [NSLayoutConstraint activateConstraints:r25];
    r27 = [[UITableView alloc] initWithFrame:2 style:4];
    self->_tableView = r27;
    r28 = [DAITheme applyAmberStyleToTableView:self->_tableView];
    r29 = [self->_tableView setDataSource:self];
    r30 = [self->_tableView setDelegate:self];
    r31 = [self view];
    r32 = [(id)r31 addSubview:self->_tableView];
    r33 = [self view];
    r34 = [(id)r33 bringSubviewToFront:self->_topBarView];
    r35 = [self reloadFonts];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1e7d78;
    return;

label_0x1e7d78: ;
    return;
}

// [0x1e7d7c..0x1e7e58]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = [self topBarView];
    r9 = [(id)r8 frame];
    r10 = DY_SDK_CALL(CGRectGetMaxY, r9, @selector(viewDidLayoutSubviews));
    if (d10 <= 44) goto label_0x1e7e2c;
    r11 = [self view];
    r12 = [(id)r11 safeAreaInsets];

label_0x1e7e2c: ;
    r13 = [self tableView];
    r14 = [(id)r13 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    return;
}

// [0x1e7e58..0x1e7ec4]
- (void)reloadFonts {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 importedFontList];
    r3 = [self setFonts:((r2 == 0) ? NSArray0__struct : r2)];
    r4 = [self tableView];
    r5 = [(id)r4 reloadData];
    return;
}

// [0x1e7ec4..0x1e7fb4]
- (void)onImportFont {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [(id)r1 addObject:(*UTTypeFont)];
    r3 = [@[@"ttf", @"otf", @"ttc"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x1e7f70;

label_0x1e7f28: ;
    if ((*v8) == (*UTTypeFont)) goto label_0x1e7f38;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"ttf", @"otf", @"ttc"]);
    r5 = [UTType typeWithFilenameExtension:(*v8)[0]];
    if (!r5) goto label_0x1e7f58;
    r6 = [(id)r1 addObject:r5];
    if ((0 + 1) < r3) goto label_0x1e7f2c;
    r7 = [@[@"ttf", @"otf", @"ttc"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x1e7f28;

label_0x1e7f70: ;
    r8 = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:r1 asCopy:1];
    r9 = [(id)r8 setDelegate:self];
    r10 = [(id)r8 setAllowsMultipleSelection:0];
    r11 = [self presentViewController:r8 animated:1 completion:0];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x1e7fb0;
    return;

label_0x1e7fb0: ;

label_0x1e7f2c: ;
label_0x1e7f38: ;
label_0x1e7f58: ;
    return;
}

// [0x1e7fb4..0x1e8090]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x18;
    DYVal v9;
    r1 = didPickDocumentsAtURLs.firstObject;
    if (!r1) goto label_0x1e8084;
    r2 = [(id)r1 startAccessingSecurityScopedResource];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 importCustomFontFromURL:r1 errorMessage:&local_0x18];
    if (!r2) goto label_0x1e8024;
    r5 = [(id)r1 stopAccessingSecurityScopedResource];

label_0x1e8024: ;
    r6 = hook_or_fn_0x1e9020();
    r7 = [self reloadFonts];
    r8 = hook_or_fn_0x4b5278(r7);
    if (!r4) goto label_0x1e8048;
    r9 = hook_or_fn_0x367a24(@"字体已导入，请重启生效");
    goto label_0x1e8080;
    r10 = [0 length];
    if (!r10) goto label_0x1e8080;
    r11 = [DAITheme presentInsDialogFromViewController:self symbolName:@"exclamationmark.triangle" title:@"字体导入失败" message:0 primaryButtonTitle:@"知道了" secondaryButtonTitle:0 onPrimary:@selector(iconOnlyMode) onSecondary:v9];
    return;

label_0x1e8048: ;
label_0x1e8080: ;
label_0x1e8084: ;
    return;
}

// [0x1e8090..0x1e8128]
- (void)onScaleStep:(id)onScaleStep {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [onScaleStep selectedSegmentIndex];
    if (((r1 >> 63) & 1)) goto label_0x1e8120;
    r2 = [@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)] count];
    if (r1 >= r2) goto label_0x1e8120;
    r3 = [@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)] objectAtIndexedSubscript:r1];
    r4 = [(id)r3 doubleValue];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setGlobalFontScale:r1];
    r7 = hook_or_fn_0x1e9020(r3, r1);
    [self reloadFonts];
    return;

label_0x1e8120: ;
    return;
}

// [0x1e8128..0x1e812c]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x1e812c..0x1e8190]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    if (!titleForHeaderInSection) goto label_0x1e817c;
    r1 = [self fonts];
    r2 = [(id)r1 count];
    r3 = [NSString stringWithFormat:@"已导入字体（%lu）"];
    goto label_0x1e8184;

label_0x1e817c: ;

label_0x1e8184: ;
    return @"全局字体与缩放";
}

// [0x1e8190..0x1e8194]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return 0;
}

// [0x1e8194..0x1e81c8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    if (!numberOfRowsInSection) goto label_0x1e81c4;
    r1 = [self fonts];
    r2 = [(id)r1 count];
    return ((r2 > 1) ? r2 : (0 + 1));
    return 2;

label_0x1e81c4: ;
    return (NSInteger)DYVal();
}

// [0x1e81c8..0x1e821c]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [heightForRowAtIndexPath section];
    if (r1) goto label_0x1e8200;
    r2 = [heightForRowAtIndexPath row];
    if (r2 != 1) goto label_0x1e8200;
    goto label_0x1e820c;

label_0x1e8200: ;
    return d0;

label_0x1e820c: ;
    return (double)DYVal();
}

// [0x1e821c..0x1e8cf4]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129;
    DYVal stack_chk_guard, v2, v29, v3, v8;
    double d8 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [cellForRowAtIndexPath section];
    if (r2) goto label_0x1e88e0;
    r3 = [cellForRowAtIndexPath row];
    if (r3 != 1) goto label_0x1e88e0;
    r4 = [tableView dequeueReusableCellWithIdentifier:@"InsFontScaleCell"];
    if (r4) goto label_0x1e8788;
    r5 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:@"InsFontScaleCell"];
    r6 = [(id)r5 setSelectionStyle:0];
    r7 = [UILabel new];
    r8 = [(id)r7 setTag:901];
    r9 = [(id)r7 setTranslatesAutoresizingMaskIntoConstraints:0];
    r10 = [UIFont systemFontOfSize:0 weight:@"InsFontScaleCell"];
    r11 = [(id)r7 setFont:r10];
    r12 = [(id)r7 setText:@"字号缩放"];
    r13 = [(id)r5 contentView];
    r14 = [(id)r13 addSubview:r7];
    r15 = [UILabel new];
    r16 = [(id)r15 setTag:902];
    r17 = [(id)r15 setTranslatesAutoresizingMaskIntoConstraints:0];
    r18 = [UIFont systemFontOfSize:0 weight:@"InsFontScaleCell"];
    r19 = [(id)r15 setFont:r18];
    r20 = [(id)r15 setTextAlignment:2];
    r21 = [(id)r5 contentView];
    r22 = [(id)r21 addSubview:r15];
    r23 = [[UISegmentedControl alloc] initWithItems:@[@"90%", @"95%", @"100%", @"105%", @"110%", @"115%"]];
    r24 = [(id)r23 setTag:903];
    r25 = [(id)r23 setTranslatesAutoresizingMaskIntoConstraints:0];
    r26 = [UIFont systemFontOfSize:0 weight:@"InsFontScaleCell"];
    r27 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x80) count:1];
    r28 = [(id)r23 setTitleTextAttributes:r27 forState:0];
    r29 = [UIFont systemFontOfSize:r27 weight:0];
    r30 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0x90) count:1];
    r31 = [(id)r23 setTitleTextAttributes:r30 forState:4];
    r32 = [(id)r23 addTarget:self action:@selector(onScaleStep:) forControlEvents:0x1000];
    r33 = [(id)r5 contentView];
    r34 = [(id)r33 addSubview:r23];
    r35 = [(id)r7 leadingAnchor];
    r36 = [(id)r5 contentView];
    r37 = [(id)r36 leadingAnchor];
    r38 = [(id)r35 constraintEqualToAnchor:r37 constant:@selector(onScaleStep:)];
    r39 = [(id)r7 topAnchor];
    r40 = [(id)r5 contentView];
    r41 = [(id)r40 topAnchor];
    r42 = [(id)r39 constraintEqualToAnchor:r41 constant:@selector(onScaleStep:)];
    r43 = [(id)r39 trailingAnchor];
    r44 = [(id)r5 contentView];
    r45 = [(id)r44 trailingAnchor];
    r46 = [(id)r43 constraintEqualToAnchor:r45 constant:@selector(onScaleStep:)];
    r47 = [(id)r39 centerYAnchor];
    r48 = [(id)r7 centerYAnchor];
    r49 = [(id)r47 constraintEqualToAnchor:r48];
    r50 = [(id)r23 leadingAnchor];
    r51 = [(id)r5 contentView];
    r52 = [(id)r51 leadingAnchor];
    r53 = [(id)r50 constraintEqualToAnchor:r52 constant:@selector(onScaleStep:)];
    r54 = [(id)r23 trailingAnchor];
    r55 = [(id)r5 contentView];
    r56 = [(id)r55 trailingAnchor];
    r57 = [(id)r54 constraintEqualToAnchor:r56 constant:@selector(onScaleStep:)];
    r58 = [(id)r23 topAnchor];
    r59 = [(id)r7 bottomAnchor];
    r60 = [(id)r58 constraintEqualToAnchor:r59 constant:@selector(onScaleStep:)];
    r61 = [(id)r23 heightAnchor];
    r62 = [(id)r61 constraintEqualToConstant:r59];
    r63 = [NSArray arrayWithObjects:(v29 - 0xd0) count:8];
    r64 = [NSLayoutConstraint activateConstraints:r63];

label_0x1e8788: ;
    r65 = [DAITheme styleCell:r5];
    r66 = [(id)r5 setSelectionStyle:0];
    r67 = [(id)r5 contentView];
    r68 = [(id)r67 viewWithTag:901];
    r69 = [(id)r5 contentView];
    r70 = [(id)r69 viewWithTag:902];
    r71 = [(id)r5 contentView];
    r72 = [(id)r71 viewWithTag:903];
    r73 = [DAITheme primaryText];
    r74 = [(id)r68 setTextColor:r73];
    r75 = [DAITheme secondaryText];
    r76 = [(id)r70 setTextColor:r75];
    r77 = [(id)r1 globalFontScale];
    r78 = [NSString stringWithFormat:@"当前 %ld%%"];
    r79 = [(id)r70 setText:r78];
    r80 = [@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)] count];
    if (0 >= r80) goto label_0x1e8ca8;
    r81 = [(id)r1 globalFontScale];
    r82 = [@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)] objectAtIndexedSubscript:0];
    r83 = [(id)r82 doubleValue];
    if (d8 > 0.03) goto label_0x1e8cac;
    goto label_0x1e889c;

label_0x1e88e0: ;
    r84 = [tableView dequeueReusableCellWithIdentifier:@"InsFontCell"];
    if (r84) goto label_0x1e8914;
    r85 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"InsFontCell"];

label_0x1e8914: ;
    r86 = [DAITheme styleCell:r85];
    r87 = [(id)r85 setAccessoryView:0];
    r88 = [(id)r85 setAccessoryType:0];
    r89 = [(id)r85 setSelectionStyle:3];
    r90 = [cellForRowAtIndexPath section];
    if (!r90) goto label_0x1e89f4;
    r91 = [(0 + 1) fonts];
    r92 = [(id)r91 count];
    if (!r92) goto label_0x1e8aac;
    r93 = [(0 + 1) fonts];
    r94 = [cellForRowAtIndexPath row];
    r95 = [(id)r93 objectAtIndexedSubscript:r94];
    r96 = [(id)r95 objectForKeyedSubscript:@"id"];
    r97 = [(id)r95 objectForKeyedSubscript:@"displayName"];
    if (!r97) goto label_0x1e8afc;
    goto label_0x1e8b2c;

label_0x1e89f4: ;
    r98 = [(id)r85 textLabel];
    r99 = [(id)r98 setText:@"跟随系统默认字体"];
    return (g_data_0x88b660)(0x88b660, @"跟随系统默认字体");
    g_data_0x88b660 = 1;
    r100 = [UIFont systemFontOfSize:@"跟随系统默认字体" weight:v3];
    r101 = [(id)r85 textLabel];
    r102 = [(id)r101 setFont:r100];
    g_data_0x88b660 = 0;
    r103 = [(id)r85 detailTextLabel];
    r104 = [(id)r103 setText:@"恢复抖音原生字体"];
    r105 = [(id)r1 hasCustomFont];
    r106 = [r97[0xd08] makeCheckBadgeSelected:@"恢复抖音原生字体"];
    r107 = [(id)r85 setAccessoryView:r106];
    goto label_0x1e8cc0;

label_0x1e8aac: ;
    r108 = [(id)r85 textLabel];
    r109 = [(id)r108 setText:@"尚未导入自定义字体"];
    r110 = [(id)r85 detailTextLabel];
    r111 = [(id)r110 setText:@"点右上角「+ 导入」添加 .ttf / .otf 字体文件"];
    r112 = [(id)r85 setSelectionStyle:0];
    goto label_0x1e8cc4;

label_0x1e8afc: ;
    r113 = [(id)r100 objectForKeyedSubscript:@"fileName"];
    r114 = [(id)r100 objectForKeyedSubscript:@"psName"];
    r115 = [(id)r85 textLabel];
    r116 = [(id)r115 setText:((r113 == 0) ? @"未命名字体" : r113)];
    return (g_data_0x88b660)(0x88b660, ((r113 == 0) ? @"未命名字体" : r113));
    g_data_0x88b660 = 1;
    r117 = [((r114 == 0) ? @"" : r114) length];
    if (!r117) goto label_0x1e8bb4;
    r118 = [UIFont fontWithName:((r114 == 0) ? @"" : r114) size:v3];
    if (!r118) goto label_0x1e8bb4;
    goto label_0x1e8bd8;

label_0x1e8bb4: ;
    r119 = [0[0xc20] systemFontOfSize:v2 weight:v3];

label_0x1e8bd8: ;
    r120 = [(id)r85 textLabel];
    r121 = [(id)r120 setFont:r119];
    if (!1) goto label_0x1e8bfc;

label_0x1e8bfc: ;
    g_data_0x88b660 = 0;
    r122 = [(id)r85 detailTextLabel];
    r123 = [(id)r122 setText:@"预览：抖音极简美化 123456"];
    r124 = [(id)r1 hasCustomFont];
    if (!r124) goto label_0x1e8c60;
    r125 = [(id)r1 activeCustomFontID];
    r126 = [(id)r125 isEqualToString:@"预览：抖音极简美化 123456"];
    goto label_0x1e8c64;

label_0x1e8c60: ;

label_0x1e8c64: ;
    r127 = [DAITheme makeCheckBadgeSelected:v2];
    r128 = [(id)r85 setAccessoryView:r127];
    if (!r124) goto label_0x1e8c8c;
    goto label_0x1e8cc4;

label_0x1e8ca8: ;
    r129 = [((r113 == 0) ? @"未命名字体" : r113) setSelectedSegmentIndex:2];

label_0x1e8cc0: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e8cf0;
    return r85;

label_0x1e8cf0: ;

label_0x1e889c: ;
label_0x1e8b2c: ;
label_0x1e8c8c: ;
label_0x1e8cac: ;
label_0x1e8cc4: ;
    return (id)DYVal();
}

// [0x1e8cf4..0x1e8e44]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [TKKSConfig shared];
    r3 = [didSelectRowAtIndexPath section];
    if (!r3) goto label_0x1e8dd8;
    r4 = [self fonts];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x1e8e34;
    r6 = [self fonts];
    r7 = [didSelectRowAtIndexPath row];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [(id)r8 objectForKeyedSubscript:@"id"];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x1e8e30;
    r11 = [(id)r2 hasCustomFont];
    if (!r11) goto label_0x1e8e10;
    r12 = [(id)r2 activeCustomFontID];
    r13 = [(id)r12 isEqualToString:r9];
    r14 = [(id)r2 selectCustomFontWithID:r9];
    r15 = hook_or_fn_0x1e9020(r14, r9, 1);
    r16 = [self reloadFonts];
    r17 = hook_or_fn_0x4b5278(r16, r9, 1);
    if (!(r13 & 1)) goto label_0x1e8e24;
    goto label_0x1e8e30;
    r18 = [didSelectRowAtIndexPath row];
    if (r18) goto label_0x1e8e34;
    r19 = [(id)r2 hasCustomFont];
    r20 = [(id)r2 clearCustomFont];
    r21 = hook_or_fn_0x1e9020(r20, r9, 1);
    r22 = [self reloadFonts];
    r23 = hook_or_fn_0x4b5278(r22, r9, 1);
    if (!r19) goto label_0x1e8e34;
    r24 = hook_or_fn_0x367a24(@"已恢复默认字体，请重启生效", r9, 1);
    goto label_0x1e8e34;
    r25 = [(id)r2 selectCustomFontWithID:r19];
    r26 = hook_or_fn_0x1e9020(r25, r19, 1);
    r27 = [self reloadFonts];
    r28 = hook_or_fn_0x4b5278(r27, r19, 1);

label_0x1e8e24: ;
    r29 = hook_or_fn_0x367a24(@"已切换全局字体，请重启生效");
    return;

label_0x1e8dd8: ;
label_0x1e8e10: ;
label_0x1e8e30: ;
label_0x1e8e34: ;
    return;
}

// [0x1e8e44..0x1e8e90]
- (BOOL)tableView:(id)tableView canEditRowAtIndexPath:(id)canEditRowAtIndexPath {
    DYVal r1, r2, r3;
    r1 = [canEditRowAtIndexPath section];
    if (r1 != 1) goto label_0x1e8e80;
    r2 = [self fonts];
    r3 = [(id)r2 count];
    goto label_0x1e8e84;

label_0x1e8e80: ;

label_0x1e8e84: ;
    return 0;
}

// [0x1e8e90..0x1e8f6c]
- (void)tableView:(id)tableView commitEditingStyle:(NSInteger)commitEditingStyle forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (commitEditingStyle != 1) goto label_0x1e8f60;
    r1 = [forRowAtIndexPath section];
    if (r1 != 1) goto label_0x1e8f60;
    r2 = [forRowAtIndexPath row];
    r3 = [self fonts];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x1e8f60;
    r5 = [self fonts];
    r6 = [forRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r7 objectForKeyedSubscript:@"id"];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x1e8f5c;
    r10 = [TKKSConfig shared];
    r11 = [(id)r10 deleteCustomFontWithID:r8];
    r12 = hook_or_fn_0x1e9020(r10, r8, commitEditingStyle);
    r13 = [self reloadFonts];
    r14 = hook_or_fn_0x4b5278(r13, r8, commitEditingStyle);

label_0x1e8f60: ;
    return;

label_0x1e8f5c: ;
    return;
}

// [0x1e8f6c..0x1e8f78]
- (id)topBarView {
    return self->_topBarView;
}

// [0x1e8f78..0x1e8fa4]
- (void)setTopBarView:(id)topBarView {
    self->_topBarView = topBarView;
    return;
}

// [0x1e8fa4..0x1e8fb0]
- (id)tableView {
    return self->_tableView;
}

// [0x1e8fb0..0x1e8fdc]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1e8fdc..0x1e8fe8]
- (id)fonts {
    return self->_fonts;
}

// [0x1e8fe8..0x1e8ff4]
- (void)setFonts:(id)fonts {
    self->_fonts = fonts;
    return;
}

// [0x1e8ff4..0x1e9020]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
