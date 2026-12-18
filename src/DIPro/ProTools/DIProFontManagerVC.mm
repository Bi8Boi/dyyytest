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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r3 = DYMsg(objc_getClass("DIProAudioBannerTarget"), @selector(new));
    g_data_0x88dbe0 = r3;
    r4 = DYMsg(g_data_0x88dbe0, @selector(setUrlStr:), arg0[0x20]);
    r5 = DYMsg(g_data_0x88dbe0, @selector(setAuthor:), arg0[0x28]);
    r6 = DYMsg(r2, @selector(safeAreaInsets));
    r7 = DYMsg(r2, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, v30, arg0[0x28], arg3);
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, -40, ((d0 + 8) + -40), d3));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg0[0x28], arg3);
    r11 = DYMsg(r9, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(r9, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerRadius:), 22);
    r14 = DYMsg(r9, @selector(layer));
    r15 = DYMsg(r14, @selector(setBorderWidth:), 0.7);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, arg3);
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = DYMsg(r9, @selector(layer));
    r19 = DYMsg(r18, @selector(setBorderColor:), r17);
    r20 = DYMsg(r9, @selector(layer));
    r21 = DYMsg(r20, @selector(setZPosition:), r17);
    r22 = DYMsg(r9, @selector(setAlpha:), 0.0);
    r23 = DYMsg(r9, @selector(bounds));
    r24 = DYCallSDK(CGRectGetWidth, r23, v30, r17, arg3);
    r25 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, (0.0 + -122), d3));
    r26 = DYMsg(r25, @selector(setText:), @"检测到评论区语音");
    r27 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r28 = DYMsg(r25, @selector(setTextColor:), r27);
    r29 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r27, arg3);
    r30 = DYMsg(r25, @selector(setFont:), r29);
    r31 = DYMsg(r9, @selector(addSubview:), r25);
    r32 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r33 = DYMsg(r9, @selector(bounds));
    r34 = DYCallSDK(CGRectGetWidth, r33, v30, 1, arg3);
    r35 = DYMsg(r32, @selector(setFrame:), CGRectMake((13.5 + -102), 7, 62, 30));
    r36 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r37 = DYMsg(r32, @selector(setBackgroundColor:), r36);
    r38 = DYMsg(r32, @selector(layer));
    r39 = DYMsg(r38, @selector(setCornerRadius:), 15);
    r40 = DYMsg(r32, @selector(setTitle:forState:), @"保存", 0);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r42 = DYMsg(r32, @selector(setTitleColor:forState:), r41, 0);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r41, 0);
    r44 = DYMsg(r32, @selector(titleLabel));
    r45 = DYMsg(r44, @selector(setFont:), r43);
    r46 = DYMsg(r32, @selector(addTarget:action:forControlEvents:), g_data_0x88dbe0, @selector(onSaveTap), 64);
    r47 = DYMsg(r9, @selector(addSubview:), r32);
    r48 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r49 = DYMsg(r9, @selector(bounds));
    r50 = DYCallSDK(CGRectGetWidth, r49, v30, 1, @selector(onSaveTap));
    r51 = DYMsg(r48, @selector(setFrame:), CGRectMake((13 + -36), 7, 30, 30));
    r52 = DYMsg(r48, @selector(setTitle:forState:), @"×", 0);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"×", 0);
    r54 = DYMsg(r48, @selector(setTitleColor:forState:), r53, 0);
    r55 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r53, 0);
    r56 = DYMsg(r48, @selector(titleLabel));
    r57 = DYMsg(r56, @selector(setFont:), r55);
    r58 = DYMsg(r48, @selector(addTarget:action:forControlEvents:), g_data_0x88dbe0, @selector(onCloseTap), 64);
    r59 = DYMsg(r9, @selector(addSubview:), r48);
    r60 = DYMsg(r2, @selector(addSubview:), r9);
    g_data_0x88dbd8 = r9;
    r61 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x28, @selector(onCloseTap));
    r62 = DYCallSDK(dispatch_time, 0, 0x10c388d00, &local_0x28, @selector(onCloseTap));
    r63 = DYCallSDK(dispatch_after, r62, dispatch_main_q, &local_0x0, @selector(onCloseTap));
    return r2;

label_0x1e6ec0: ;
    return (DYVal)DYVal();
}

// [0x1e6ecc..0x1e6ed0]
DYVal hook_or_fn_0x1e6ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setAlpha:), 1);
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
    r2 = DYMsg(objc_getClass("DIProVoiceHubVC"), @selector(new));
    r3 = DYMsg(r2, @selector(setInitialTab:), arg1);
    r4 = DYMsg(r2, @selector(setPackListOnlySheet:), 0);
    r5 = DYMsg(r1, @selector(navigationController));
    if (!r5) goto label_0x1e6fa0;
    r6 = DYMsg(r1, @selector(navigationController));
    r7 = DYMsg(r6, @selector(pushViewController:animated:), r2, 1);
    goto label_0x1e7044;
    r8 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r2);
    r9 = DYMsg(r8, @selector(setNavigationBarHidden:), 1);
    r10 = DYMsg(r8, @selector(setModalPresentationStyle:), 1);
    r11 = hook_or_fn_0x038560(r10, 15, 0, 0);
    if (!r11) goto label_0x1e703c;
    r12 = DYMsg(r8, @selector(sheetPresentationController));
    if (!r12) goto label_0x1e7038;
    r13 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(mediumDetent));
    r14 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(largeDetent));
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r16 = DYMsg(r12, @selector(setDetents:), r15);
    r17 = DYMsg(r12, @selector(setPrefersGrabberVisible:), 1);
    r18 = DYMsg(r12, @selector(setPreferredCornerRadius:), 1);

label_0x1e703c: ;
    r19 = DYMsg(r1, @selector(presentViewController:animated:completion:), r8, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1e7064;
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
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController")) goto label_0x1e72e0;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(viewDidLayoutSubviews), arg2, arg3);
    if (!r1) goto label_0x1e72e0;
    r2 = DYCallSDK(method_getImplementation, r1, @selector(viewDidLayoutSubviews), arg2, arg3);
    g_data_0x88bac0 = r2;
    r3 = DYCallSDK(method_getTypeEncoding, r1, @selector(viewDidLayoutSubviews), arg2, arg3);
    DYCallSDK(class_addMethod, DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x1e72e8, r3);
    if ((DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController") & 1)) goto label_0x1e72e0;
    DYCallSDK(method_setImplementation, r1, &hook_or_fn_0x1e72e8, &hook_or_fn_0x1e72e8, r3);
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
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController");
    if (!r3) goto label_0x1e7918;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController", arg3);
    if (!(r5 & 1)) goto label_0x1e7918;
    r6 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r6) goto label_0x1e7918;
    r7 = DYMsg(arg0, @selector(view));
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
    r11 = DYMsg(r7, @selector(viewWithTag:), 0x4d9a);
    if (!(r10 & 1)) goto label_0x1e7430;
    r12 = hook_or_fn_0x1e7924(r7, @"CommentPanelCloseButton", 0);
    r13 = hook_or_fn_0x1e7924(r7, @"CommentPanelMagnifyButton", 0);
    r14 = hook_or_fn_0x1e7924(r7, @"CommentPanelShrinkButton", 0);
    if (!r13) goto label_0x1e7410;
    r15 = DYMsg(r13, @selector(isHidden));
    if (!r15) goto label_0x1e7460;

label_0x1e7410: ;
    if (!r14) goto label_0x1e7420;
    r16 = DYMsg(r14, @selector(isHidden));
    if (!(r16 & 1)) goto label_0x1e7460;
    if (r12) goto label_0x1e7464;
    goto label_0x1e78fc;

label_0x1e7430: ;
    if (!r11) goto label_0x1e790c;
    r17 = DYMsg(r11, @selector(removeFromSuperview));
    r18 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r19 = DYMsg(r18, @selector(postNotificationName:object:), @"DIProCommentWaveLayoutDidUpdate", 0);
    goto label_0x1e7908;

label_0x1e7464: ;
    r20 = DYMsg(r12, @selector(superview));
    if (!r20) goto label_0x1e78fc;
    r21 = DYMsg(r12, @selector(superview));
    r22 = DYMsg(r21, @selector(viewWithTag:), 0x4d9a);
    if (r22) goto label_0x1e74e8;
    r23 = DYMsg(objc_getClass("DIProCommentWaveBtn"), @selector(buttonWithType:), 1);
    r24 = DYMsg(r23, @selector(setTag:), 0x4d9a);
    r25 = DYMsg(r23, @selector(setClipsToBounds:), 1);
    r26 = DYMsg(r23, @selector(addTarget:action:forControlEvents:), r23, @selector(onWaveTap), 64);
    r27 = DYMsg(r21, @selector(addSubview:), r23);
    r28 = DYMsg(r12, @selector(frame));
    r29 = DYCallSDK(CGRectGetHeight, r28, r23, @selector(onWaveTap));
    if (d1 <= 10) goto label_0x1e750c;
    r30 = DYCallSDK(CGRectGetHeight, r29, r23, @selector(onWaveTap));

label_0x1e750c: ;
    if (!r18) goto label_0x1e7558;
    if (r12 == r18) goto label_0x1e7558;
    r31 = DYMsg(r18, @selector(frame));
    r32 = DYCallSDK(CGRectGetMinX, r31);
    r33 = DYCallSDK(CGRectGetMaxX, r32);

label_0x1e7558: ;
    r34 = DYCallSDK(CGRectGetMinX);
    r35 = DYCallSDK(CGRectGetMinY, r34);
    r36 = DYMsg(r23, @selector(frame));
    r37 = DYCallSDK(CGRectEqualToRect, r36);
    r38 = DYMsg(r23, @selector(setFrame:), CGRectMake(((d0 - d13) - d8), 8, d2, d3));
    r39 = DYMsg(r12, @selector(layer));
    r40 = DYMsg(r39, @selector(cornerRadius));
    if (d9 <= 1) goto label_0x1e75e4;
    r41 = DYMsg(r12, @selector(layer));
    r42 = DYMsg(r41, @selector(cornerRadius));
    goto label_0x1e75e8;

label_0x1e75e8: ;
    r43 = DYMsg(r23, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), d0);
    if (d9 <= 1) goto label_0x1e7610;

label_0x1e7610: ;
    r45 = DYMsg(r23, @selector(layer));
    r46 = DYMsg(r45, @selector(setZPosition:), v2);
    r47 = DYMsg(r12, @selector(backgroundColor));
    if (!r47) goto label_0x1e7664;
    r48 = DYMsg(r47, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x38);

label_0x1e7664: ;
    r49 = DYMsg(r21, @selector(traitCollection));
    r50 = DYMsg(r49, @selector(userInterfaceStyle));
    if (!r47) goto label_0x1e76c8;
    if (d0 <= 0.02) goto label_0x1e76c8;
    goto label_0x1e7720;

label_0x1e76c8: ;
    if (r50 != 2) goto label_0x1e76f4;
    r51 = DYMsg(v12[0xbb0], @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x1e7714;

label_0x1e76f4: ;
    r52 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x1e7714: ;
    r53 = DYMsg(r23, @selector(setBackgroundColor:), v0);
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
    r56 = DYMsg(v12[0xbb0], @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x1e7830;

label_0x1e7784: ;
    r57 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x1e7830;

label_0x1e77c4: ;
    if (r57 != 2) goto label_0x1e77fc;
    r58 = DYMsg(v12[0xbb0], @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x1e7830;

label_0x1e77fc: ;
    r59 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x1e7830: ;
    r60 = DYMsg(r23, @selector(setTintColor:), r59);
    if (!1) goto label_0x1e7844;

label_0x1e7844: ;
    if (!0) goto label_0x1e784c;

label_0x1e784c: ;
    if (!0) goto label_0x1e7858;

label_0x1e7858: ;
    if (!0) goto label_0x1e7864;

label_0x1e7864: ;
    r61 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r62 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"waveform", r61);
    r63 = DYMsg(r23, @selector(setImage:forState:), r62, 0);
    r64 = DYMsg(r21, @selector(bringSubviewToFront:), r23);
    if ((r37 & 1)) goto label_0x1e78e8;
    r65 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r66 = DYMsg(r65, @selector(postNotificationName:object:), @"DIProCommentWaveLayoutDidUpdate", 0);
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
    r1 = DYMsg(arg1, @selector(length));
    if (arg2 > 20) goto label_0x1e79ec;
    if (!r1) goto label_0x1e79ec;
    r2 = DYMsg(arg0, @selector(accessibilityIdentifier));
    r3 = DYMsg(r2, @selector(isEqualToString:), arg1);
    if (!r3) goto label_0x1e7988;
    goto label_0x1e79ec;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x1e79e4;

label_0x1e79a4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1e79b4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x1e7924((*DYVal(v8))[0], arg1, (arg2 + 1));
    if (r7) goto label_0x1e7a08;
    if ((0 + 1) < r5) goto label_0x1e79a8;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x1e79a4;

label_0x1e79e8: ;
    if (stack_chk_guard != v8) goto label_0x1e7a10;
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
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1e914c, arg2, arg3);
}

// [0x1e9044..0x1e914c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1e9044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1e90b8;
    r3 = DYMsg(r1, @selector(hasCustomFont));
    if (!r3) goto label_0x1e90b8;
    r4 = DYMsg(r1, @selector(customFontPostScriptName));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1e9144;
    r6 = DYMsg(r1, @selector(customFontPostScriptName));
    r7 = DYMsg(r6, @selector(copy));
    goto label_0x1e90c0;

label_0x1e90b8: ;
    g_data_0x88dc58 = 0;
    if (!0) goto label_0x1e90e0;

label_0x1e90e0: ;
    r8 = DYMsg(r1, @selector(globalFontScale));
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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r3) goto label_0x1e9248;

label_0x1e91a8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1e91b8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x1e91b8: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x1e9230;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x1e922c;

label_0x1e91f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1e9200;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x1e9214;
    r11 = hook_or_fn_0x1e9260((*DYVal(v8))[0], 0);
    if ((0 + 1) < r8) goto label_0x1e91f4;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r12) goto label_0x1e91f0;
    if ((0 + 1) < r3) goto label_0x1e91ac;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r13) goto label_0x1e91a8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1e925c;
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
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e9330;
    r3 = DYMsg(arg0, @selector(font));
    r4 = hook_or_fn_0x1e94a4(arg0, r3, v30, arg3);
    if (!r4) goto label_0x1e92dc;
    return (g_data_0x88b660)(0x88b660, r3, v30, arg3);
    g_data_0x88b660 = 1;
    r5 = DYMsg(arg0, @selector(setFont:), r4);
    g_data_0x88b660 = 0;

label_0x1e92dc: ;
    r6 = DYMsg(arg0, @selector(attributedText));
    r7 = hook_or_fn_0x1e9650(r6);
    if (!r7) goto label_0x1e930c;
    r8 = DYMsg(arg0, @selector(setAttributedText:), r7);

label_0x1e9314: ;

label_0x1e9318: ;
    if (stack_chk_guard != v8) goto label_0x1e94a0;
    return arg0;

label_0x1e9330: ;
    r9 = DYMsg(objc_getClass("UITextField"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
    if (!(r10 & 1)) goto label_0x1e9388;
    r11 = DYMsg(arg0, @selector(font));
    r12 = hook_or_fn_0x1e94a4(arg0, r11);
    if (!r12) goto label_0x1e9310;
    return (g_data_0x88b660)(0x88b660, r11);
    g_data_0x88b660 = 1;
    r13 = DYMsg(arg0, @selector(setFont:), r12);
    g_data_0x88b660 = 0;
    goto label_0x1e9310;

label_0x1e9388: ;
    r14 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, arg0, r14);
    if ((r15 & 1)) goto label_0x1e929c;
    if (!DYCallSDK(NSClassFromString, @"YYLabel")) goto label_0x1e944c;
    r16 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"YYLabel"));
    if (!(r16 & 1)) goto label_0x1e944c;
    r17 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(font));
    if (!(r17 & 1)) goto label_0x1e9408;
    r18 = DYMsg(arg0, @selector(font));
    r19 = hook_or_fn_0x1e94a4(arg0, r18);
    if (!r19) goto label_0x1e9404;
    return (g_data_0x88b660)(0x88b660, r18);
    g_data_0x88b660 = 1;
    r20 = DYMsg(arg0, @selector(setFont:), r19);
    g_data_0x88b660 = 0;

label_0x1e9408: ;
    r21 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r21 & 1)) goto label_0x1e9314;
    r22 = DYMsg(arg0, @selector(attributedText));
    r23 = hook_or_fn_0x1e9650(r22, @selector(attributedText));
    if (!r23) goto label_0x1e9310;
    r24 = DYMsg(arg0, @selector(setAttributedText:), r23);
    goto label_0x1e9310;
    r25 = DYMsg(arg0, @selector(subviews));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r26) goto label_0x1e9498;

label_0x1e9468: ;
    if ((*DYVal(v8)) == @selector(arrayWithObject:)) goto label_0x1e9478;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = hook_or_fn_0x1e9260((*DYVal(v8))[0], (r23 + 1));
    if ((0 + 1) < r26) goto label_0x1e946c;
    r29 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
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
    r1 = DYMsg(arg1, @selector(fontName));
    r2 = hook_or_fn_0x1e99a4(r1, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e94fc;
    goto label_0x1e963c;

label_0x1e94fc: ;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be21);
    if (!r3) goto label_0x1e9528;
    r4 = DYMsg(r3, @selector(doubleValue));
    goto label_0x1e9564;
    r5 = DYMsg(arg1, @selector(pointSize));
    if (d8 <= 0.5) goto label_0x1e9564;
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.5);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be21, r6, 1);
    if (d8 <= 0.5) goto label_0x1e95f0;
    if (!(g_data_0x88be22 & 1)) goto label_0x1e95e0;
    r8 = DYMsg(g_data_0x88dc58, @selector(length));
    if (!r8) goto label_0x1e95e0;
    r9 = DYMsg(arg1, @selector(fontName));
    r10 = DYMsg(r9, @selector(isEqualToString:), g_data_0x88dc58);
    if (!r10) goto label_0x1e9610;
    r11 = DYMsg(arg1, @selector(pointSize));
    if (d9 > 0.25) goto label_0x1e95f0;
    goto label_0x1e9614;
    r12 = DYMsg(arg1, @selector(pointSize));
    if (0.25 <= 0.25) goto label_0x1e95f8;

label_0x1e95f0: ;
    goto label_0x1e9638;
    g_data_0x88b660 = 1;
    r13 = DYMsg(arg1, @selector(fontWithSize:), v2);
    goto label_0x1e9630;
    g_data_0x88b660 = 1;
    r14 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), g_data_0x88dc58, v3);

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
    if (((*DYVal(r1)) & 1)) goto label_0x1e9760;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x1e9740;
    r3 = DYMsg(arg0, @selector(length));
    r4 = DYMsg(arg0, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSFontAttributeName), 0, r3, 0);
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
    r1 = DYMsg(objc_getClass("UIFont"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1e9808;
    r3 = hook_or_fn_0x1e9814(arg1, r1, arg2, arg3);
    if (!r3) goto label_0x1e9804;
    if (arg0[0x28][0x8][0x28]) goto label_0x1e97e8;
    r4 = DYMsg(arg0[0x20], @selector(mutableCopy));
    *(arg0[0x28][0x8] + 0x28) = r4;
    r5 = DYMsg(arg0[0x28][0x8][0x28], @selector(addAttribute:value:range:), DYVal(NSFontAttributeName), r3, arg2);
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
    r1 = DYMsg(arg0, @selector(fontName));
    r2 = DYMsg(r1, @selector(isEqualToString:), g_data_0x88dc58);
    if (!(r2 & 1)) goto label_0x1e9880;

label_0x1e986c: ;
    return 0;

label_0x1e9880: ;
    r3 = DYMsg(arg0, @selector(fontName));
    r4 = hook_or_fn_0x1e98e0(r3);
    if (!r4) goto label_0x1e98a4;
    goto label_0x1e98c8;

label_0x1e98a4: ;
    r5 = DYMsg(arg0, @selector(familyName));
    r6 = hook_or_fn_0x1e98e0(r5);
    if (!r6) goto label_0x1e986c;
    r7 = DYMsg(arg0, @selector(pointSize));
    r8 = hook_or_fn_0x1e9930(r7);
    goto label_0x1e9870;

label_0x1e9870: ;
label_0x1e98c8: ;
    return (DYVal)DYVal();
}

// [0x1e98e0..0x1e9930]
DYVal hook_or_fn_0x1e98e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1e990c;
    r2 = DYMsg(g_data_0x88dc58, @selector(length));
    if (!r2) goto label_0x1e990c;
    r3 = DYMsg(arg0, @selector(isEqualToString:), g_data_0x88dc58);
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
    if (d8 <= 0.5) goto label_0x1e999c;
    if (!(g_data_0x88be22 & 1)) goto label_0x1e999c;
    if ((g_data_0x88b660 & 1)) goto label_0x1e999c;
    r1 = DYMsg(g_data_0x88dc58, @selector(length));
    if (!r1) goto label_0x1e999c;
    g_data_0x88b660 = 1;
    r2 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), g_data_0x88dc58, arg3);
    g_data_0x88b660 = 0;

label_0x1e999c: ;
    return v0;
}

// [0x1e99a4..0x1e9aa8]
DYVal hook_or_fn_0x1e99a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1e9a80;
    r2 = DYMsg(arg0, @selector(lowercaseString));
    r3 = DYMsg(r2, @selector(containsString:), @"icon");
    if ((r3 & 1)) goto label_0x1e9a74;
    r4 = DYMsg(r2, @selector(containsString:), @"emoji");
    if ((r4 & 1)) goto label_0x1e9a74;
    r5 = DYMsg(r2, @selector(containsString:), @"symbol");
    if ((r5 & 1)) goto label_0x1e9a74;
    r6 = DYMsg(r2, @selector(containsString:), @"awesome");
    if ((r6 & 1)) goto label_0x1e9a74;
    r7 = DYMsg(r2, @selector(containsString:), @"glyph");
    if ((r7 & 1)) goto label_0x1e9a74;
    r8 = DYMsg(r2, @selector(containsString:), @"zapf");
    if ((r8 & 1)) goto label_0x1e9a74;
    r9 = DYMsg(r2, @selector(containsString:), @"wingding");
    if ((r9 & 1)) goto label_0x1e9a74;
    r10 = DYMsg(r2, @selector(containsString:), @"webding");
    if ((r10 & 1)) goto label_0x1e9a74;
    r11 = DYMsg(r2, @selector(containsString:), @"dingbat");
    if ((r11 & 1)) goto label_0x1e9a74;
    r12 = DYMsg(r2, @selector(containsString:), @"duxfont");
    if (!(r12 & 1)) goto label_0x1e9a94;

label_0x1e9a74: ;
    goto label_0x1e9a84;

label_0x1e9a80: ;
    return 0;

label_0x1e9a94: ;
    r13 = DYMsg(r2, @selector(containsString:), @"lastresort");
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProFontManagerVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x1e7a60..0x1e7d7c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x78;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProFontManagerVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"+ 导入", self, @selector(onImportFont));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"字体管理", r4);
    self->_topBarView = r5;
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(addSubview:), self->_topBarView);
    r8 = DYMsg(self->_topBarView, @selector(topAnchor));
    r9 = DYMsg(self, @selector(view));
    r10 = DYMsg(r9, @selector(topAnchor));
    r11 = DYMsg(r8, @selector(constraintEqualToAnchor:), r10);
    r12 = DYMsg(self->_topBarView, @selector(leadingAnchor));
    r13 = DYMsg(self, @selector(view));
    r14 = DYMsg(r13, @selector(leadingAnchor));
    r15 = DYMsg(r12, @selector(constraintEqualToAnchor:), r14);
    r16 = DYMsg(self->_topBarView, @selector(trailingAnchor));
    r17 = DYMsg(self, @selector(view));
    r18 = DYMsg(r17, @selector(trailingAnchor));
    r19 = DYMsg(r16, @selector(constraintEqualToAnchor:), r18);
    r20 = DYMsg(self->_topBarView, @selector(bottomAnchor));
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(safeAreaLayoutGuide));
    r23 = DYMsg(r22, @selector(topAnchor));
    r24 = DYMsg(r20, @selector(constraintEqualToAnchor:constant:), r23, @"字体管理");
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 4);
    r26 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r25);
    r27 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, 4);
    self->_tableView = r27;
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), self->_tableView);
    r29 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r30 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), self->_tableView);
    r33 = DYMsg(self, @selector(view));
    r34 = DYMsg(r33, @selector(bringSubviewToFront:), self->_topBarView);
    r35 = DYMsg(self, @selector(reloadFonts));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1e7d78;
    return;

label_0x1e7d78: ;
    return;
}

// [0x1e7d7c..0x1e7e58]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProFontManagerVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self, @selector(topBarView));
    r9 = DYMsg(r8, @selector(frame));
    r10 = DYCallSDK(CGRectGetMaxY, r9, @selector(viewDidLayoutSubviews));
    if (d10 <= 44) goto label_0x1e7e2c;
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(safeAreaInsets));

label_0x1e7e2c: ;
    r13 = DYMsg(self, @selector(tableView));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    return;
}

// [0x1e7e58..0x1e7ec4]
- (void)reloadFonts {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(importedFontList));
    r3 = DYMsg(self, @selector(setFonts:), ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)));
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(reloadData));
    return;
}

// [0x1e7ec4..0x1e7fb4]
- (void)onImportFont {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(r1, @selector(addObject:), DYVal(UTTypeFont));
    r3 = DYMsg(@[@"ttf", @"otf", @"ttc"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x1e7f70;

label_0x1e7f28: ;
    if ((*DYVal(v8)) == DYVal(UTTypeFont)) goto label_0x1e7f38;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"ttf", @"otf", @"ttc"]);
    r5 = DYMsg(objc_getClass("UTType"), @selector(typeWithFilenameExtension:), (*DYVal(v8))[0]);
    if (!r5) goto label_0x1e7f58;
    r6 = DYMsg(r1, @selector(addObject:), r5);
    if ((0 + 1) < r3) goto label_0x1e7f2c;
    r7 = DYMsg(@[@"ttf", @"otf", @"ttc"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x1e7f28;

label_0x1e7f70: ;
    r8 = DYMsg(DYMsg(objc_getClass("UIDocumentPickerViewController"), @selector(alloc)), @selector(initForOpeningContentTypes:asCopy:), r1, 1);
    r9 = DYMsg(r8, @selector(setDelegate:), self);
    r10 = DYMsg(r8, @selector(setAllowsMultipleSelection:), 0);
    r11 = DYMsg(self, @selector(presentViewController:animated:completion:), r8, 1, 0);
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x1e7fb0;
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
    r1 = DYMsg(didPickDocumentsAtURLs, @selector(firstObject));
    if (!r1) goto label_0x1e8084;
    r2 = DYMsg(r1, @selector(startAccessingSecurityScopedResource));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(importCustomFontFromURL:errorMessage:), r1, &local_0x18);
    if (!r2) goto label_0x1e8024;
    r5 = DYMsg(r1, @selector(stopAccessingSecurityScopedResource));

label_0x1e8024: ;
    r6 = hook_or_fn_0x1e9020();
    r7 = DYMsg(self, @selector(reloadFonts));
    r8 = hook_or_fn_0x4b5278(r7);
    if (!r4) goto label_0x1e8048;
    r9 = hook_or_fn_0x367a24(@"字体已导入，请重启生效");
    goto label_0x1e8080;
    r10 = DYMsg(0, @selector(length));
    if (!r10) goto label_0x1e8080;
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), self, @"exclamationmark.triangle", @"字体导入失败", 0, @"知道了", 0, @selector(iconOnlyMode), v9);
    return;

label_0x1e8048: ;
label_0x1e8080: ;
label_0x1e8084: ;
    return;
}

// [0x1e8090..0x1e8128]
- (void)onScaleStep:(id)onScaleStep {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(onScaleStep, @selector(selectedSegmentIndex));
    if (((r1 >> 63) & 1)) goto label_0x1e8120;
    r2 = DYMsg(@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)], @selector(count));
    if (r1 >= r2) goto label_0x1e8120;
    r3 = DYMsg(@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)], @selector(objectAtIndexedSubscript:), r1);
    r4 = DYMsg(r3, @selector(doubleValue));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setGlobalFontScale:), r1);
    r7 = hook_or_fn_0x1e9020(r3, r1);
    DYMsg(self, @selector(reloadFonts));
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
    r1 = DYMsg(self, @selector(fonts));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已导入字体（%lu）");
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
    r1 = DYMsg(self, @selector(fonts));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
    return 2;

label_0x1e81c4: ;
    return (NSInteger)DYVal();
}

// [0x1e81c8..0x1e821c]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(heightForRowAtIndexPath, @selector(section));
    if (r1) goto label_0x1e8200;
    r2 = DYMsg(heightForRowAtIndexPath, @selector(row));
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r2) goto label_0x1e88e0;
    r3 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r3 != 1) goto label_0x1e88e0;
    r4 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"InsFontScaleCell");
    if (r4) goto label_0x1e8788;
    r5 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, @"InsFontScaleCell");
    r6 = DYMsg(r5, @selector(setSelectionStyle:), 0);
    r7 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r8 = DYMsg(r7, @selector(setTag:), 901);
    r9 = DYMsg(r7, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @"InsFontScaleCell");
    r11 = DYMsg(r7, @selector(setFont:), r10);
    r12 = DYMsg(r7, @selector(setText:), @"字号缩放");
    r13 = DYMsg(r5, @selector(contentView));
    r14 = DYMsg(r13, @selector(addSubview:), r7);
    r15 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r16 = DYMsg(r15, @selector(setTag:), 902);
    r17 = DYMsg(r15, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @"InsFontScaleCell");
    r19 = DYMsg(r15, @selector(setFont:), r18);
    r20 = DYMsg(r15, @selector(setTextAlignment:), 2);
    r21 = DYMsg(r5, @selector(contentView));
    r22 = DYMsg(r21, @selector(addSubview:), r15);
    r23 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"90%", @"95%", @"100%", @"105%", @"110%", @"115%"]);
    r24 = DYMsg(r23, @selector(setTag:), 903);
    r25 = DYMsg(r23, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r26 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @"InsFontScaleCell");
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x80), 1);
    r28 = DYMsg(r23, @selector(setTitleTextAttributes:forState:), r27, 0);
    r29 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r27, 0);
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0x90), 1);
    r31 = DYMsg(r23, @selector(setTitleTextAttributes:forState:), r30, 4);
    r32 = DYMsg(r23, @selector(addTarget:action:forControlEvents:), self, @selector(onScaleStep:), 0x1000);
    r33 = DYMsg(r5, @selector(contentView));
    r34 = DYMsg(r33, @selector(addSubview:), r23);
    r35 = DYMsg(r7, @selector(leadingAnchor));
    r36 = DYMsg(r5, @selector(contentView));
    r37 = DYMsg(r36, @selector(leadingAnchor));
    r38 = DYMsg(r35, @selector(constraintEqualToAnchor:constant:), r37, @selector(onScaleStep:));
    r39 = DYMsg(r7, @selector(topAnchor));
    r40 = DYMsg(r5, @selector(contentView));
    r41 = DYMsg(r40, @selector(topAnchor));
    r42 = DYMsg(r39, @selector(constraintEqualToAnchor:constant:), r41, @selector(onScaleStep:));
    r43 = DYMsg(r39, @selector(trailingAnchor));
    r44 = DYMsg(r5, @selector(contentView));
    r45 = DYMsg(r44, @selector(trailingAnchor));
    r46 = DYMsg(r43, @selector(constraintEqualToAnchor:constant:), r45, @selector(onScaleStep:));
    r47 = DYMsg(r39, @selector(centerYAnchor));
    r48 = DYMsg(r7, @selector(centerYAnchor));
    r49 = DYMsg(r47, @selector(constraintEqualToAnchor:), r48);
    r50 = DYMsg(r23, @selector(leadingAnchor));
    r51 = DYMsg(r5, @selector(contentView));
    r52 = DYMsg(r51, @selector(leadingAnchor));
    r53 = DYMsg(r50, @selector(constraintEqualToAnchor:constant:), r52, @selector(onScaleStep:));
    r54 = DYMsg(r23, @selector(trailingAnchor));
    r55 = DYMsg(r5, @selector(contentView));
    r56 = DYMsg(r55, @selector(trailingAnchor));
    r57 = DYMsg(r54, @selector(constraintEqualToAnchor:constant:), r56, @selector(onScaleStep:));
    r58 = DYMsg(r23, @selector(topAnchor));
    r59 = DYMsg(r7, @selector(bottomAnchor));
    r60 = DYMsg(r58, @selector(constraintEqualToAnchor:constant:), r59, @selector(onScaleStep:));
    r61 = DYMsg(r23, @selector(heightAnchor));
    r62 = DYMsg(r61, @selector(constraintEqualToConstant:), r59);
    r63 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 8);
    r64 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r63);

label_0x1e8788: ;
    r65 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r5);
    r66 = DYMsg(r5, @selector(setSelectionStyle:), 0);
    r67 = DYMsg(r5, @selector(contentView));
    r68 = DYMsg(r67, @selector(viewWithTag:), 901);
    r69 = DYMsg(r5, @selector(contentView));
    r70 = DYMsg(r69, @selector(viewWithTag:), 902);
    r71 = DYMsg(r5, @selector(contentView));
    r72 = DYMsg(r71, @selector(viewWithTag:), 903);
    r73 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r74 = DYMsg(r68, @selector(setTextColor:), r73);
    r75 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r76 = DYMsg(r70, @selector(setTextColor:), r75);
    r77 = DYMsg(r1, @selector(globalFontScale));
    r78 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前 %ld%%");
    r79 = DYMsg(r70, @selector(setText:), r78);
    r80 = DYMsg(@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)], @selector(count));
    if (0 >= r80) goto label_0x1e8ca8;
    r81 = DYMsg(r1, @selector(globalFontScale));
    r82 = DYMsg(@[@(0.9), @(0.95), @(1.0), @(1.05), @(1.1), @(1.15)], @selector(objectAtIndexedSubscript:), 0);
    r83 = DYMsg(r82, @selector(doubleValue));
    if (d8 > 0.03) goto label_0x1e8cac;
    goto label_0x1e889c;

label_0x1e88e0: ;
    r84 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"InsFontCell");
    if (r84) goto label_0x1e8914;
    r85 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"InsFontCell");

label_0x1e8914: ;
    r86 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r85);
    r87 = DYMsg(r85, @selector(setAccessoryView:), 0);
    r88 = DYMsg(r85, @selector(setAccessoryType:), 0);
    r89 = DYMsg(r85, @selector(setSelectionStyle:), 3);
    r90 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r90) goto label_0x1e89f4;
    r91 = DYMsg((0 + 1), @selector(fonts));
    r92 = DYMsg(r91, @selector(count));
    if (!r92) goto label_0x1e8aac;
    r93 = DYMsg((0 + 1), @selector(fonts));
    r94 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r95 = DYMsg(r93, @selector(objectAtIndexedSubscript:), r94);
    r96 = DYMsg(r95, @selector(objectForKeyedSubscript:), @"id");
    r97 = DYMsg(r95, @selector(objectForKeyedSubscript:), @"displayName");
    if (!r97) goto label_0x1e8afc;
    goto label_0x1e8b2c;

label_0x1e89f4: ;
    r98 = DYMsg(r85, @selector(textLabel));
    r99 = DYMsg(r98, @selector(setText:), @"跟随系统默认字体");
    return (g_data_0x88b660)(0x88b660, @"跟随系统默认字体");
    g_data_0x88b660 = 1;
    r100 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"跟随系统默认字体", v3);
    r101 = DYMsg(r85, @selector(textLabel));
    r102 = DYMsg(r101, @selector(setFont:), r100);
    g_data_0x88b660 = 0;
    r103 = DYMsg(r85, @selector(detailTextLabel));
    r104 = DYMsg(r103, @selector(setText:), @"恢复抖音原生字体");
    r105 = DYMsg(r1, @selector(hasCustomFont));
    r106 = DYMsg(r97[0xd08], @selector(makeCheckBadgeSelected:), @"恢复抖音原生字体");
    r107 = DYMsg(r85, @selector(setAccessoryView:), r106);
    goto label_0x1e8cc0;

label_0x1e8aac: ;
    r108 = DYMsg(r85, @selector(textLabel));
    r109 = DYMsg(r108, @selector(setText:), @"尚未导入自定义字体");
    r110 = DYMsg(r85, @selector(detailTextLabel));
    r111 = DYMsg(r110, @selector(setText:), @"点右上角「+ 导入」添加 .ttf / .otf 字体文件");
    r112 = DYMsg(r85, @selector(setSelectionStyle:), 0);
    goto label_0x1e8cc4;

label_0x1e8afc: ;
    r113 = DYMsg(r100, @selector(objectForKeyedSubscript:), @"fileName");
    r114 = DYMsg(r100, @selector(objectForKeyedSubscript:), @"psName");
    r115 = DYMsg(r85, @selector(textLabel));
    r116 = DYMsg(r115, @selector(setText:), ((r113 == 0) ? DYVal(@"未命名字体" ) : DYVal(r113)));
    return (g_data_0x88b660)(0x88b660, ((r113 == 0) ? DYVal(@"未命名字体" ) : DYVal(r113)));
    g_data_0x88b660 = 1;
    r117 = DYMsg(((r114 == 0) ? DYVal(@"" ) : DYVal(r114)), @selector(length));
    if (!r117) goto label_0x1e8bb4;
    r118 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), ((r114 == 0) ? DYVal(@"" ) : DYVal(r114)), v3);
    if (!r118) goto label_0x1e8bb4;
    goto label_0x1e8bd8;

label_0x1e8bb4: ;
    r119 = DYMsg(DYVal(0)[0xc20], @selector(systemFontOfSize:weight:), v2, v3);

label_0x1e8bd8: ;
    r120 = DYMsg(r85, @selector(textLabel));
    r121 = DYMsg(r120, @selector(setFont:), r119);
    if (!1) goto label_0x1e8bfc;

label_0x1e8bfc: ;
    g_data_0x88b660 = 0;
    r122 = DYMsg(r85, @selector(detailTextLabel));
    r123 = DYMsg(r122, @selector(setText:), @"预览：抖音极简美化 123456");
    r124 = DYMsg(r1, @selector(hasCustomFont));
    if (!r124) goto label_0x1e8c60;
    r125 = DYMsg(r1, @selector(activeCustomFontID));
    r126 = DYMsg(r125, @selector(isEqualToString:), @"预览：抖音极简美化 123456");
    goto label_0x1e8c64;

label_0x1e8c60: ;

label_0x1e8c64: ;
    r127 = DYMsg(objc_getClass("DAITheme"), @selector(makeCheckBadgeSelected:), v2);
    r128 = DYMsg(r85, @selector(setAccessoryView:), r127);
    if (!r124) goto label_0x1e8c8c;
    goto label_0x1e8cc4;

label_0x1e8ca8: ;
    r129 = DYMsg(((r113 == 0) ? DYVal(@"未命名字体" ) : DYVal(r113)), @selector(setSelectedSegmentIndex:), 2);

label_0x1e8cc0: ;
    if (stack_chk_guard != v8) goto label_0x1e8cf0;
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r3) goto label_0x1e8dd8;
    r4 = DYMsg(self, @selector(fonts));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x1e8e34;
    r6 = DYMsg(self, @selector(fonts));
    r7 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"id");
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x1e8e30;
    r11 = DYMsg(r2, @selector(hasCustomFont));
    if (!r11) goto label_0x1e8e10;
    r12 = DYMsg(r2, @selector(activeCustomFontID));
    r13 = DYMsg(r12, @selector(isEqualToString:), r9);
    r14 = DYMsg(r2, @selector(selectCustomFontWithID:), r9);
    r15 = hook_or_fn_0x1e9020(r14, r9, 1);
    r16 = DYMsg(self, @selector(reloadFonts));
    r17 = hook_or_fn_0x4b5278(r16, r9, 1);
    if (!(r13 & 1)) goto label_0x1e8e24;
    goto label_0x1e8e30;
    r18 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r18) goto label_0x1e8e34;
    r19 = DYMsg(r2, @selector(hasCustomFont));
    r20 = DYMsg(r2, @selector(clearCustomFont));
    r21 = hook_or_fn_0x1e9020(r20, r9, 1);
    r22 = DYMsg(self, @selector(reloadFonts));
    r23 = hook_or_fn_0x4b5278(r22, r9, 1);
    if (!r19) goto label_0x1e8e34;
    r24 = hook_or_fn_0x367a24(@"已恢复默认字体，请重启生效", r9, 1);
    goto label_0x1e8e34;
    r25 = DYMsg(r2, @selector(selectCustomFontWithID:), r19);
    r26 = hook_or_fn_0x1e9020(r25, r19, 1);
    r27 = DYMsg(self, @selector(reloadFonts));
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
    r1 = DYMsg(canEditRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x1e8e80;
    r2 = DYMsg(self, @selector(fonts));
    r3 = DYMsg(r2, @selector(count));
    goto label_0x1e8e84;

label_0x1e8e80: ;

label_0x1e8e84: ;
    return 0;
}

// [0x1e8e90..0x1e8f6c]
- (void)tableView:(id)tableView commitEditingStyle:(NSInteger)commitEditingStyle forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (commitEditingStyle != 1) goto label_0x1e8f60;
    r1 = DYMsg(forRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x1e8f60;
    r2 = DYMsg(forRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(fonts));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x1e8f60;
    r5 = DYMsg(self, @selector(fonts));
    r6 = DYMsg(forRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"id");
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1e8f5c;
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(deleteCustomFontWithID:), r8);
    r12 = hook_or_fn_0x1e9020(r10, r8, commitEditingStyle);
    r13 = DYMsg(self, @selector(reloadFonts));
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


@end
