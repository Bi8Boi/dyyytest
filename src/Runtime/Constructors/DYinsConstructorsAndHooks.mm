// ============================================================================
//  DYinsConstructorsAndHooks.mm
//  Subsystem : Runtime / Constructors (170 functions)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

// [0x004000..0x004090] // Keys: DYInsProgressAlwaysVisible | Refs: AWEDProgressHidePluginContainer, AWEDProgressStateChangeContainer
__attribute__((constructor)) static void DYins_Constructor_001_0x004000(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x004020;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressHidePluginContainer"), arg1, arg2, arg3);
    g_data_0x88bff8 = r2;
    DYins_GatedHookMethod("DKProgressAlwaysVisible", DYCallSDK(objc_getClass, "AWEDProgressHidePluginContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x004090, 0x88c000);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), DYCallSDK(objc_getClass, "AWEDProgressHidePluginContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x004090);
    g_data_0x88c008 = r3;
    DYins_GatedHookMethod("DKProgressAlwaysVisible", DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x0040e0, 0x88c010);
    DKSettingsRegisterItemBlock(@"DYInsProgressAlwaysVisible", __global_block_0x00413c, @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x0040e0);
    return;

label_0x004020: ;
    return;
}

// [0x004220..0x0042e4] // Refs: AWEDPlayerProgressContainerView
__attribute__((constructor)) static void DYins_Constructor_002_0x004220(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x004240;
    return;

label_0x004240: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerProgressContainerView"));
    DYins_GatedHookMethod("DKProgressContainerHooks", DYCallSDK(objc_getClass, "AWEDPlayerProgressContainerView"), @selector(layoutSubviews), &hook_or_fn_0x0042e4, 0x88c020);
    DYins_GatedHookMethod("DKProgressContainerHooks", DYCallSDK(objc_getClass, "AWEDPlayerProgressContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x004358, 0x88c028);
    DYins_GatedHookMethod("DKProgressContainerHooks", DYCallSDK(objc_getClass, "AWEDPlayerProgressContainerView"), @selector(didAddSubview:), &hook_or_fn_0x0043a0, 0x88c030);
    DYins_GatedHookMethod("DKProgressContainerHooks", DYCallSDK(objc_getClass, "AWEDPlayerProgressContainerView"), @selector(setTransform:), &hook_or_fn_0x0043e8, 0x88c038);
    DYins_GatedHookMethod("DKProgressContainerHooks", DYCallSDK(objc_getClass, "AWEDPlayerProgressContainerView"), @selector(setAlpha:), &hook_or_fn_0x004468);
    return;
}

// [0x0044e4..0x004678] // Keys: DYInsProgressHide | Refs: AWEDProgressLayoutFeedStrategy, AWEFakeProgressSliderView, AWEFeedProgressSlider
__attribute__((constructor)) static void DYins_Constructor_003_0x0044e4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x004508;
    return;

label_0x004508: ;
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEDProgressLayoutFeedStrategy"), @selector(instancesRespondToSelector:), @selector(posAdjustY));
    if (!r2) goto label_0x00454c;
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressLayoutFeedStrategy"), @selector(posAdjustY));
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEDProgressLayoutFeedStrategy"), @selector(posAdjustY), &hook_or_fn_0x004678, 0x88c060);
    if (!DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x0045d0;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), DYCallSDK(objc_getClass, "AWEDProgressLayoutFeedStrategy"), @selector(posAdjustY), &hook_or_fn_0x004678);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setTransform:), &hook_or_fn_0x00470c, 0x88c078);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setFrame:), &hook_or_fn_0x0047c8, 0x88c080);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setCenter:), &hook_or_fn_0x004880, 0x88c088);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(didMoveToWindow), &hook_or_fn_0x00492c, 0x88c070);

label_0x0045d0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFakeProgressSliderView")) goto label_0x004660;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFakeProgressSliderView"));
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFakeProgressSliderView"), @selector(didMoveToWindow), &hook_or_fn_0x0049bc, 0x88c0a0);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFakeProgressSliderView"), @selector(setHidden:), &hook_or_fn_0x004a58, 0x88c0a8);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFakeProgressSliderView"), @selector(setAlpha:), &hook_or_fn_0x004a74, 0x88c0b0);
    DYins_GatedHookMethod("DKProgressOffset", DYCallSDK(objc_getClass, "AWEFakeProgressSliderView"), @selector(removeFromSuperview), &hook_or_fn_0x004a90, 0x88c098);

label_0x004660: ;
    DKSettingsRegisterItemBlock(@"DYInsProgressHide", __global_block_0x004ac8);
    return;

label_0x00454c: ;
    return;
}

// [0x00793c..0x0079e0] // Refs: AWEDProgressChapterContainer, UIDevice
__attribute__((constructor)) static void DYins_Constructor_004_0x00793c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x0079d8;
    r2 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r3 = DYMsg(r2, @selector(userInterfaceIdiom));
    if (r3 != 1) goto label_0x0079d8;
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEDProgressChapterContainer"), @selector(progressWidth), arg2, arg3);
    if (!r4) goto label_0x0079d8;
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEDProgressChapterContainer"), @selector(progressSlider), arg2, arg3);
    if (!r5) goto label_0x0079d8;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressChapterContainer"), @selector(progressSlider), arg2, arg3);
    DYins_GatedHookMethod("DKProgressPadTime", DYCallSDK(objc_getClass, "AWEDProgressChapterContainer"), @selector(progressWidth), &hook_or_fn_0x0079e0);
    return;

label_0x0079d8: ;
    return;
}

// [0x007b18..0x007b7c] // Keys: DYInsProgressPlayedOnly | Refs: AWEFeedProgressSlider
__attribute__((constructor)) static void DYins_Constructor_005_0x007b18(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x007b34;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKProgressPlayedOnly", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(layoutSubviews), &hook_or_fn_0x007b7c, 0x88c0d8);
    DKSettingsRegisterItemBlock(@"DYInsProgressPlayedOnly", __global_block_0x007bdc, @selector(layoutSubviews), &hook_or_fn_0x007b7c);
    return;

label_0x007b34: ;
    return;
}

// [0x009308..0x00943c] // Keys: DYInsProgressTimeStyle | Refs: AWEDProgressChapterContainer, AWEDProgressCoreContainer, AWEDProgressLayoutFeedStrategy, AWEFeedProgressSlider
__attribute__((constructor)) static void DYins_Constructor_006_0x009308(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x009328;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), arg1, arg2, arg3);
    g_data_0x88c100 = r2;
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), @selector(updateProgressSliderWithTime:totalDuration:), &hook_or_fn_0x00943c, 0x88c108);
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), @selector(setProgressState:), &hook_or_fn_0x0094d4, 0x88c110);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressLayoutFeedStrategy"), DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), @selector(setProgressState:), &hook_or_fn_0x0094d4);
    g_data_0x88c118 = r3;
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEDProgressLayoutFeedStrategy"), @selector(progressSliderLeftRightArea), &hook_or_fn_0x00954c, 0x88c120);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), DYCallSDK(objc_getClass, "AWEDProgressLayoutFeedStrategy"), @selector(progressSliderLeftRightArea), &hook_or_fn_0x00954c);
    g_data_0x88c128 = r4;
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setFrame:), &hook_or_fn_0x0096ac, 0x88c130);
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setAlpha:), &hook_or_fn_0x009700, 0x88c138);
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setHidden:), &hook_or_fn_0x009754, 0x88c140);
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setValue:), &hook_or_fn_0x0097a8, 0x88c148);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressChapterContainer"), DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setValue:), &hook_or_fn_0x0097a8);
    g_data_0x88c150 = r5;
    DYins_GatedHookMethod("DKProgressTime", DYCallSDK(objc_getClass, "AWEDProgressChapterContainer"), @selector(shouldFollowSliderWidthForChapterPoints), &hook_or_fn_0x009854, 0x88c158);
    DKSettingsRegisterItemBlock(@"DYInsProgressTimeStyle", __global_block_0x00988c, @selector(shouldFollowSliderWidthForChapterPoints), &hook_or_fn_0x009854);
    return;

label_0x009328: ;
    return;
}

// [0x009cb8..0x009cbc]
__attribute__((constructor)) static void DYins_Constructor_007_0x009cb8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    return;
}

// [0x00a448..0x00a524] // Refs: AWEStoryProgressContainerView
__attribute__((constructor)) static void DYins_Constructor_008_0x00a448(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00a468;
    return;

label_0x00a468: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"));
    DYins_GatedHookMethod("DKStoryProgressHooks", DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"), @selector(layoutSubviews), &hook_or_fn_0x00a524, 0x88c190);
    DYins_GatedHookMethod("DKStoryProgressHooks", DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x00a550, 0x88c198);
    DYins_GatedHookMethod("DKStoryProgressHooks", DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"), @selector(setFrame:), &hook_or_fn_0x00a57c, 0x88c1a0);
    DYins_GatedHookMethod("DKStoryProgressHooks", DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"), @selector(setCenter:), &hook_or_fn_0x00a5a4, 0x88c1a8);
    DYins_GatedHookMethod("DKStoryProgressHooks", DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"), @selector(setHidden:), &hook_or_fn_0x00a5cc, 0x88c1b0);
    DYins_GatedHookMethod("DKStoryProgressHooks", DYCallSDK(objc_getClass, "AWEStoryProgressContainerView"), @selector(setTransform:), &hook_or_fn_0x00a600);
    return;
}

// [0x00afbc..0x00b0fc] // Refs: AWEIMAnchorNavigationComponent, AWEIMBottomNewMessageTipsImageView, AWEIMMessageListLayoutComponent, AWEIMMessageListViewController
__attribute__((constructor)) static void DYins_Constructor_009_0x00afbc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x00b0f4;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c210 = r2;
    r3 = hook_or_fn_0x02b0e4(g_data_0x88c210, arg1, arg2, arg3);
    if (!r3) goto label_0x00b0f4;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListLayoutComponent"), arg1, arg2, arg3);
    g_data_0x88c218 = r4;
    DYins_GatedHookMethod("DKChatInputList", DYCallSDK(objc_getClass, "AWEIMMessageListLayoutComponent"), @selector(p_layoutWithAnimation:coordinate:), &hook_or_fn_0x00b0fc, 0x88c220);
    DYins_GatedHookMethod("DKChatInputList", DYCallSDK(objc_getClass, "AWEIMMessageListLayoutComponent"), @selector(updatePageLayout:), &hook_or_fn_0x00b164, 0x88c228);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMTopAnchorComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListLayoutComponent"), @selector(updatePageLayout:), &hook_or_fn_0x00b164);
    g_data_0x88c230 = r5;
    DYins_GatedHookMethod("DKChatInputList", DYCallSDK(objc_getClass, "AWEIMTopAnchorComponent"), @selector(__bubbleYOrigin), &hook_or_fn_0x00b1bc, 0x88c238);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMAnchorNavigationComponent"), DYCallSDK(objc_getClass, "AWEIMTopAnchorComponent"), @selector(__bubbleYOrigin), &hook_or_fn_0x00b1bc);
    g_data_0x88c240 = r6;
    DYins_GatedHookMethod("DKChatInputList", DYCallSDK(objc_getClass, "AWEIMAnchorNavigationComponent"), @selector(__bubbleYOrigin), &hook_or_fn_0x00b1f0, 0x88c248);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), DYCallSDK(objc_getClass, "AWEIMAnchorNavigationComponent"), @selector(__bubbleYOrigin), &hook_or_fn_0x00b1f0);
    g_data_0x88c250 = r7;
    DYins_GatedHookMethod("DKChatInputList", DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), @selector(setFrame:), &hook_or_fn_0x00b224, 0x88c258);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListViewController"), DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), @selector(setFrame:), &hook_or_fn_0x00b224);
    g_data_0x88c260 = r8;
    DYins_GatedHookMethod("DKChatInputList", DYCallSDK(objc_getClass, "AWEIMMessageListViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x00b320);
    return;

label_0x00b0f4: ;
    return;
}

// [0x00c8c8..0x00c984] // Refs: AWEBaseSettings, AWESearchABTestServiceObjc, BDXLynxKitParams
__attribute__((constructor)) static void DYins_Constructor_010_0x00c8c8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00c8e8;
    return;

label_0x00c8e8: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "BDXLynxKitParams"));
    g_data_0x88c290 = r2;
    DYins_GatedHookMethod("DKSearchCleanHooks", DYCallSDK(objc_getClass, "BDXLynxKitParams"), @selector(globalProps), &hook_or_fn_0x00c984, 0x88c298);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseSettings"), DYCallSDK(objc_getClass, "BDXLynxKitParams"), @selector(globalProps), &hook_or_fn_0x00c984);
    g_data_0x88c2a0 = r3;
    DYins_GatedHookMethod("DKSearchCleanHooks", DYCallSDK(objc_getClass, "AWEBaseSettings"), @selector(objectForKeyPath:defaultValue:stable:), &hook_or_fn_0x00cd1c, 0x88c2a8);
    r4 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWESearchABTestServiceObjc"), DYCallSDK(objc_getClass, "AWEBaseSettings"), @selector(objectForKeyPath:defaultValue:stable:), &hook_or_fn_0x00cd1c);
    r5 = DYCallSDK(class_getSuperclass, r4, DYCallSDK(objc_getClass, "AWEBaseSettings"), @selector(objectForKeyPath:defaultValue:stable:), &hook_or_fn_0x00cd1c);
    g_data_0x88c2b0 = r5;
    DYins_GatedHookMethod("DKSearchCleanHooks", r4, @selector(middlePageRankClose), &hook_or_fn_0x00cdcc);
    return;
}

// [0x00cec4..0x00cf58] // Keys: DYInsSearchCameraMode, DYInsSearchRemoveAllRanks, DYInsSearchRemoveGuess, DYInsSearchRemoveHistory
__attribute__((constructor)) static void DYins_Constructor_011_0x00cec4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00cedc;
    return;

label_0x00cedc: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsSearchRemoveHistory", __global_block_0x00d110);
    r3 = DKSettingsRegisterItemBlock(@"DYInsSearchRemoveGuess", __global_block_0x00d0c0);
    r4 = DKSettingsRegisterItemBlock(@"DYInsSearchRemoveAllRanks", __global_block_0x00d058);
    r5 = DKSettingsRegisterItemBlock(@"DYInsSearchRemoveRankFooter", __global_block_0x00d008);
    r6 = DKSettingsRegisterItemBlock(@"DYInsSearchRemoveVoice", __global_block_0x00cfb8);
    DKSettingsRegisterItemBlock(@"DYInsSearchCameraMode", __global_block_0x00cf58);
    return;
}

// [0x00d160..0x00d1f0] // Refs: LynxUI
__attribute__((constructor)) static void DYins_Constructor_012_0x00d160(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00d180;
    return;

label_0x00d180: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "LynxUI"));
    DYins_GatedHookMethod("DKSearchFooterHooks", DYCallSDK(objc_getClass, "LynxUI"), @selector(setAccessibilityLabel:requestReset:), &hook_or_fn_0x00d1f0, 0x88c2c8);
    DYins_GatedHookMethod("DKSearchFooterHooks", DYCallSDK(objc_getClass, "LynxUI"), @selector(propsDidUpdate), &hook_or_fn_0x00d364, 0x88c2d0);
    DYins_GatedHookMethod("DKSearchFooterHooks", DYCallSDK(objc_getClass, "LynxUI"), @selector(shouldHitTest:withEvent:), &hook_or_fn_0x00d3b8);
    return;
}

// [0x00d534..0x00d564]
__attribute__((constructor)) static void DYins_Constructor_013_0x00d534(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x00d54c;
    return;

label_0x00d54c: ;
    DYins_GatedRunModuleBlock("DKSearchRuntime", __global_block_0x00d564);
    return;
}

// [0x00de14..0x00e17c] // Keys: DYInsSharePanelGlass | Refs: AWEIMShareInputEmoticonToolBarView, AWESharePanelContainerViewController, AWESharePanelFunctionCell, AWESharePanelViewController
__attribute__((constructor)) static void DYins_Constructor_014_0x00de14(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x00e174;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c2e0 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c2e8 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c2f0 = r4;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c2f8 = r5;
    r6 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c300 = r6;
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c308 = r7;
    r8 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c310 = r8;
    r9 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c318 = r9;
    r10 = DKSettingsRegisterItemBlock(@"DYInsSharePanelGlass", __global_block_0x013304, arg2, arg3);
    r11 = hook_or_fn_0x02b0e4(r10, __global_block_0x013304, arg2, arg3);
    if (!r11) goto label_0x00e174;
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"), __global_block_0x013304, arg2, arg3);
    g_data_0x88c328 = r12;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x00e17c, 0x88c330);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x00e1b8, 0x88c338);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x00e1f4, 0x88c340);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESharePanelViewController"), DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x00e1f4);
    g_data_0x88c348 = r13;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x00e25c, 0x88c350);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(awe_themeReload), &hook_or_fn_0x00e314, 0x88c358);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(awe_themeReload), &hook_or_fn_0x00e314);
    g_data_0x88c360 = r14;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), @selector(setupViews), &hook_or_fn_0x00e3cc, 0x88c368);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), @selector(layoutSubviews), &hook_or_fn_0x00e41c, 0x88c370);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), @selector(updateWithViewModel:bigFontAdapter:), &hook_or_fn_0x00e4d0, 0x88c378);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), @selector(updateImageViewWithViewModel:), &hook_or_fn_0x00e514, 0x88c380);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), @selector(prepareForReuse), &hook_or_fn_0x00e57c, 0x88c388);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIImageView"), DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), @selector(prepareForReuse), &hook_or_fn_0x00e57c);
    g_data_0x88c390 = r15;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "UIImageView"), @selector(setImage:), &hook_or_fn_0x00e5b8, 0x88c398);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "UIImageView"), @selector(setBackgroundColor:), &hook_or_fn_0x00e638, 0x88c3a0);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView"), DYCallSDK(objc_getClass, "UIImageView"), @selector(setBackgroundColor:), &hook_or_fn_0x00e638);
    g_data_0x88c3a8 = r16;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView"), @selector(layoutSubviews), &hook_or_fn_0x00e6c0, 0x88c3b0);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView"), @selector(setTabBackgroundColor:), &hook_or_fn_0x00e748, 0x88c3b8);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "DUXContentSheet"), DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView"), @selector(setTabBackgroundColor:), &hook_or_fn_0x00e748);
    g_data_0x88c3c0 = r17;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "DUXContentSheet"), @selector(viewWillAppear:), &hook_or_fn_0x00e7f4, 0x88c3c8);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "DUXContentSheet"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x00e838, 0x88c3d0);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "DUXContentSheet"), @selector(viewDidDisappear:), &hook_or_fn_0x00e87c, 0x88c3d8);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "CommentLongPressPanelNormalBaseCell"), DYCallSDK(objc_getClass, "DUXContentSheet"), @selector(viewDidDisappear:), &hook_or_fn_0x00e87c);
    g_data_0x88c3e0 = r18;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "CommentLongPressPanelNormalBaseCell"), @selector(layoutSubviews), &hook_or_fn_0x00e8ec, 0x88c3e8);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "CommentLongPressPanelNormalBaseCell"), @selector(prepareForReuse), &hook_or_fn_0x00e97c, 0x88c3f0);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIVisualEffectView"), DYCallSDK(objc_getClass, "CommentLongPressPanelNormalBaseCell"), @selector(prepareForReuse), &hook_or_fn_0x00e97c);
    g_data_0x88c3f8 = r19;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "UIVisualEffectView"), @selector(setEffect:), &hook_or_fn_0x00e9b8, 0x88c400);
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "UIVisualEffectView"), @selector(layoutSubviews), &hook_or_fn_0x00ea1c, 0x88c408);
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIView"), DYCallSDK(objc_getClass, "UIVisualEffectView"), @selector(layoutSubviews), &hook_or_fn_0x00ea1c);
    g_data_0x88c410 = r20;
    DYins_GatedHookMethod("DKSharePanelGlass", DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x00eac4);
    return;

label_0x00e174: ;
    return;
}

// [0x013950..0x013af4] // Refs: AWEIMShareImpl.ShareAdditionTextView, AWEIMShareImpl.ShareCommentHorizontalSectionController, UIButton
__attribute__((constructor)) static void DYins_Constructor_015_0x013950(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0xc;
    DYVal v0, v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x013aec;
    r2 = hook_or_fn_0x02b0e4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x013aec;
    g_data_0x88c448 = DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareCommentHorizontalSectionController");
    if (!DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareCommentHorizontalSectionController")) goto label_0x0139f8;
    r3 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareCommentHorizontalSectionController"), @selector(createAdditionTextAndAppendToViewHierarchyWithShareContactList:), arg2, arg3);
    if (!r3) goto label_0x0139f8;
    r4 = DYCallSDK(class_getInstanceMethod, g_data_0x88c448, @selector(shareContactList:stateDidChangeFromState:toState:), arg2, arg3);
    if (!r4) goto label_0x0139f8;
    r5 = DYCallSDK(class_getSuperclass, g_data_0x88c448, @selector(shareContactList:stateDidChangeFromState:toState:), arg2, arg3);
    g_data_0x88c470 = r5;
    DYins_GatedHookMethod("DKShareSelectionHooks", g_data_0x88c448, @selector(createAdditionTextAndAppendToViewHierarchyWithShareContactList:), &hook_or_fn_0x013af4, 0x88c478);
    DYins_GatedHookMethod("DKShareSelectionHooks", g_data_0x88c448, @selector(shareContactList:stateDidChangeFromState:toState:), &hook_or_fn_0x013b4c, 0x88c480);
    goto label_0x0139fc;

label_0x0139f8: ;
    *(g_data_0x88c448 + 0x448) = 0;

label_0x0139fc: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareAdditionTextView")) goto label_0x013a98;
    r6 = DYCallSDK(class_getImageName, DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareAdditionTextView"));
    if (!r6) goto label_0x013a98;
    r7 = DYCallSDK(objc_copyClassNamesForImage, r6, &local_0xc);

label_0x013a38: ;
    if (0 >= 0) goto label_0x013aa4;
    r8 = DYCallSDK(strstr, r7[0], "AWEIMShareImpl");
    if (!r8) goto label_0x013a90;
    r9 = DYCallSDK(strstr, r7[0], "ShareAdditionTextButton");
    if (!r9) goto label_0x013a90;

label_0x013a6c: ;
    if (!v0) goto label_0x013a90;
    r10 = DYMsg(objc_getClass("UIButton"), @selector(class));
    if (v0 == r10) goto label_0x013a8c;
    r11 = DYCallSDK(class_getSuperclass, v0);
    goto label_0x013a6c;

label_0x013a8c: ;
    if (DYCallSDK(objc_getClass, r7[0])) goto label_0x013aa8;

label_0x013a90: ;
    goto label_0x013a38;

label_0x013a98: ;
    g_data_0x88c450 = 0;
    goto label_0x013aec;

label_0x013aa4: ;
    r12 = DYCallSDK(free, r7);
    g_data_0x88c450 = 0;
    if (!0) goto label_0x013aec;
    r13 = DYCallSDK(class_getSuperclass, 0);
    DYins_GatedHookMethod("DKShareSelectionHooks", 0, @selector(layoutSubviews), &hook_or_fn_0x013b90, 0x88c488);

label_0x013aec: ;
    return;

label_0x013aa8: ;
    return;
}

// [0x013d38..0x013e24] // Refs: AWEIMBottomShareTipsView, AWEIMBottomTipsContainerView, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_016_0x013d38(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x013e1c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c498 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c4a0 = r3;
    r4 = hook_or_fn_0x02b0e4(g_data_0x88c4a0, arg1, arg2, arg3);
    if (!r4) goto label_0x013e1c;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMBottomTipsContainerView"), arg1, arg2, arg3);
    g_data_0x88c4b0 = r5;
    DYins_GatedHookMethod("DKShareTipsGlass", DYCallSDK(objc_getClass, "AWEIMBottomTipsContainerView"), @selector(show), &hook_or_fn_0x013e24, 0x88c4b8);
    DYins_GatedHookMethod("DKShareTipsGlass", DYCallSDK(objc_getClass, "AWEIMBottomTipsContainerView"), @selector(layoutSubviews), &hook_or_fn_0x013e60, 0x88c4c0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView"), DYCallSDK(objc_getClass, "AWEIMBottomTipsContainerView"), @selector(layoutSubviews), &hook_or_fn_0x013e60);
    g_data_0x88c4c8 = r6;
    DYins_GatedHookMethod("DKShareTipsGlass", DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView"), @selector(layoutSubviews), &hook_or_fn_0x013e9c, 0x88c4d0);
    DYins_GatedHookMethod("DKShareTipsGlass", DYCallSDK(objc_getClass, "AWEIMBottomShareTipsView"), @selector(updateTipsLabelWithText:), &hook_or_fn_0x013eec);
    return;

label_0x013e1c: ;
    return;
}

// [0x014dc8..0x014e1c] // Refs: AWENormalModeTabBar
__attribute__((constructor)) static void DYins_Constructor_017_0x014dc8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x014de4;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBar"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKTabBarBackdrop", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(layoutSubviews), &hook_or_fn_0x014e1c);
    return;

label_0x014de4: ;
    return;
}

// [0x014fd8..0x0150e0] // Refs: AWEECNewBottomMallViewController, AWEECNewMallViewController, AWEProfileBaseContainerViewController
__attribute__((constructor)) static void DYins_Constructor_018_0x014fd8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x014ffc;
    return;

label_0x014ffc: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEECNewBottomMallViewController"));
    g_data_0x88c510 = r2;
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEECNewBottomMallViewController"), @selector(buildUI), &hook_or_fn_0x0150e0, 0x88c518);
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEECNewBottomMallViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x015108, 0x88c520);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEECNewMallViewController"), DYCallSDK(objc_getClass, "AWEECNewBottomMallViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x015108);
    g_data_0x88c528 = r3;
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEECNewMallViewController"), @selector(buildUI), &hook_or_fn_0x015130, 0x88c530);
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEECNewMallViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x015158, 0x88c538);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileBaseContainerViewController"), DYCallSDK(objc_getClass, "AWEECNewMallViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x015158);
    g_data_0x88c540 = r4;
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEProfileBaseContainerViewController"), @selector(setupCollectionView:), &hook_or_fn_0x015180, 0x88c548);
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEProfileBaseContainerViewController"), @selector(heightForSectionController:), &hook_or_fn_0x0151c0, 0x88c550);
    DYins_GatedHookMethod("DKTabBarPageImmersion", DYCallSDK(objc_getClass, "AWEProfileBaseContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01524c);
    return;
}

// [0x015b94..0x015c1c] // Refs: AWEIMStreakPendantView, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_019_0x015b94(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x015c14;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c560 = r2;
    r3 = hook_or_fn_0x02b0e4(g_data_0x88c560, arg1, arg2, arg3);
    if (!r3) goto label_0x015c14;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMStreakPendantView"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKChatInputPendant", DYCallSDK(objc_getClass, "AWEIMStreakPendantView"), @selector(updateInputAttachedState:), &hook_or_fn_0x015c1c);
    return;

label_0x015c14: ;
    return;
}

// [0x016040..0x01617c] // Refs: AWENormalModeTabBar, AWENormalModeTabBarButton, AWENormalModeTabBarGeneralPlusInnerButton, AWENormalModeTabBarPlusButton
__attribute__((constructor)) static void DYins_Constructor_020_0x016040(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x016174;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBar"), arg1, arg2, arg3);
    g_data_0x88c5b0 = r2;
    DYins_GatedHookMethod("DKTabBarRemoval", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(layoutSubviews), &hook_or_fn_0x01617c, 0x88c5b8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(layoutSubviews), &hook_or_fn_0x01617c);
    g_data_0x88c5c0 = r3;
    DYins_GatedHookMethod("DKTabBarRemoval", DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), @selector(setHidden:), &hook_or_fn_0x0164c4, 0x88c5c8);
    DYins_GatedHookMethod("DKTabBarRemoval", DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), @selector(setFrame:), &hook_or_fn_0x01653c, 0x88c5d0);
    r4 = DYCallSDK(NSSelectorFromString, @"showBubbleWithText:", DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), @selector(setFrame:), &hook_or_fn_0x01653c);
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton"), r4, @selector(setFrame:), &hook_or_fn_0x01653c);
    if (!r5) goto label_0x016124;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarGeneralPlusInnerButton"), r4, @selector(setFrame:), &hook_or_fn_0x01653c);
    DYins_GatedHookMethod("DKTabBarRemoval", DYCallSDK(objc_getClass, "AWENormalModeTabBarGeneralPlusInnerButton"), @selector(showBubbleWithText:), &hook_or_fn_0x0165c4, 0x88c5d8);

label_0x016124: ;
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarPlusButton"), r4);
    if (!r7) goto label_0x016174;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarPlusButton"), r4);
    DYins_GatedHookMethod("DKTabBarRemoval", DYCallSDK(objc_getClass, "AWENormalModeTabBarPlusButton"), @selector(showBubbleWithText:), &hook_or_fn_0x0165f8);
    return;

label_0x016174: ;
    return;
}

// [0x016c14..0x016c44] // Keys: DYInsBottomBar
__attribute__((constructor)) static void DYins_Constructor_021_0x016c14(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x016c2c;
    return;

label_0x016c2c: ;
    DKSettingsRegisterItemBlock(@"DYInsBottomBar", __global_block_0x016c44);
    return;
}

// [0x017088..0x0170f4] // Keys: DYInsBlockSideBarSwipe | Refs: AWELeftSideBarManager
__attribute__((constructor)) static void DYins_Constructor_022_0x017088(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0170a4;
    return;

label_0x0170a4: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELeftSideBarManager"));
    DYins_GatedHookMethod("DKSideBarSwipe", DYCallSDK(objc_getClass, "AWELeftSideBarManager"), @selector(canShowLeftSideBarWithPanGesture:), &hook_or_fn_0x0170f4, 0x88c5f8);
    DKSettingsRegisterItemBlock(@"DYInsBlockSideBarSwipe", __global_block_0x017144, @selector(canShowLeftSideBarWithPanGesture:), &hook_or_fn_0x0170f4);
    return;
}

// [0x017160..0x0171f8] // Keys: DYInsTopBarAlpha | Refs: AWEFeedTopBarContainer
__attribute__((constructor)) static void DYins_Constructor_023_0x017160(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x017180;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKTopBarAlpha", DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(layoutSubviews), &hook_or_fn_0x0171f8, 0x88c610);
    DYins_GatedHookMethod("DKTopBarAlpha", DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(setFrame:), &hook_or_fn_0x017220, 0x88c618);
    DYins_GatedHookMethod("DKTopBarAlpha", DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(didMoveToWindow), &hook_or_fn_0x017248, 0x88c608);
    DKSettingsRegisterItemBlock(@"DYInsTopBarAlpha", __global_block_0x017290, @selector(didMoveToWindow), &hook_or_fn_0x017248);
    return;

label_0x017180: ;
    return;
}

// [0x0173f8..0x017598] // Keys: DYInsTopBarSearchMode, DYInsTopBarSideBarMode | Refs: AWEHPDiscoverFeedEntranceView, AWEHPTopBarCTAItemView, AWEHPTopBarSearchEntranceController, AWELeftSideBarEntranceView
__attribute__((constructor)) static void DYins_Constructor_024_0x0173f8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x017590;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView"), arg1, arg2, arg3);
    g_data_0x88c648 = r2;
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView"), @selector(layoutSubviews), &hook_or_fn_0x017598, 0x88c650);
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView"), @selector(didMoveToWindow), &hook_or_fn_0x0175c4, 0x88c658);
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView"), @selector(hitTest:withEvent:), &hook_or_fn_0x017610, 0x88c660);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"), DYCallSDK(objc_getClass, "AWEHPTopBarCTAItemView"), @selector(hitTest:withEvent:), &hook_or_fn_0x017610);
    g_data_0x88c668 = r3;
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x0176c8, 0x88c670);
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"), @selector(didMoveToWindow), &hook_or_fn_0x017738, 0x88c678);
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"), @selector(hitTest:withEvent:), &hook_or_fn_0x0177c4, 0x88c680);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), DYCallSDK(objc_getClass, "AWELeftSideBarEntranceView"), @selector(hitTest:withEvent:), &hook_or_fn_0x0177c4);
    g_data_0x88c688 = r4;
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x017834, 0x88c690);
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), @selector(didMoveToWindow), &hook_or_fn_0x0178a0, 0x88c698);
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), @selector(hitTest:withEvent:), &hook_or_fn_0x017928, 0x88c6a0);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEHPTopBarSearchEntranceController"), DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), @selector(hitTest:withEvent:), &hook_or_fn_0x017928);
    g_data_0x88c6a8 = r5;
    DYins_GatedHookMethod("DKTopBarEntrance", DYCallSDK(objc_getClass, "AWEHPTopBarSearchEntranceController"), @selector(setupCopyFeedDiscoverEntranceView:), &hook_or_fn_0x017998, 0x88c6b0);
    r6 = DKSettingsRegisterItemBlock(@"DYInsTopBarSideBarMode", &local_0x28, @selector(setupCopyFeedDiscoverEntranceView:), &hook_or_fn_0x017998);
    r7 = DKSettingsRegisterItemBlock(@"DYInsTopBarSearchMode", &local_0x0, @selector(setupCopyFeedDiscoverEntranceView:), &hook_or_fn_0x017998);

label_0x017590: ;
    return;
}

// [0x018114..0x018170] // Refs: AWEFeedChannelManager
__attribute__((constructor)) static void DYins_Constructor_025_0x018114(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x018130;
    return;

label_0x018130: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedChannelManager"));
    DYins_GatedHookMethod("DKTopChannelFilter", DYCallSDK(objc_getClass, "AWEFeedChannelManager"), @selector(reloadChannelWithChannelModels:currentChannelIDList:reloadType:selectedChannelID:), &hook_or_fn_0x018170);
    return;
}

// [0x018e08..0x018e38] // Keys: DYInsTopChannels
__attribute__((constructor)) static void DYins_Constructor_026_0x018e08(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x018e20;
    return;

label_0x018e20: ;
    DKSettingsRegisterItemBlock(@"DYInsTopChannels", __global_block_0x018e38);
    return;
}

// [0x0195b4..0x0196b4] // Keys: DYInsSideBarRemoveBadge, DYInsTabBarRemoveBadge, DYInsTopBarRemoveBadge | Refs: AWENormalModeTabBarBadgeContainerView, DUXBadge
__attribute__((constructor)) static void DYins_Constructor_027_0x0195b4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0195d4;
    return;

label_0x0195d4: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "DUXBadge"));
    g_data_0x88c6f0 = r2;
    DYins_GatedHookMethod("DKUnreadBadge", DYCallSDK(objc_getClass, "DUXBadge"), @selector(setHidden:), &hook_or_fn_0x0196b4, 0x88c6f8);
    DYins_GatedHookMethod("DKUnreadBadge", DYCallSDK(objc_getClass, "DUXBadge"), @selector(didMoveToSuperview), &hook_or_fn_0x01977c, 0x88c700);
    DYins_GatedHookMethod("DKUnreadBadge", DYCallSDK(objc_getClass, "DUXBadge"), @selector(didMoveToWindow), &hook_or_fn_0x0197b0, 0x88c708);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), DYCallSDK(objc_getClass, "DUXBadge"), @selector(didMoveToWindow), &hook_or_fn_0x0197b0);
    g_data_0x88c710 = r3;
    DYins_GatedHookMethod("DKUnreadBadge", DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), @selector(layoutSubviews), &hook_or_fn_0x0197fc, 0x88c718);
    DYins_GatedHookMethod("DKUnreadBadge", DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), @selector(setHidden:), &hook_or_fn_0x01985c, 0x88c720);
    r4 = DKSettingsRegisterItemBlock(@"DYInsTabBarRemoveBadge", __global_block_0x019c44, @selector(setHidden:), &hook_or_fn_0x01985c);
    r5 = DKSettingsRegisterItemBlock(@"DYInsTopBarRemoveBadge", __global_block_0x019c28, @selector(setHidden:), &hook_or_fn_0x01985c);
    DKSettingsRegisterItemBlock(@"DYInsSideBarRemoveBadge", __global_block_0x01988c, @selector(setHidden:), &hook_or_fn_0x01985c);
    return;
}

// [0x019c60..0x019ce4] // Keys: DYInsVideoHighestQuality | Refs: AWEPlayVideoViewController
__attribute__((constructor)) static void DYins_Constructor_028_0x019c60(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x019c7c;
    return;

label_0x019c7c: ;
    r2 = DYCallSDK(CACurrentMediaTime);
    g_data_0x88c748 = d0;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWEPlayVideoViewController"), @selector(instancesRespondToSelector:), @selector(selectPlayVideoBSModelWithCurrentBSModel:currentGearType:enableSR:));
    if (!r3) goto label_0x019ccc;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(selectPlayVideoBSModelWithCurrentBSModel:currentGearType:enableSR:));
    DYins_GatedHookMethod("DIVideoHighestQuality", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(selectPlayVideoBSModelWithCurrentBSModel:currentGearType:enableSR:), &hook_or_fn_0x019ce4, 0x88c750);

label_0x019ccc: ;
    DKSettingsRegisterItemBlock(@"DYInsVideoHighestQuality", __global_block_0x01a234);
    return;
}

// [0x01b13c..0x01b2ec] // Keys: DYInsChatMessageMenuGlass | Refs: AWEIMEmojiReplyMenuView, AWEIMEmojiReplyMenuViewCell, AWEIMEmoticonReplyPanelCollectionViewCell, AWEIMEmoticonReplyPanelView
__attribute__((constructor)) static void DYins_Constructor_029_0x01b13c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01b2e4;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c790 = r2;
    r3 = DKSettingsRegisterItemBlock(@"DYInsChatMessageMenuGlass", __global_block_0x01c48c, arg2, arg3);
    r4 = hook_or_fn_0x02b0e4(r3, __global_block_0x01c48c, arg2, arg3);
    if (!r4) goto label_0x01b2e4;
    if (g_data_0x88c800) goto label_0x01b1ac;
    g_data_0x88c800 = DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView");
    if (!DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView")) goto label_0x01b2e4;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView"), __global_block_0x01c48c, arg2, arg3);
    g_data_0x88c798 = r5;
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView"), @selector(p_showMenuWithContext:isNormal:), &hook_or_fn_0x01b2ec, 0x88c7a0);
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView"), @selector(addEmoticonPanelView), &hook_or_fn_0x01b350, 0x88c7a8);
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView"), @selector(emoticonPanelViewShow:animated:), &hook_or_fn_0x01b3a0, 0x88c7b0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelView"), DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView"), @selector(emoticonPanelViewShow:animated:), &hook_or_fn_0x01b3a0);
    g_data_0x88c7b8 = r6;
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelView"), @selector(layoutSubviews), &hook_or_fn_0x01b3f0, 0x88c7c0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelCollectionViewCell"), DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelView"), @selector(layoutSubviews), &hook_or_fn_0x01b3f0);
    g_data_0x88c7c8 = r7;
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelCollectionViewCell"), @selector(configWithViewModel:), &hook_or_fn_0x01b448, 0x88c7d0);
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x01b484, 0x88c7d8);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuViewCell"), DYCallSDK(objc_getClass, "AWEIMEmoticonReplyPanelCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x01b484);
    g_data_0x88c7e0 = r8;
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuViewCell"), @selector(configWithMenuItem:forceLightStyle:useDimmedSelectionStyle:), &hook_or_fn_0x01b4d8, 0x88c7e8);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIImageView"), DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuViewCell"), @selector(configWithMenuItem:forceLightStyle:useDimmedSelectionStyle:), &hook_or_fn_0x01b4d8);
    g_data_0x88c7f0 = r9;
    DYins_GatedHookMethod("DKChatMessageMenuGlass", DYCallSDK(objc_getClass, "UIImageView"), @selector(setImage:), &hook_or_fn_0x01b590);
    return;

label_0x01b2e4: ;
    return;

label_0x01b1ac: ;
    return;
}

// [0x01c590..0x01c798] // Refs: AWEFeedPOIDynamicCardCellViewController, AWEMusicStreamingSwiftImpl.MusicCardViewController, AWESpecialCardTemplateLynxViewController, UIViewController
__attribute__((constructor)) static void DYins_Constructor_030_0x01c590(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01c790;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateLynxViewController"), @selector(isSubclassOfClass:), r2);
    if (!r3) goto label_0x01c6ac;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), arg1, r2, arg3);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(viewWillLayoutSubviews), &hook_or_fn_0x01c798, 0x88c810);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01c800, 0x88c818);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(viewDidAppear:), &hook_or_fn_0x01c828, 0x88c820);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x01c850, 0x88c808);
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateLynxViewController"), @selector(hunterContainerDidFinishLoadWithURL:), @selector(viewDidDisappear:), &hook_or_fn_0x01c850);
    if (!r5) goto label_0x01c67c;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(hunterContainerDidFinishLoadWithURL:), @selector(viewDidDisappear:), &hook_or_fn_0x01c850);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(hunterContainerDidFinishLoadWithURL:), &hook_or_fn_0x01c8b4, 0x88c830);

label_0x01c67c: ;
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateLynxViewController"), @selector(willDisplay));
    if (!r7) goto label_0x01c6ac;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(willDisplay));
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateLynxViewController"), @selector(willDisplay), &hook_or_fn_0x01c8dc, 0x88c840);

label_0x01c6ac: ;
    r9 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWEMusicStreamingSwiftImpl.MusicCardViewController"), @selector(isSubclassOfClass:), r9);
    if (!r10) goto label_0x01c6f0;
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWEMusicStreamingSwiftImpl.MusicCardViewController"), r9);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(NSClassFromString, @"AWEMusicStreamingSwiftImpl.MusicCardViewController"), @selector(viewWillLayoutSubviews), &hook_or_fn_0x01c904, 0x88c850);

label_0x01c6f0: ;
    r12 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r13 = DYMsg(DYCallSDK(NSClassFromString, @"AWEFeedPOIDynamicCardCellViewController"), @selector(isSubclassOfClass:), r12);
    if (!r13) goto label_0x01c750;
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedPOIDynamicCardCellViewController"), r12);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWEFeedPOIDynamicCardCellViewController"), @selector(viewWillLayoutSubviews), &hook_or_fn_0x01c9ec, 0x88c868);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWEFeedPOIDynamicCardCellViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01ca14, 0x88c860);

label_0x01c750: ;
    r15 = hook_or_fn_0x01ca40();
    r16 = __dyld_register_func_for_add_image(&hook_or_fn_0x01cb2c);
    if (g_data_0x88caf8 > 3) goto label_0x01c790;
    g_data_0x88caf8 = (g_data_0x88caf8 + 1);
    *((0x891d38 + (g_data_0x88caf8 << 3)) + 0x300) = &hook_or_fn_0x01af94;

label_0x01c790: ;
    return;
}

// [0x01ce7c..0x01d030] // Refs: AWESpecialCardTemplateNativeViewController, AWESpecialCardTemplatePureCell, UITableViewCell, UIViewController
__attribute__((constructor)) static void DYins_Constructor_031_0x01ce7c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01d028;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateNativeViewController"), @selector(isSubclassOfClass:), r2);
    if (!r3) goto label_0x01cfa8;
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateNativeViewController"), @selector(panelViewController), r2, arg3);
    if (!r4) goto label_0x01cfa8;
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateNativeViewController"), @selector(attachPanelViewControllerIfNeeded), r2, arg3);
    if (!r5) goto label_0x01cfa8;
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateNativeViewController"), @selector(willDisplay), r2, arg3);
    if (!r6) goto label_0x01cfa8;
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplateNativeViewController"), @selector(didEndDisplaying), r2, arg3);
    if (!r7) goto label_0x01cfa8;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESpecialCardTemplateNativeViewController"), @selector(didEndDisplaying), r2, arg3);
    DYins_GatedHookMethod("DKNativeFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateNativeViewController"), @selector(attachPanelViewControllerIfNeeded), &hook_or_fn_0x01d030, 0x88c8b0);
    DYins_GatedHookMethod("DKNativeFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateNativeViewController"), @selector(viewWillLayoutSubviews), &hook_or_fn_0x01d05c, 0x88c8b8);
    DYins_GatedHookMethod("DKNativeFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateNativeViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01d084, 0x88c8c0);
    DYins_GatedHookMethod("DKNativeFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateNativeViewController"), @selector(willDisplay), &hook_or_fn_0x01d0b0, 0x88c8c8);
    DYins_GatedHookMethod("DKNativeFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplateNativeViewController"), @selector(didEndDisplaying), &hook_or_fn_0x01d0dc, 0x88c8a8);

label_0x01cfa8: ;
    r9 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWESpecialCardTemplatePureCell"), @selector(isSubclassOfClass:), r9);
    if (!r10) goto label_0x01d028;
    r11 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplatePureCell"), @selector(viewController), r9);
    if (!r11) goto label_0x01d028;
    r12 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESpecialCardTemplatePureCell"), @selector(configureWithModel:), r9);
    if (!r12) goto label_0x01d028;
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESpecialCardTemplatePureCell"), @selector(configureWithModel:), r9);
    DYins_GatedHookMethod("DKNativeFeedCardHooks", DYCallSDK(objc_getClass, "AWESpecialCardTemplatePureCell"), @selector(configureWithModel:), &hook_or_fn_0x01d11c);
    return;

label_0x01d028: ;
    return;
}

// [0x01d3d0..0x01d568] // Refs: AFDFastSpeedView, AFDPureModePageContainerViewController, AFDRoundRectangleBoxView, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_032_0x01d3d0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01d560;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c8e8 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c8f0 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c8f8 = r4;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c900 = r5;
    if (!DYCallSDK(NSClassFromString, @"AFDPureModePageContainerViewController")) goto label_0x01d4b0;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDPureModePageContainerViewController"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDPureModePageContainerViewController"), @selector(viewDidLoad), &hook_or_fn_0x01d568, 0x88c910);
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDPureModePageContainerViewController"), @selector(viewWillLayoutSubviews), &hook_or_fn_0x01d594, 0x88c918);
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDPureModePageContainerViewController"), @selector(getPureModeContainerFrame), &hook_or_fn_0x01d5bc, 0x88c908);

label_0x01d4b0: ;
    if (!DYCallSDK(NSClassFromString, @"AFDFastSpeedView")) goto label_0x01d504;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDFastSpeedView"));
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(layoutSubviews), &hook_or_fn_0x01d620, 0x88c930);
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(didMoveToWindow), &hook_or_fn_0x01d64c, 0x88c928);

label_0x01d504: ;
    if (!DYCallSDK(NSClassFromString, @"AFDRoundRectangleBoxView")) goto label_0x01d560;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDRoundRectangleBoxView"));
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDRoundRectangleBoxView"), @selector(layoutSubviews), &hook_or_fn_0x01d678, 0x88c948);
    DYins_GatedHookMethod("DKPlaybackOverlay", DYCallSDK(objc_getClass, "AFDRoundRectangleBoxView"), @selector(didMoveToWindow), &hook_or_fn_0x01d6a4);
    return;

label_0x01d560: ;
    return;
}

// [0x01e29c..0x01e3b0] // Refs: AWEDProgressFeedContainer, AWEDProgressStateChangeContainer, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_033_0x01e29c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01e3a8;
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEDProgressFeedContainer"), @selector(instancesRespondToSelector:), @selector(progressSliderUnderView));
    if (!r2) goto label_0x01e330;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c960 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c968 = r4;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressFeedContainer"), arg1, @selector(progressSliderUnderView), arg3);
    g_data_0x88c970 = r5;
    DYins_GatedHookMethod("DKProgressUnderline", DYCallSDK(objc_getClass, "AWEDProgressFeedContainer"), @selector(progressSliderUnderView), &hook_or_fn_0x01e3b0, 0x88c978);

label_0x01e330: ;
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWEDProgressStateChangeContainer"), @selector(instancesRespondToSelector:), @selector(updateProgressSliderUnderView));
    if (!r6) goto label_0x01e3a8;
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWEDProgressStateChangeContainer"), @selector(instancesRespondToSelector:), @selector(progressSliderUnderView));
    if (!r7) goto label_0x01e3a8;
    r8 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c958 = r8;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), @selector(progressSliderUnderView));
    g_data_0x88c980 = r9;
    DYins_GatedHookMethod("DKProgressUnderline", DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), @selector(updateProgressSliderUnderView), &hook_or_fn_0x01e414);
    return;

label_0x01e3a8: ;
    return;
}

// [0x01e638..0x01e734] // Refs: BDMultiContentContainer.ImageContentView, BDMultiContentContainer.LivePhotoContentView, BDMultiContentContainer.VideoContentView, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_034_0x01e638(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01e72c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c990 = r2;
    if (g_data_0x88caf8 > 3) goto label_0x01e68c;
    g_data_0x88caf8 = (g_data_0x88caf8 + 1);
    *((0x891d38 + (g_data_0x88caf8 << 3)) + 0x300) = &hook_or_fn_0x01e734;
    if (!DYCallSDK(NSClassFromString, @"BDMultiContentContainer.ImageContentView")) goto label_0x01e6d8;
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"BDMultiContentContainer.ImageContentView"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKRichContentCenter", DYCallSDK(NSClassFromString, @"BDMultiContentContainer.ImageContentView"), @selector(setTransform:), &hook_or_fn_0x01e848, 0x88c9a0);

label_0x01e6d8: ;
    if (!DYCallSDK(NSClassFromString, @"BDMultiContentContainer.LivePhotoContentView")) goto label_0x01e6f8;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"BDMultiContentContainer.LivePhotoContentView"));
    DYins_GatedHookMethod("DKRichContentCenter", DYCallSDK(NSClassFromString, @"BDMultiContentContainer.LivePhotoContentView"), @selector(setTransform:), &hook_or_fn_0x01e89c, 0x88c9b0);

label_0x01e6f8: ;
    if (!DYCallSDK(NSClassFromString, @"BDMultiContentContainer.VideoContentView")) goto label_0x01e72c;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"BDMultiContentContainer.VideoContentView"));
    DYins_GatedHookMethod("DKRichContentCenter", DYCallSDK(NSClassFromString, @"BDMultiContentContainer.VideoContentView"), @selector(setTransform:), &hook_or_fn_0x01e8f0);
    return;

label_0x01e72c: ;
    return;

label_0x01e68c: ;
    return;
}

// [0x01f17c..0x01f3d0] // Refs: AWEAwemeDetailTableViewController, AWEDetailFeedListContainer, AWEDetailFeedPageInfoData, AWELivePostWorkLiveCardLayoutDataLayer
__attribute__((constructor)) static void DYins_Constructor_035_0x01f17c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10;
    DYVal stack_chk_guard, v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x01f3bc;
    r2 = hook_or_fn_0x020708(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x01f3bc;
    r3 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWELivePostWorkLiveCardLayoutDataLayer"), @selector(normalHeight), arg2, arg3);
    if (!r3) goto label_0x01f1fc;
    g_data_0x88ca10 = DYCallSDK(NSClassFromString, @"AWELivePostWorkLiveCardLayoutDataLayer");
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELivePostWorkLiveCardLayoutDataLayer"), @selector(normalHeight), arg2, arg3);
    g_data_0x88ca18 = r4;
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWELivePostWorkLiveCardLayoutDataLayer"), @selector(normalHeight), &hook_or_fn_0x01f3d0, 0x88ca20);

label_0x01f1fc: ;
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEDetailFeedListContainer"), @selector(heightForRowAtIndexPath:));
    if (!r5) goto label_0x01f288;
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEDetailFeedListContainer"), @selector(tableView));
    if (!r6) goto label_0x01f288;
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEDetailFeedListContainer"), @selector(pageInfo));
    if (!r7) goto label_0x01f288;
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEDetailFeedPageInfoData"), @selector(tmp_containerVC));
    if (!r8) goto label_0x01f288;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDetailFeedListContainer"), @selector(tmp_containerVC));
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEDetailFeedListContainer"), @selector(heightForRowAtIndexPath:), &hook_or_fn_0x01f44c, 0x88ca28);

label_0x01f288: ;

label_0x01f2e4: ;
    if (0 == 56) goto label_0x01f304;
    r10 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEAwemeDetailTableViewController"), &local_0x10[0]);
    if (r10) goto label_0x01f2e4;
    goto label_0x01f3bc;
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), &local_0x10[0]);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(setupDetailTableView), &hook_or_fn_0x01f4fc, 0x88ca40);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(viewWillLayoutSubviews), &hook_or_fn_0x01f54c, 0x88ca48);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(fixedCellHeight), &hook_or_fn_0x01f5c4, 0x88ca50);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(cellHeightAtIndex:), &hook_or_fn_0x01f64c, 0x88ca58);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(tableView:heightForRowAtIndexPath:), &hook_or_fn_0x01f6d4, 0x88ca60);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(contentOffsetYForCellAtIndex:), &hook_or_fn_0x01f748, 0x88ca68);
    DYins_GatedHookMethod("DKVideoDetailTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(adjustTableViewHeightForTargetIndex:), &hook_or_fn_0x01f794, 0x88ca38);
    if (stack_chk_guard != stack_chk_guard) goto label_0x01f3cc;
    return;

label_0x01f3cc: ;

label_0x01f304: ;
label_0x01f3bc: ;
    return;
}

// [0x01fa68..0x01fb98] // Refs: AWEAwemeDetailTableViewController, AWEFeedDataSafeTableView, AWEFeedTableView, AWEFeedTableViewController
__attribute__((constructor)) static void DYins_Constructor_036_0x01fa68(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x01fa88;

label_0x01fa80: ;
    return;

label_0x01fa88: ;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ca78 = r2;
    if (g_data_0x88caf8 > 3) goto label_0x01fac4;
    g_data_0x88caf8 = (g_data_0x88caf8 + 1);
    *((0x891d38 + (g_data_0x88caf8 << 3)) + 0x300) = &hook_or_fn_0x01fb98;

label_0x01fac4: ;
    r3 = hook_or_fn_0x020708();
    if ((r3 & 1)) goto label_0x01fad4;
    r4 = hook_or_fn_0x020734(r3);
    if (!r4) goto label_0x01fa80;

label_0x01fad4: ;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedDataSafeTableView"));
    g_data_0x88caa8 = r5;
    DYins_GatedHookMethod("DKVideoFeedTable", DYCallSDK(objc_getClass, "AWEFeedDataSafeTableView"), @selector(setFrame:), &hook_or_fn_0x01fc74, 0x88cab0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTableView"), DYCallSDK(objc_getClass, "AWEFeedDataSafeTableView"), @selector(setFrame:), &hook_or_fn_0x01fc74);
    g_data_0x88cab8 = r6;
    DYins_GatedHookMethod("DKVideoFeedTable", DYCallSDK(objc_getClass, "AWEFeedTableView"), @selector(setFrame:), &hook_or_fn_0x01fcbc, 0x88cac0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTableViewController"), DYCallSDK(objc_getClass, "AWEFeedTableView"), @selector(setFrame:), &hook_or_fn_0x01fcbc);
    g_data_0x88cac8 = r7;
    DYins_GatedHookMethod("DKVideoFeedTable", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01fd04, 0x88cad0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01fd04);
    g_data_0x88cad8 = r8;
    DYins_GatedHookMethod("DKVideoFeedTable", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01fd8c, 0x88cae0);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01fd8c);
    g_data_0x88cae8 = r9;
    DYins_GatedHookMethod("DKVideoFeedTable", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01fe14);
    return;
}

// [0x0206b0..0x020708] // Keys: DYInsVideoFullscreen, DYInsVideoFullscreenCommentScale
__attribute__((constructor)) static void DYins_Constructor_037_0x0206b0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0206c8;
    return;

label_0x0206c8: ;
    r2 = hook_or_fn_0x020708();
    if ((r2 & 1)) goto label_0x0206d8;
    r3 = hook_or_fn_0x020734(r2);
    if (!r3) goto label_0x0206dc;

label_0x0206d8: ;
    r4 = hook_or_fn_0x020768();

label_0x0206dc: ;
    r5 = DKSettingsRegisterItemBlock(@"DYInsVideoFullscreen", __global_block_0x0207e0);
    DKSettingsRegisterItemBlock(@"DYInsVideoFullscreenCommentScale", __global_block_0x020790);
    return;
}

// [0x021330..0x0213c0] // Refs: AWEFeedTableViewController, UIDevice
__attribute__((constructor)) static void DYins_Constructor_038_0x021330(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x0213b8;
    r2 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r3 = DYMsg(r2, @selector(userInterfaceIdiom));
    if (r3 != 1) goto label_0x0213b8;
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEFeedTableViewController"), @selector(cellHeight), arg2, arg3);
    if (!r4) goto label_0x0213b8;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(cellHeight), arg2, arg3);
    DYins_GatedHookMethod("DKVideoPadFeedTable", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(cellHeight), &hook_or_fn_0x0213c0);
    return;

label_0x0213b8: ;
    return;
}

// [0x02155c..0x021810] // Refs: AWEDPlayerComponentInteraction, AWEDPlayerViewController_Merge, AWEGradientView, AWEKnowledgeGradientView
__attribute__((constructor)) static void DYins_Constructor_039_0x02155c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x021580;

label_0x021578: ;
    return;

label_0x021580: ;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88cb70 = r2;
    if (g_data_0x88caf8 > 3) goto label_0x0215bc;
    g_data_0x88caf8 = (g_data_0x88caf8 + 1);
    *((0x891d38 + (g_data_0x88caf8 << 3)) + 0x300) = &hook_or_fn_0x021810;

label_0x0215bc: ;
    r3 = hook_or_fn_0x020708();
    if ((r3 & 1)) goto label_0x0215cc;
    r4 = hook_or_fn_0x020734(r3);
    if (!r4) goto label_0x021578;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"));
    g_data_0x88cb88 = r5;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(willDisplay), &hook_or_fn_0x0218c0, 0x88cb90);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x021900, 0x88cb98);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(videoDidShrink), &hook_or_fn_0x021940, 0x88cba0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(videoDidShrink), &hook_or_fn_0x021940);
    g_data_0x88cba8 = r6;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setPlayerBackgroundView:), &hook_or_fn_0x0219b0, 0x88cbb0);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(updatePlayerBackgroundViewIfNeededWhenLandscape:fromHomepageHot:), &hook_or_fn_0x0219d8, 0x88cbb8);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x021a00, 0x88cbc0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "RichContentContainerViewController"), DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x021a00);
    g_data_0x88cbc8 = r7;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(updateShrinkState:insets:animated:), &hook_or_fn_0x021a28, 0x88cbd0);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(updateShrinkState:insets:animated:animationDuration:), &hook_or_fn_0x021a94, 0x88cbd8);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(prepareForDisplay), &hook_or_fn_0x021b08, 0x88cbe0);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(willDisplay), &hook_or_fn_0x021b34, 0x88cbe8);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(play), &hook_or_fn_0x021bdc, 0x88cbf0);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x021c0c, 0x88cbf8);
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x021c4c, 0x88cc00);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEKnowledgeGradientView"), DYCallSDK(objc_getClass, "RichContentContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x021c4c);
    g_data_0x88cc08 = r8;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEKnowledgeGradientView"), @selector(layoutSubviews), &hook_or_fn_0x021c78, 0x88cc10);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEKnowledgeGradientView"), @selector(layoutSubviews), &hook_or_fn_0x021c78);
    g_data_0x88cc18 = r9;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x021d10, 0x88cc20);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerComponentInteraction"), DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x021d10);
    g_data_0x88cc28 = r10;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEDPlayerComponentInteraction"), @selector(addGradientViews), &hook_or_fn_0x022020, 0x88cc30);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEGradientView"), DYCallSDK(objc_getClass, "AWEDPlayerComponentInteraction"), @selector(addGradientViews), &hook_or_fn_0x022020);
    g_data_0x88cc38 = r11;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEGradientView"), @selector(layoutSubviews), &hook_or_fn_0x0220f4, 0x88cc40);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEStoryContainerCollectionView"), DYCallSDK(objc_getClass, "AWEGradientView"), @selector(layoutSubviews), &hook_or_fn_0x0220f4);
    g_data_0x88cc48 = r12;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWEStoryContainerCollectionView"), @selector(layoutSubviews), &hook_or_fn_0x0222f0, 0x88cc50);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELivePreStream4LayerContainerView"), DYCallSDK(objc_getClass, "AWEStoryContainerCollectionView"), @selector(layoutSubviews), &hook_or_fn_0x0222f0);
    g_data_0x88cc58 = r13;
    DYins_GatedHookMethod("DKVideoPageChrome", DYCallSDK(objc_getClass, "AWELivePreStream4LayerContainerView"), @selector(layoutSubviews), &hook_or_fn_0x022af0);
    return;

label_0x0215cc: ;
    return;
}

// [0x023fc8..0x024484] // Keys: DYInsChatTopCenter | Refs: AWEIMGroupImpl.GroupZoneEntryBarView, AWEIMGroupImpl.GroupZoneEntryItemCell, AWEIMMessageBaseViewController, AWEIMMessageListNaviBarBackAndUnreadCountComponent
__attribute__((constructor)) static void DYins_Constructor_040_0x023fc8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x40, local_0x8, local_0x80, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x024470;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88cca8 = r2;
    g_data_0x88ccb0 = DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleView");
    r3 = DKSettingsRegisterItemBlock(@"DYInsChatTopCenter", __global_block_0x027f24, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 2);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 2);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xb0, 16);
    if (!r7) goto label_0x024160;

label_0x0240fc: ;
    if ((*DYVal(v8)) == g_data_0x754368) goto label_0x02410c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x02410c: ;
    r9 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r10 = DKSettingsRegisterItemBlock(r9, &local_0x8, 0);
    if ((0 + 1) < r7) goto label_0x024100;
    r11 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xb0, 16);
    if (r11) goto label_0x0240fc;
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarComponent"), &local_0x8, &local_0x40, &local_0xb0);
    g_data_0x88ccb8 = r12;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarComponent"), @selector(p_setupNaviBar), &hook_or_fn_0x024510, 0x88ccc0);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarComponent"), @selector(messageListBackgroundImageDidUpdated:), &hook_or_fn_0x024540, 0x88ccc8);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarComponent"), @selector(messageListBackgroundImageDidUpdated:), &hook_or_fn_0x024540);
    g_data_0x88ccd0 = r13;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), @selector(viewWillAppear:), &hook_or_fn_0x024580, 0x88ccd8);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x0245d8, 0x88cce0);
    r14 = hook_or_fn_0x02b0e4("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x0245d8);
    if (!r14) goto label_0x024470;
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENavigationBar"), DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x0245d8);
    g_data_0x88cce8 = r15;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWENavigationBar"), @selector(layoutSubviews), &hook_or_fn_0x024604, 0x88ccf0);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWENavigationBar"), @selector(didMoveToWindow), &hook_or_fn_0x024630, 0x88ccf8);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWENavigationBar"), @selector(pointInside:withEvent:), &hook_or_fn_0x02465c, 0x88cd00);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWENavigationBar"), @selector(hitTest:withEvent:), &hook_or_fn_0x0246ac, 0x88cd08);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarBackAndUnreadCountComponent"), DYCallSDK(objc_getClass, "AWENavigationBar"), @selector(hitTest:withEvent:), &hook_or_fn_0x0246ac);
    g_data_0x88cd10 = r16;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarBackAndUnreadCountComponent"), @selector(naviBarViewCustomSpacing), &hook_or_fn_0x024868, 0x88cd18);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarGroupZoneToggleComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarBackAndUnreadCountComponent"), @selector(naviBarViewCustomSpacing), &hook_or_fn_0x024868);
    g_data_0x88cd20 = r17;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarGroupZoneToggleComponent"), @selector(naviBarView), &hook_or_fn_0x0248b8, 0x88cd28);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarChatDetailComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarGroupZoneToggleComponent"), @selector(naviBarView), &hook_or_fn_0x0248b8);
    g_data_0x88cd30 = r18;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarChatDetailComponent"), @selector(naviBarView), &hook_or_fn_0x0248f8, 0x88cd38);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarCloseComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarChatDetailComponent"), @selector(naviBarView), &hook_or_fn_0x0248f8);
    g_data_0x88cd40 = r19;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarCloseComponent"), @selector(naviBarView), &hook_or_fn_0x024938, 0x88cd48);
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarFullScreenComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarCloseComponent"), @selector(naviBarView), &hook_or_fn_0x024938);
    g_data_0x88cd50 = r20;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarFullScreenComponent"), @selector(naviBarView), &hook_or_fn_0x024978, 0x88cd58);
    r21 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarFullScreenComponent"), @selector(naviBarView), &hook_or_fn_0x024978);
    g_data_0x88cd60 = r21;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), @selector(p_updateUI), &hook_or_fn_0x0249b8, 0x88cd68);
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleView"), DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), @selector(p_updateUI), &hook_or_fn_0x0249b8);
    g_data_0x88cd70 = r22;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleView"), @selector(layoutSubviews), &hook_or_fn_0x0249e4, 0x88cd78);
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIStackView"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleView"), @selector(layoutSubviews), &hook_or_fn_0x0249e4);
    g_data_0x88cd80 = r23;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "UIStackView"), @selector(layoutSubviews), &hook_or_fn_0x024a10, 0x88cd88);
    r24 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMStreakFlameView"), DYCallSDK(objc_getClass, "UIStackView"), @selector(layoutSubviews), &hook_or_fn_0x024a10);
    g_data_0x88cd90 = r24;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMStreakFlameView"), @selector(setIsAnimationPlaying:), &hook_or_fn_0x024a74, 0x88cd98);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(objc_getClass, "AWEIMStreakFlameView"), @selector(intrinsicContentSize), &hook_or_fn_0x024b34, 0x88cda0);
    r25 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), DYCallSDK(objc_getClass, "AWEIMStreakFlameView"), @selector(intrinsicContentSize), &hook_or_fn_0x024b34);
    g_data_0x88cda8 = r25;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(collectionView:didSelectItemAtIndexPath:), &hook_or_fn_0x024bb4, 0x88cdb0);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(layoutSubviews), &hook_or_fn_0x024bdc, 0x88cdb8);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(didMoveToWindow), &hook_or_fn_0x024c04, 0x88cdc0);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:), &hook_or_fn_0x024c2c, 0x88cdc8);
    r26 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryItemCell"), DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:), &hook_or_fn_0x024c2c);
    g_data_0x88cdd0 = r26;
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryItemCell"), @selector(layoutSubviews), &hook_or_fn_0x024c78, 0x88cdd8);
    DYins_GatedHookMethod("DKChatTopBar", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryItemCell"), @selector(didMoveToWindow), &hook_or_fn_0x024ca4, 0x88cde0);
    if (stack_chk_guard != 0x85e000) goto label_0x024480;
    return;

label_0x024480: ;

label_0x024100: ;
label_0x024160: ;
label_0x024470: ;
    return;
}

// [0x02ad60..0x02ae2c] // Refs: DanceUI._RenderNodeLayerView, DanceUICompose.ComposeRenderingUIViewImpl, UITouch
__attribute__((constructor)) static void DYins_Constructor_041_0x02ad60(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x02ae24;
    if (!DYCallSDK(objc_getClass, "DanceUICompose.ComposeRenderingUIViewImpl")) goto label_0x02ade4;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "DanceUICompose.ComposeRenderingUIViewImpl"), arg1, arg2, arg3);
    g_data_0x88ce18 = r2;
    DYins_GatedHookMethod("DKComposeTouchRemap", DYCallSDK(objc_getClass, "DanceUICompose.ComposeRenderingUIViewImpl"), @selector(layoutSubviews), &hook_or_fn_0x02ae2c, 0x88ce20);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UITouch"), DYCallSDK(objc_getClass, "DanceUICompose.ComposeRenderingUIViewImpl"), @selector(layoutSubviews), &hook_or_fn_0x02ae2c);
    g_data_0x88ce28 = r3;
    DYins_GatedHookMethod("DKComposeTouchRemap", DYCallSDK(objc_getClass, "UITouch"), @selector(locationInView:), &hook_or_fn_0x02aeb8, 0x88ce30);

label_0x02ade4: ;
    if (!DYCallSDK(objc_getClass, "DanceUI._RenderNodeLayerView")) goto label_0x02ae24;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "DanceUI._RenderNodeLayerView"));
    DYins_GatedHookMethod("DKComposeTouchRemap", DYCallSDK(objc_getClass, "DanceUI._RenderNodeLayerView"), @selector(layoutSubviews), &hook_or_fn_0x02afa0);
    return;

label_0x02ae24: ;
    return;
}

// [0x04f448..0x050468] // Keys: DYInsCommentWallpaper, DYInsCommentWallpaperBlur, DYInsDYskinAppearanceMode, DYInsDYskinBlurIntensity | Refs: NSArray, NSUserDefaults
__attribute__((constructor)) static void DYins_Constructor_042_0x04f448(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150;
    DYVal local_0x10, local_0x110, local_0x158, local_0x190, local_0x1d0, local_0x250, local_0x2d0, local_0x2e8, local_0x300, local_0x318, local_0x330, local_0x348;
    DYVal local_0x360, local_0x390, local_0x410, local_0x428, local_0x440, local_0x458, local_0x470, local_0x488, local_0x4a0, local_0x4b8, local_0x4f0, local_0x58;
    DYVal local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x050450;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(objectForKey:), @"DYInsDockCustomIconsEnabled");
    if (r3) goto label_0x04f510;
    r4 = DYMsg(@[@"dock_home", @"dock_friends", @"dock_publish", @"dock_messages", @"dock_search", @"dock_profile", @"dock_fab"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x1d0, 16);
    if (!r4) goto label_0x04f510;

label_0x04f4c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04f4d4;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"dock_home", @"dock_friends", @"dock_publish", @"dock_messages", @"dock_search", @"dock_profile", @"dock_fab"]);
    r6 = hook_or_fn_0x4accec((*DYVal(v8))[0]);
    if (r6) goto label_0x04f500;
    if ((0 + 1) < r4) goto label_0x04f4c8;
    r7 = DYMsg(@[@"dock_home", @"dock_friends", @"dock_publish", @"dock_messages", @"dock_search", @"dock_profile", @"dock_fab"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x1d0, 16);
    if (r7) goto label_0x04f4c4;
    goto label_0x04f510;

label_0x04f500: ;
    r8 = DYMsg(r2, @selector(setBool:forKey:), 1, @"DYInsDockCustomIconsEnabled");

label_0x04f510: ;
    r9 = DYMsg(r2, @selector(objectForKey:), @"DYInsDYskinMasterEnabled");
    if (r9) goto label_0x04f54c;
    r10 = hook_or_fn_0x050468(r9, @"DYInsDYskinMasterEnabled");
    r11 = DYMsg(r2, @selector(setBool:forKey:), r10, @"DYInsDYskinMasterEnabled");
    r12 = DYMsg(r2, @selector(synchronize));

label_0x04f54c: ;
    r13 = hook_or_fn_0x050614();
    if (!r13) goto label_0x04f560;
    r14 = hook_or_fn_0x050650(r13);
    goto label_0x04f564;

label_0x04f560: ;
    r15 = hook_or_fn_0x050dcc();

label_0x04f564: ;
    r16 = DKSettingsRegisterItemBlock(@"DYInsDYskinMasterEnabled", __global_block_0x05648c);
    r17 = DKSettingsRegisterItemBlock(@"DYInsDYskinAppearanceMode", __global_block_0x0563f8);
    r18 = DKSettingsRegisterItemBlock(@"DYInsDYskinGlassMode", __global_block_0x056364);
    r19 = DKSettingsRegisterItemBlock(@"DYInsDYskinBlurIntensity", __global_block_0x0562f0);
    r20 = DKSettingsRegisterItemBlock(@"DYInsDYskinWallpaperPick", __global_block_0x0561a8);
    r21 = DKSettingsRegisterItemBlock(@"DYInsDYskinWallpaperClear", __global_block_0x0560e0);
    r22 = DKSettingsRegisterItemBlock(@"DYInsDYskinSparkles", __global_block_0x056050);
    r23 = DKSettingsRegisterItemBlock(@"DYInsDYskinFeatherMistAll", __global_block_0x055f88);
    r24 = DKSettingsRegisterItemBlock(@"DYInsDYskinSeparateWallpapers", __global_block_0x055ef8);
    r25 = DKSettingsRegisterItemBlock(@"DYInsDYskinWallpaperMsg", __global_block_0x055e3c);
    r26 = DKSettingsRegisterItemBlock(@"DYInsDYskinWallpaperChat", __global_block_0x055d80);
    r27 = DKSettingsRegisterItemBlock(@"DYInsDYskinWallpaperProfile", __global_block_0x055cc0);
    r28 = DKSettingsRegisterItemBlock(@"DYInsCommentWallpaper", __global_block_0x055918);
    r29 = DKSettingsRegisterItemBlock(@"DYInsCommentWallpaperBlur", __global_block_0x0558c4);
    r30 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockShowTitles", __global_block_0x055834);
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 3);
    r32 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 3);
    r33 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd8), 3);
    r34 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 3);
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x4f0, 16);
    if (!r36) goto label_0x04f898;

label_0x04f7e4: ;

label_0x04f7e8: ;
    if ((*DYVal(v8)) == g_data_0x7615e8) goto label_0x04f7f8;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x04f7f8: ;
    r38 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r39 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r40 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r41 = DKSettingsRegisterItemBlock(r38, &local_0x158, 2);
    if ((0 + 1) < r36) goto label_0x04f7e8;
    r42 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x4f0, 16);
    if (r42) goto label_0x04f7e4;
    r43 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockHideBadges", __global_block_0x055770, &local_0x190, &local_0x4f0);
    r44 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockGlow", __global_block_0x0556d8, &local_0x190, &local_0x4f0);
    r45 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockIconPreset", __global_block_0x055644, &local_0x190, &local_0x4f0);
    r46 = DKSettingsRegisterItemBlock(@"DYInsDockCustomIconsEnabled", __global_block_0x0555bc, &local_0x190, &local_0x4f0);
    r47 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4a0, 3);
    r48 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x488, 3);
    r49 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x470, 3);
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x458, 3);
    r51 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x440, 3);
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x428, 3);
    r53 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x410, 3);
    r54 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4b8, 7);
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x390, 16);
    if (!r55) goto label_0x04fbe0;

label_0x04fb30: ;

label_0x04fb34: ;
    if ((*DYVal(v8)) == g_data_0x7617e8) goto label_0x04fb44;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x04fb44: ;
    r57 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r58 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r59 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r60 = DKSettingsRegisterItemBlock(r57, &local_0xd8, 2);
    if ((0 + 1) < r55) goto label_0x04fb34;
    r61 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x390, 16);
    if (r61) goto label_0x04fb30;
    r62 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockCustomIcons", __global_block_0x0553b8, &local_0x110, &local_0x390);
    r63 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockFabSide", __global_block_0x055324, &local_0x110, &local_0x390);
    r64 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockOrder", __global_block_0x05529c, &local_0x110, &local_0x390);
    r65 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockScale", __global_block_0x05523c, &local_0x110, &local_0x390);
    r66 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockLength", __global_block_0x0551dc, &local_0x110, &local_0x390);
    r67 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockHeight", __global_block_0x05517c, &local_0x110, &local_0x390);
    r68 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockBlurPercent", __global_block_0x055118, &local_0x110, &local_0x390);
    r69 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockFabMode", __global_block_0x055084, &local_0x110, &local_0x390);
    r70 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockFabAction", __global_block_0x054ff0, &local_0x110, &local_0x390);
    r71 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockAutoCollapseSec", __global_block_0x054f90, &local_0x110, &local_0x390);
    r72 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockCollapseSide", __global_block_0x054efc, &local_0x110, &local_0x390);
    r73 = DKSettingsRegisterItemBlock(@"DYInsDYskinDockCollapseIcon", __global_block_0x054e68, &local_0x110, &local_0x390);
    r74 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailEnabled", __global_block_0x054d4c, &local_0x110, &local_0x390);
    r75 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailGlassStyle", __global_block_0x054cb8, &local_0x110, &local_0x390);
    r76 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailIconStyle", __global_block_0x054c24, &local_0x110, &local_0x390);
    r77 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailAutoCollapse", __global_block_0x054b94, &local_0x110, &local_0x390);
    r78 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailAutoCollapseSec", __global_block_0x054b30, &local_0x110, &local_0x390);
    r79 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailVerticalOffset", __global_block_0x054ac8, &local_0x110, &local_0x390);
    r80 = DKSettingsRegisterItemBlock(@"DYInsDYskinHomeRailLiveAdjust", __global_block_0x054a9c, &local_0x110, &local_0x390);
    r81 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x348, 3);
    r82 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x330, 3);
    r83 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x318, 3);
    r84 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x300, 3);
    r85 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2e8, 3);
    r86 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2d0, 3);
    r87 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x360, 6);
    r88 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r88) goto label_0x04fff8;

label_0x04ff4c: ;
    if ((*DYVal(v8)) == g_data_0x762168) goto label_0x04ff5c;
    r89 = DYCallSDK(objc_enumerationMutation, r87);

label_0x04ff5c: ;
    r90 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r91 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r92 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r93 = DKSettingsRegisterItemBlock(r90, &local_0x58, 2);
    if ((0 + 1) < r88) goto label_0x04ff50;
    r94 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r94) goto label_0x04ff4c;
    r95 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgEnabled", __global_block_0x054884, &local_0x90, &local_0x250);
    r96 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgHeaderMode", __global_block_0x0546ac, &local_0x90, &local_0x250);
    r97 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgListStyle", __global_block_0x0544a8, &local_0x90, &local_0x250);
    r98 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgBoardCardStyle", __global_block_0x0542d0, &local_0x90, &local_0x250);
    r99 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgBubbleWall", __global_block_0x054240, &local_0x90, &local_0x250);
    r100 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgBubbleGravity", __global_block_0x0541b0, &local_0x90, &local_0x250);
    r101 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgShowDaily", __global_block_0x054120, &local_0x90, &local_0x250);
    r102 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgShowBoardPieces", __global_block_0x054090, &local_0x90, &local_0x250);
    r103 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgShowCouple", __global_block_0x054000, &local_0x90, &local_0x250);
    r104 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgShowCountdown", __global_block_0x053f70, &local_0x90, &local_0x250);
    r105 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgDressIcon", __global_block_0x053ea0, &local_0x90, &local_0x250);
    r106 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgInteractIcon", __global_block_0x053adc, &local_0x90, &local_0x250);
    r107 = DKSettingsRegisterItemBlock(@"DYInsDYskinMsgCardStudio", __global_block_0x053a34, &local_0x90, &local_0x250);
    r108 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatEnabled", __global_block_0x053760, &local_0x90, &local_0x250);
    r109 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatStyle", __global_block_0x053538, &local_0x90, &local_0x250);
    r110 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTimelineAxis", __global_block_0x0534a8, &local_0x90, &local_0x250);
    r111 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTimelineNickColor", __global_block_0x053360, &local_0x90, &local_0x250);
    r112 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatHidePushGuide", __global_block_0x0532d0, &local_0x90, &local_0x250);
    r113 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatHideQuickBar", __global_block_0x053240, &local_0x90, &local_0x250);
    r114 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatNicknameMarquee", __global_block_0x0531b0, &local_0x90, &local_0x250);
    r115 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatInputMarquee", __global_block_0x053120, &local_0x90, &local_0x250);
    r116 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgGroupHeader", __global_block_0x053090, &local_0x90, &local_0x250);
    r117 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgAvatarShape", __global_block_0x053024, &local_0x90, &local_0x250);
    r118 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgAvatarShapeMode", __global_block_0x052f90, &local_0x90, &local_0x250);
    r119 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgAvatarSize", __global_block_0x052f20, &local_0x90, &local_0x250);
    r120 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgAvatarAlign", __global_block_0x052e8c, &local_0x90, &local_0x250);
    r121 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgDateFormat", __global_block_0x052df8, &local_0x90, &local_0x250);
    r122 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgHeaderFont", __global_block_0x052d8c, &local_0x90, &local_0x250);
    r123 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgHeaderColor", __global_block_0x052c44, &local_0x90, &local_0x250);
    r124 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgGroupSpacing", __global_block_0x052bd4, &local_0x90, &local_0x250);
    r125 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgMsgSpacing", __global_block_0x052b68, &local_0x90, &local_0x250);
    r126 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgBubbleMargin", __global_block_0x052afc, &local_0x90, &local_0x250);
    r127 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgSmallTime", __global_block_0x052a6c, &local_0x90, &local_0x250);
    r128 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgSmallTimeFont", __global_block_0x0529fc, &local_0x90, &local_0x250);
    r129 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgSmallTimeColor", __global_block_0x052454, &local_0x90, &local_0x250);
    r130 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgNamePill", __global_block_0x0523c4, &local_0x90, &local_0x250);
    r131 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgNamePillAlpha", __global_block_0x05235c, &local_0x90, &local_0x250);
    r132 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgRail", __global_block_0x0522cc, &local_0x90, &local_0x250);
    r133 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgRailSide", __global_block_0x052238, &local_0x90, &local_0x250);
    r134 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgRailBtn", __global_block_0x0521c8, &local_0x90, &local_0x250);
    r135 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgRailAlpha", __global_block_0x052160, &local_0x90, &local_0x250);
    r136 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgSpark", __global_block_0x0520cc, &local_0x90, &local_0x250);
    r137 = DKSettingsRegisterItemBlock(@"DYInsDYskinChatTgHideNativeTime", __global_block_0x052038, &local_0x90, &local_0x250);
    r138 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfileEnabled", __global_block_0x051e70, &local_0x90, &local_0x250);
    r139 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfileMode", __global_block_0x051ca0, &local_0x90, &local_0x250);
    r140 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfileBgMode", __global_block_0x051c0c, &local_0x90, &local_0x250);
    r141 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfilePurify", __global_block_0x051b7c, &local_0x90, &local_0x250);
    r142 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfileStatsGlow", __global_block_0x051aec, &local_0x90, &local_0x250);
    r143 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfileGridGlass", __global_block_0x051a5c, &local_0x90, &local_0x250);
    r144 = DKSettingsRegisterItemBlock(@"DYInsDYskinProfileGridGlow", __global_block_0x0519cc, &local_0x90, &local_0x250);
    r145 = DKSettingsRegisterItemBlock(@"DYInsDYskinUserDetailEnabled", __global_block_0x0517b4, &local_0x90, &local_0x250);
    r146 = DKSettingsRegisterItemBlock(@"DYInsDYskinUserDetailStyle", __global_block_0x05157c, &local_0x90, &local_0x250);
    r147 = DKSettingsRegisterItemBlock(@"DYInsDYskinExportShareCode", __global_block_0x051408, &local_0x90, &local_0x250);
    r148 = DKSettingsRegisterItemBlock(@"DYInsDYskinImportShareCode", __global_block_0x051208, &local_0x90, &local_0x250);
    r149 = DYCallSDK(dispatch_time, 0, 0x14dc9380, &local_0x90, &local_0x250);
    r150 = DYCallSDK(dispatch_after, r149, dispatch_main_q, __global_block_0x05112c, &local_0x250);
    if (stack_chk_guard != v8) goto label_0x050464;
    return;

label_0x050464: ;

label_0x04f4c8: ;
label_0x04f4d4: ;
label_0x04f898: ;
label_0x04fbe0: ;
label_0x04ff50: ;
label_0x04fff8: ;
label_0x050450: ;
    return;
}

// [0x0cbcc0..0x0cc144] // Refs: AWEIMGroupImpl.GroupZoneEntryBarView, AWEIMGroupZoneConversationComponent, AWEIMMessageListNaviBarBackAndUnreadCountComponent, AWEIMMessageListNaviBarChatDetailComponent
__attribute__((constructor)) static void DYins_Constructor_043_0x0cbcc0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x110, local_0x30, local_0x78, local_0x8, local_0xf8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x0cc12c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d050 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d058 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d060 = r4;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 3);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 3);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x110, 3);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf8, 3);
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 6);
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r12) goto label_0x0cbf50;

label_0x0cbef8: ;
    if ((*DYVal(v8)) == g_data_0x76f948) goto label_0x0cbf08;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x0cbf08: ;
    r14 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r15 = DKSettingsRegisterItemBlock(r14, &local_0x8, 0);
    if ((0 + 1) < r12) goto label_0x0cbefc;
    r16 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r16) goto label_0x0cbef8;
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), &local_0x8, &local_0x30, &local_0x78);
    g_data_0x88d068 = r17;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), @selector(updateWithCount:), &hook_or_fn_0x0cc1d0, 0x88d070);
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), @selector(p_updateUI), &hook_or_fn_0x0cc254, 0x88d078);
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), @selector(hitTest:withEvent:), &hook_or_fn_0x0cc280, 0x88d080);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarBackAndUnreadCountComponent"), DYCallSDK(objc_getClass, "AWEIMNavigationUnreadView"), @selector(hitTest:withEvent:), &hook_or_fn_0x0cc280);
    g_data_0x88d088 = r18;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarBackAndUnreadCountComponent"), @selector(naviBarView), &hook_or_fn_0x0cc30c, 0x88d090);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListOnLineComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarBackAndUnreadCountComponent"), @selector(naviBarView), &hook_or_fn_0x0cc30c);
    g_data_0x88d098 = r19;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListOnLineComponent"), @selector(naviBarTitleCustomView), &hook_or_fn_0x0cc418, 0x88d0a0);
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleAvatarComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListOnLineComponent"), @selector(naviBarTitleCustomView), &hook_or_fn_0x0cc418);
    g_data_0x88d0a8 = r20;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleAvatarComponent"), @selector(p_updateDots), &hook_or_fn_0x0cc464, 0x88d0b0);
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleAvatarComponent"), @selector(naviBarTitleCustomView), &hook_or_fn_0x0cc490, 0x88d0b8);
    r21 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviVoIPEntryComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarTitleAvatarComponent"), @selector(naviBarTitleCustomView), &hook_or_fn_0x0cc490);
    g_data_0x88d0c0 = r21;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListNaviVoIPEntryComponent"), @selector(naviBarView), &hook_or_fn_0x0cc4c8, 0x88d0c8);
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarChatDetailComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviVoIPEntryComponent"), @selector(naviBarView), &hook_or_fn_0x0cc4c8);
    g_data_0x88d0d0 = r22;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarChatDetailComponent"), @selector(naviBarView), &hook_or_fn_0x0cc514, 0x88d0d8);
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarGroupZoneToggleComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarChatDetailComponent"), @selector(naviBarView), &hook_or_fn_0x0cc514);
    g_data_0x88d0e0 = r23;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarGroupZoneToggleComponent"), @selector(naviBarView), &hook_or_fn_0x0cc550, 0x88d0e8);
    r24 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMGroupZoneConversationComponent"), DYCallSDK(objc_getClass, "AWEIMMessageListNaviBarGroupZoneToggleComponent"), @selector(naviBarView), &hook_or_fn_0x0cc550);
    g_data_0x88d0f0 = r24;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMGroupZoneConversationComponent"), @selector(desiredGroupZoneHeight), &hook_or_fn_0x0cc58c, 0x88d0f8);
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(objc_getClass, "AWEIMGroupZoneConversationComponent"), @selector(hostVC_viewDidLoad), &hook_or_fn_0x0cc5cc, 0x88d100);
    r25 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), DYCallSDK(objc_getClass, "AWEIMGroupZoneConversationComponent"), @selector(hostVC_viewDidLoad), &hook_or_fn_0x0cc5cc);
    g_data_0x88d108 = r25;
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(layoutSubviews), &hook_or_fn_0x0cc63c, 0x88d110);
    DYins_GatedHookMethod("DKChatTopClean", DYCallSDK(NSClassFromString, @"AWEIMGroupImpl.GroupZoneEntryBarView"), @selector(hitTest:withEvent:), &hook_or_fn_0x0cc668, 0x88d118);
    if (stack_chk_guard != @selector(instances)) goto label_0x0cc140;
    return;

label_0x0cc140: ;

label_0x0cbefc: ;
label_0x0cbf50: ;
label_0x0cc12c: ;
    return;
}

// [0x1239ec..0x123b78] // Keys: DYInsHideChatVideoBottomBar | Refs: AWEAwemeDetailBottomBarCoordinator, AWEAwemeDetailTableViewController, AWEAwemeIMDetailTableViewController, AWECommentInputBackgroundView
__attribute__((constructor)) static void DYins_Constructor_044_0x1239ec(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x123a0c;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), arg1, arg2, arg3);
    g_data_0x88d1e8 = r2;
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(canShowFixedBottomBar), &hook_or_fn_0x123b78, 0x88d1f0);
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(setBottomBarHidden:), &hook_or_fn_0x123bb0, 0x88d1f8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeIMDetailTableViewController"), DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(setBottomBarHidden:), &hook_or_fn_0x123bb0);
    g_data_0x88d200 = r3;
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWEAwemeIMDetailTableViewController"), @selector(setBottomBarHidden:), &hook_or_fn_0x123be0, 0x88d208);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailBottomBarCoordinator"), DYCallSDK(objc_getClass, "AWEAwemeIMDetailTableViewController"), @selector(setBottomBarHidden:), &hook_or_fn_0x123be0);
    g_data_0x88d210 = r4;
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWEAwemeDetailBottomBarCoordinator"), @selector(updateBottomBarWithAweme:updateTiming:), &hook_or_fn_0x123c10, 0x88d218);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMFeedVideoQuickReplayInputViewController"), DYCallSDK(objc_getClass, "AWEAwemeDetailBottomBarCoordinator"), @selector(updateBottomBarWithAweme:updateTiming:), &hook_or_fn_0x123c10);
    g_data_0x88d220 = r5;
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWEIMFeedVideoQuickReplayInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x123c9c, 0x88d228);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), DYCallSDK(objc_getClass, "AWEIMFeedVideoQuickReplayInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x123c9c);
    g_data_0x88d230 = r6;
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(didMoveToWindow), &hook_or_fn_0x123d9c, 0x88d238);
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x123dc8, 0x88d240);
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEAwemeDetailBottomBarCoordinator"), @selector(updateBottomBarBackgroundViewWithBottomBarView:), @selector(layoutSubviews), &hook_or_fn_0x123dc8);
    if (!r7) goto label_0x123b60;
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEAwemeDetailBottomBarCoordinator"), @selector(bottomBarBackgroundView), @selector(layoutSubviews), &hook_or_fn_0x123dc8);
    if (!r8) goto label_0x123b60;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailBottomBarCoordinator"), @selector(bottomBarBackgroundView), @selector(layoutSubviews), &hook_or_fn_0x123dc8);
    DYins_GatedHookMethod("DKChatVideoBottomBar", DYCallSDK(objc_getClass, "AWEAwemeDetailBottomBarCoordinator"), @selector(updateBottomBarBackgroundViewWithBottomBarView:), &hook_or_fn_0x123df4, 0x88d248);

label_0x123b60: ;
    DKSettingsRegisterItemBlock(@"DYInsHideChatVideoBottomBar", __global_block_0x123e3c);
    return;

label_0x123a0c: ;
    return;
}

// [0x153a6c..0x153b4c] // Keys: DYInsCommentSortEnabled, DYInsCommentSortFrostBlur, DYInsCommentSortFrostTone, DYInsCommentSortMenuStyle | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_045_0x153a6c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x153b44;
    r2 = DKSettingsRegisterItemBlock(@"DYInsCommentSortEnabled", __global_block_0x155034, arg2, arg3);
    r3 = DKSettingsRegisterItemBlock(@"DYInsCommentSortMenuStyle", __global_block_0x154fc8, arg2, arg3);
    r4 = DKSettingsRegisterItemBlock(@"DYInsCommentSortFrostBlur", __global_block_0x154f8c, arg2, arg3);
    r5 = DKSettingsRegisterItemBlock(@"DYInsCommentSortFrostTone", __global_block_0x154f30, arg2, arg3);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), @"DIProCommentWaveLayoutDidUpdate", 0, r7, __global_block_0x154f2c);
    r9 = DKPrefBool(@"DYInsCommentSortEnabled", __global_block_0x154f30, @"DIProCommentWaveLayoutDidUpdate", 0);
    if (!r9) goto label_0x153b44;
    hook_or_fn_0x153b4c(r9, __global_block_0x154f30, @"DIProCommentWaveLayoutDidUpdate", 0);
    return;

label_0x153b44: ;
    return;
}

// [0x18ba54..0x18bbd4] // Keys: DYInsCommentReplyBottomBarMode | Refs: AWEAwemeDetailBottomBarCoordinator, AWEAwemeDetailTableViewController, NSHashTable, NSNotificationCenter
__attribute__((constructor)) static void DYins_Constructor_046_0x18ba54(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal w8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x18ba78;
    return;

label_0x18ba78: ;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d378 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d380 = r3;
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEAwemeDetailTableViewController"), @selector(bottomBarCoordinator));
    if (!r4) goto label_0x18bae8;
    r5 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEAwemeDetailBottomBarCoordinator"), @selector(awe_basicFrameFillBackgroundView));
    goto label_0x18baec;

label_0x18bae8: ;

label_0x18baec: ;
    g_data_0x88bdf6 = w8;
    r6 = hook_or_fn_0x18bbd4();
    if (!r6) goto label_0x18bb00;
    r7 = hook_or_fn_0x18bbe0(r6);

label_0x18bb00: ;
    r8 = DKSettingsRegisterItemBlock(@"DYInsCommentReplyBottomBarMode", __global_block_0x18d284);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r11 = DYMsg(r9, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UITextViewTextDidBeginEditingNotification), 0, r10, __global_block_0x18d164);
    g_data_0x88d368 = r11;
    r12 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r13 = DYMsg(r9, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UITextViewTextDidEndEditingNotification), 0, r12, __global_block_0x18bc08);
    g_data_0x88d370 = r13;
    return;
}

// [0x190430..0x190488] // Keys: DYInsChatSparkEnabled, DYInsChatSparkManage
__attribute__((constructor)) static void DYins_Constructor_047_0x190430(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x190448;
    return;

label_0x190448: ;
    r2 = hook_or_fn_0x190488();
    r3 = DKSettingsRegisterItemBlock(@"DYInsChatSparkEnabled", __global_block_0x1918b4);
    r4 = DKSettingsRegisterItemBlock(@"DYInsChatSparkManage", __global_block_0x191238);
    DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1904b0);
    return;
}

// [0x1b8c2c..0x1b8c70] // Keys: DYInsCommentCopyWithoutName
__attribute__((constructor)) static void DYins_Constructor_048_0x1b8c2c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1b8c68;
    r2 = DKSettingsRegisterItemBlock(@"DYInsCommentCopyWithoutName", __global_block_0x1b9014, arg2, arg3);
    r3 = DKPrefBool(@"DYInsCommentCopyWithoutName", __global_block_0x1b9014, arg2, arg3);
    if (!r3) goto label_0x1b8c68;
    hook_or_fn_0x1b8c70(r3, __global_block_0x1b9014, arg2, arg3);
    return;

label_0x1b8c68: ;
    return;
}

// [0x1d3e20..0x1d4108] // Keys: DYInsExtraLiveViewerCount, DYInsExtra_AutoSparkAutoCheckOnLaunch, DYInsExtra_AutoSparkEnabled, DYInsExtra_AutoSparkHideAllToast | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_049_0x1d3e20(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d3e40;
    return;

label_0x1d3e40: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsExtra_AutoSparkEnabled", __global_block_0x1d565c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsExtra_SparkMyUID", __global_block_0x1d5534);
    r4 = DKSettingsRegisterItemBlock(@"DYInsExtra_SparkTargets", __global_block_0x1d53f4);
    r5 = DKSettingsRegisterItemBlock(@"DYInsExtra_SparkMessage", __global_block_0x1d5344);
    r6 = DKSettingsRegisterItemBlock(@"DYInsExtra_SparkProgress", __global_block_0x1d52d0);
    r7 = DKSettingsRegisterItemBlock(@"DYInsExtra_SparkTimeWindow", __global_block_0x1d5250);
    r8 = DKSettingsRegisterItemBlock(@"DYInsExtra_AutoSparkShowToast", __global_block_0x1d523c);
    r9 = DKSettingsRegisterItemBlock(@"DYInsExtra_AutoSparkShowAllDone", __global_block_0x1d5228);
    r10 = DKSettingsRegisterItemBlock(@"DYInsExtra_AutoSparkAutoCheckOnLaunch", __global_block_0x1d5214);
    r11 = DKSettingsRegisterItemBlock(@"DYInsExtra_AutoSparkHideAllToast", __global_block_0x1d5200);
    r12 = DKSettingsRegisterItemBlock(@"DYInsExtra_RecallGuardEnabled", __global_block_0x1d5170);
    r13 = DKSettingsRegisterItemBlock(@"DYInsExtra_RecallShowToast", __global_block_0x1d515c);
    r14 = DKSettingsRegisterItemBlock(@"DYInsExtra_RecallArchive", __global_block_0x1d5084);
    r15 = DKSettingsRegisterItemBlock(@"DYInsExtraLiveViewerCount", __global_block_0x1d4fec);
    r16 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftEnabled", __global_block_0x1d4ef4);
    r17 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftDiamond", __global_block_0x1d4ae4);
    r18 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftWealthEnabled", __global_block_0x1d4a8c);
    r19 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftWealthLv", __global_block_0x1d4714);
    r20 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftSyncRank", __global_block_0x1d4700);
    r21 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftRareVault", __global_block_0x1d4658);
    r22 = DKSettingsRegisterItemBlock(@"DYInsExtra_LiveGiftReset", __global_block_0x1d45ac);
    r23 = DKSettingsRegisterItemBlock(@"DYInsExtra_JokerEnabled", __global_block_0x1d44d4);
    r24 = DKSettingsRegisterItemBlock(@"DYInsExtra_JokerPullRestore", __global_block_0x1d44c0);
    r25 = DKSettingsRegisterItemBlock(@"DYInsExtra_JokerAutoRestore", __global_block_0x1d44ac);
    r26 = DKSettingsRegisterItemBlock(@"DYInsExtra_JokerPickTarget", __global_block_0x1d4380);
    r27 = DKSettingsRegisterItemBlock(@"DYInsExtra_JokerRestoreNow", __global_block_0x1d430c);
    r28 = DKSettingsRegisterItemBlock(@"DYInsExtra_MiniAppAdSkipEnabled", __global_block_0x1d427c);
    r29 = DKSettingsRegisterItemBlock(@"DYInsExtra_MiniAppAdSkipMode", __global_block_0x1d4260);
    r30 = DKSettingsRegisterItemBlock(@"DYInsExtra_MiniAppAdSkipToast", __global_block_0x1d424c);
    r31 = DYCallSDK(dispatch_time, 0, 0xd09dc300);
    r32 = DYCallSDK(dispatch_after, r31, dispatch_main_q, __global_block_0x1d4180);
    r33 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r34 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r35 = DYMsg(r33, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r34, __global_block_0x1d4108);
    return;
}

// [0x1d6288..0x1d632c] // Keys: DYInsLiveAutoExitOnEnd, DYInsLiveSleepTimerMinutes | Refs: IESLiveAudienceViewController
__attribute__((constructor)) static void DYins_Constructor_050_0x1d6288(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d62a8;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DILiveAutoExit", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidAppear:), &hook_or_fn_0x1d632c, 0x88d7e8);
    DYins_GatedHookMethod("DILiveAutoExit", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x1d63a4, 0x88d7e0);
    r3 = DYCallSDK(dispatch_time, 0, 0x1dcd6500, @selector(viewWillDisappear:), &hook_or_fn_0x1d63a4);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x1d69a0, &hook_or_fn_0x1d63a4);
    r5 = DKSettingsRegisterItemBlock(@"DYInsLiveAutoExitOnEnd", __global_block_0x1d68d4, __global_block_0x1d69a0, &hook_or_fn_0x1d63a4);
    DKSettingsRegisterItemBlock(@"DYInsLiveSleepTimerMinutes", __global_block_0x1d63d0, __global_block_0x1d69a0, &hook_or_fn_0x1d63a4);
    return;

label_0x1d62a8: ;
    return;
}

// [0x1d6e20..0x1d6fec] // Keys: DYInsCommentExactTime, DYInsDisableAwemeViewRecord, DYInsDisableProfileVisitRec, DYInsLiveHideCellularAlert
__attribute__((constructor)) static void DYins_Constructor_051_0x1d6e20(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d6e3c;
    return;

label_0x1d6e3c: ;
    r2 = hook_or_fn_0x1d6fec();
    if (!r2) goto label_0x1d6e50;
    r3 = hook_or_fn_0x1d718c(r2);

label_0x1d6e50: ;
    r4 = DKSettingsRegisterItemBlock(@"DYInsCommentExactTime", __global_block_0x1d7394);
    r5 = DKSettingsRegisterItemBlock(@"DYInsDisableAwemeViewRecord", __global_block_0x1d7380);
    r6 = DKSettingsRegisterItemBlock(@"DYInsDisableProfileVisitRec", __global_block_0x1d736c);
    r7 = DKSettingsRegisterItemBlock(@"DYInsLiveHideShareCompanion", __global_block_0x1d7358);
    r8 = DKSettingsRegisterItemBlock(@"DYInsLiveHidePlayground", __global_block_0x1d7344);
    r9 = DKSettingsRegisterItemBlock(@"DYInsLiveHideCloseBtn", __global_block_0x1d7330);
    r10 = DKSettingsRegisterItemBlock(@"DYInsLiveHideFullscreenBtn", __global_block_0x1d731c);
    r11 = DKSettingsRegisterItemBlock(@"DYInsLiveHideMirrorBtn", __global_block_0x1d7308);
    r12 = DKSettingsRegisterItemBlock(@"DYInsLiveHideClearBtn", __global_block_0x1d72f4);
    r13 = DKSettingsRegisterItemBlock(@"DYInsLiveHideGiftPavilion", __global_block_0x1d72e0);
    r14 = DKSettingsRegisterItemBlock(@"DYInsLiveHideHotRank", __global_block_0x1d72cc);
    r15 = DKSettingsRegisterItemBlock(@"DYInsLiveHideRedPacket", __global_block_0x1d72b8);
    r16 = DKSettingsRegisterItemBlock(@"DYInsLiveHideKTVSong", __global_block_0x1d72a4);
    r17 = DKSettingsRegisterItemBlock(@"DYInsLiveHideGoodsPromo", __global_block_0x1d7290);
    r18 = DKSettingsRegisterItemBlock(@"DYInsLiveHideLikeAnim", __global_block_0x1d727c);
    r19 = DKSettingsRegisterItemBlock(@"DYInsLiveHideEnterEffect", __global_block_0x1d7268);
    r20 = DKSettingsRegisterItemBlock(@"DYInsLiveHideScrollDanmaku", __global_block_0x1d7254);
    r21 = DKSettingsRegisterItemBlock(@"DYInsLiveHideHotMessage", __global_block_0x1d7240);
    r22 = DKSettingsRegisterItemBlock(@"DYInsLiveHideGiftChallenge", __global_block_0x1d722c);
    r23 = DKSettingsRegisterItemBlock(@"DYInsLiveHideCellularAlert", __global_block_0x1d71b4);
    return;
}

// [0x1d9a8c..0x1d9ae8] // Keys: DYInsPro_VoiceEmojiEnabled
__attribute__((constructor)) static void DYins_Constructor_052_0x1d9a8c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d9aa8;
    return;

label_0x1d9aa8: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsPro_VoiceEmojiEnabled", __global_block_0x1dd7e0);
    r3 = hook_or_fn_0x1d9ae8(r2, __global_block_0x1dd7e0);
    r4 = DYCallSDK(dispatch_time, 0, 0x47868c00);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, __global_block_0x1d9b10);
    return;
}

// [0x1dd848..0x1dd960] // Refs: AWECommentFullScreenContainerViewController, AWEDPlayerViewController_Merge, AWEPlayInteractionCommentPanelController, AWEPlayVideoViewController
__attribute__((constructor)) static void DYins_Constructor_053_0x1dd848(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1dd958;
    r2 = hook_or_fn_0x020734(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1dd958;
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIView"), arg1, arg2, arg3);
    g_data_0x88db68 = r3;
    DYins_GatedHookMethod("DKCommentFullBackdrop", DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x1dd960, 0x88db70);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentFullScreenContainerViewController"), DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x1dd960);
    g_data_0x88db78 = r4;
    DYins_GatedHookMethod("DKCommentFullBackdrop", DYCallSDK(objc_getClass, "AWECommentFullScreenContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x1dda08, 0x88db80);
    DYins_GatedHookMethod("DKCommentFullBackdrop", DYCallSDK(objc_getClass, "AWECommentFullScreenContainerViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x1ddbe0, 0x88db88);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionCommentPanelController"), DYCallSDK(objc_getClass, "AWECommentFullScreenContainerViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x1ddbe0);
    g_data_0x88db90 = r5;
    DYins_GatedHookMethod("DKCommentFullBackdrop", DYCallSDK(objc_getClass, "AWEPlayInteractionCommentPanelController"), @selector(enableShowInnerPiPWhenFullScreen), &hook_or_fn_0x1ddd08, 0x88db98);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEPlayInteractionCommentPanelController"), @selector(enableShowInnerPiPWhenFullScreen), &hook_or_fn_0x1ddd08);
    g_data_0x88dba0 = r6;
    DYins_GatedHookMethod("DKCommentFullBackdrop", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(playerWillLoopPlaying:), &hook_or_fn_0x1ddd50, 0x88dba8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(playerWillLoopPlaying:), &hook_or_fn_0x1ddd50);
    g_data_0x88dbb0 = r7;
    DYins_GatedHookMethod("DKCommentFullBackdrop", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(pause), &hook_or_fn_0x1dddf4);
    return;

label_0x1dd958: ;
    return;
}

// [0x1e5a00..0x1e5c3c] // Keys: DYInsPro_SaveCommentAudio, DYInsPro_SavedAudioList, DYInsPro_VoiceChangerEnabled, DYInsPro_VoiceChangerPitch | Refs: AWECommentAudioPlayerManager, AWECommentAudioRecorderController, AWECommentAudioUploadManager, AWECommentLongPressPanelAdaptar
__attribute__((constructor)) static void DYins_Constructor_054_0x1e5a00(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1e5a20;
    return;

label_0x1e5a20: ;
    r2 = hook_or_fn_0x1e37bc();
    if ((r2 & 1)) goto label_0x1e5a40;
    r3 = hook_or_fn_0x1e383c(r2);
    if ((r3 & 1)) goto label_0x1e5a40;
    r4 = hook_or_fn_0x1e5c3c(r3);
    if (!r4) goto label_0x1e5a44;

label_0x1e5a40: ;
    r5 = hook_or_fn_0x1e5c80();

label_0x1e5a44: ;
    r6 = DKSettingsRegisterItemBlock(@"DYInsPro_SaveCommentAudio", __global_block_0x1e71fc);
    r7 = DKSettingsRegisterItemBlock(@"DYInsPro_SavedAudioList", __global_block_0x1e71d0);
    r8 = DKSettingsRegisterItemBlock(@"DYInsPro_VoiceChangerEnabled", __global_block_0x1e7160);
    r9 = DKSettingsRegisterItemBlock(@"DYInsPro_VoiceChangerPreset", __global_block_0x1e7144);
    r10 = DKSettingsRegisterItemBlock(@"DYInsPro_VoiceChangerPitch", __global_block_0x1e7118);
    r11 = DKSettingsRegisterItemBlock(@"DYInsPro_VoiceChangerRate", __global_block_0x1e70ec);
    r12 = DKSettingsRegisterItemBlock(@"DYInsPro_VoicePackEnabled", __global_block_0x1e707c);
    r13 = DKSettingsRegisterItemBlock(@"DYInsPro_VoicePackOneShot", __global_block_0x1e7068);
    r14 = DKSettingsRegisterItemBlock(@"DYInsPro_VoicePackManage", __global_block_0x1e6eec);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentAudioPlayerManager"), __global_block_0x1e6eec);
    g_data_0x88dbf0 = r15;
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioPlayerManager"), @selector(playAudioWithVideoModel:startTime:audioEffectExternInfo:), &hook_or_fn_0x1e5ca8, 0x88dbf8);
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioPlayerManager"), @selector(playAudioWithVideoModel:startTime:), &hook_or_fn_0x1e5d08, 0x88dc00);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentLongPressPanelAdaptar"), DYCallSDK(objc_getClass, "AWECommentAudioPlayerManager"), @selector(playAudioWithVideoModel:startTime:), &hook_or_fn_0x1e5d08);
    g_data_0x88dc08 = r16;
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentLongPressPanelAdaptar"), @selector(showLongPressPanelWithParam:config:showSheetCompletion:dismissSheetCompletion:), &hook_or_fn_0x1e5d58, 0x88dc10);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentAudioRecorderController"), DYCallSDK(objc_getClass, "AWECommentLongPressPanelAdaptar"), @selector(showLongPressPanelWithParam:config:showSheetCompletion:dismissSheetCompletion:), &hook_or_fn_0x1e5d58);
    g_data_0x88dc18 = r17;
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioRecorderController"), @selector(audioRecorderStartRecord:error:), &hook_or_fn_0x1e605c, 0x88dc20);
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioRecorderController"), @selector(clear), &hook_or_fn_0x1e60a8, 0x88dc28);
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioRecorderController"), @selector(setAudioFilePath:), &hook_or_fn_0x1e60c0, 0x88dc30);
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioRecorderController"), @selector(audioRecorderDidFinishRecording:success:error:), &hook_or_fn_0x1e611c, 0x88dc38);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentAudioUploadManager"), DYCallSDK(objc_getClass, "AWECommentAudioRecorderController"), @selector(audioRecorderDidFinishRecording:success:error:), &hook_or_fn_0x1e611c);
    g_data_0x88dc40 = r18;
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioUploadManager"), @selector(startUploadAudioWithFilePath:), &hook_or_fn_0x1e625c, 0x88dc48);
    DYins_GatedHookMethod("DIProCommentVoice", DYCallSDK(objc_getClass, "AWECommentAudioUploadManager"), @selector(uploadAudioWithFilePath:completion:), &hook_or_fn_0x1e62bc, 0x88dc50);
    return;
}

// [0x1e9aa8..0x1e9da8] // Keys: DYInsPro_FontManager | Refs: IESIMTextKitLabel, NSNotificationCenter, NSOperationQueue, UIFont
__attribute__((constructor)) static void DYins_Constructor_055_0x1e9aa8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1e9acc;
    return;

label_0x1e9acc: ;
    r2 = hook_or_fn_0x1e9044();
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r5 = DYMsg(r3, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSConfigDidChangeNotification", 0, r4, __global_block_0x1ead94);
    r6 = DKSettingsRegisterItemBlock(@"DYInsPro_FontManager", __global_block_0x1eac90, @"TKKSConfigDidChangeNotification", 0);
    r7 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "UIFont"), __global_block_0x1eac90, @"TKKSConfigDidChangeNotification", 0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIFont"), __global_block_0x1eac90, @"TKKSConfigDidChangeNotification", 0);
    g_data_0x88dc60 = r8;
    r9 = DYCallSDK(class_getSuperclass, r7, __global_block_0x1eac90, @"TKKSConfigDidChangeNotification", 0);
    g_data_0x88dc68 = r9;
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(systemFontOfSize:), &hook_or_fn_0x1e9da8, 0x88dc70);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(boldSystemFontOfSize:), &hook_or_fn_0x1e9e58, 0x88dc78);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(italicSystemFontOfSize:), &hook_or_fn_0x1e9f08, 0x88dc80);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(systemFontOfSize:weight:), &hook_or_fn_0x1e9fb8, 0x88dc88);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(systemFontOfSize:weight:width:), &hook_or_fn_0x1ea068, 0x88dc90);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(monospacedSystemFontOfSize:weight:), &hook_or_fn_0x1ea124, 0x88dc98);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(monospacedDigitSystemFontOfSize:weight:), &hook_or_fn_0x1ea1d4, 0x88dca0);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(preferredFontForTextStyle:), &hook_or_fn_0x1ea284, 0x88dca8);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(preferredFontForTextStyle:compatibleWithTraitCollection:), &hook_or_fn_0x1ea328, 0x88dcb0);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(fontWithName:size:), &hook_or_fn_0x1ea3cc, 0x88dcb8);
    DYins_GatedHookMethod("DIProFontManager", r7, @selector(fontWithDescriptor:size:), &hook_or_fn_0x1ea49c, 0x88dcc0);
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "UIFont"), @selector(fontWithSize:), &hook_or_fn_0x1ea5f4, 0x88dcc8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UILabel"), DYCallSDK(objc_getClass, "UIFont"), @selector(fontWithSize:), &hook_or_fn_0x1ea5f4);
    g_data_0x88dcd0 = r10;
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "UILabel"), @selector(setFont:), &hook_or_fn_0x1ea678, 0x88dcd8);
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "UILabel"), @selector(setAttributedText:), &hook_or_fn_0x1ea6e8, 0x88dce0);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UITextField"), DYCallSDK(objc_getClass, "UILabel"), @selector(setAttributedText:), &hook_or_fn_0x1ea6e8);
    g_data_0x88dce8 = r11;
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "UITextField"), @selector(setFont:), &hook_or_fn_0x1ea75c, 0x88dcf0);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UITextView"), DYCallSDK(objc_getClass, "UITextField"), @selector(setFont:), &hook_or_fn_0x1ea75c);
    g_data_0x88dcf8 = r12;
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "UITextView"), @selector(setFont:), &hook_or_fn_0x1ea7cc, 0x88dd00);
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "UITextView"), @selector(setAttributedText:), &hook_or_fn_0x1ea83c, 0x88dd08);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "YYLabel"), DYCallSDK(objc_getClass, "UITextView"), @selector(setAttributedText:), &hook_or_fn_0x1ea83c);
    g_data_0x88dd10 = r13;
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "YYLabel"), @selector(setFont:), &hook_or_fn_0x1ea8b0, 0x88dd18);
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "YYLabel"), @selector(setAttributedText:), &hook_or_fn_0x1ea920, 0x88dd20);
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "YYLabel"), @selector(setTextLayout:), &hook_or_fn_0x1ea994, 0x88dd28);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMTextKitLabel"), DYCallSDK(objc_getClass, "YYLabel"), @selector(setTextLayout:), &hook_or_fn_0x1ea994);
    g_data_0x88dd30 = r14;
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(setAttributedText:), &hook_or_fn_0x1eaab8, 0x88dd38);
    DYins_GatedHookMethod("DIProFontManager", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(setTextLayout:), &hook_or_fn_0x1eab2c, 0x88dd40);
    return;
}

// [0x1f0a60..0x1f0c58] // Keys: DYInsPro_LiveAutoLikeEnabled, DYInsPro_LiveAutoLikeInterval, DYInsPro_LiveAutoLikeTarget, DYInsPro_LiveLuckyAutoJoin | Refs: IESLiveAudienceViewController, IESLiveLotteryFloatingView, IESLiveLotteryFragment, IESLiveLotteryStore
__attribute__((constructor)) static void DYins_Constructor_056_0x1f0a60(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f0a80;
    return;
    if (!DYCallSDK(objc_getClass, "IESLiveAudienceViewController")) goto label_0x1f0b84;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), arg1, arg2, arg3);
    g_data_0x88dd88 = r2;
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidAppear:), &hook_or_fn_0x1f0c58, 0x88dd90);
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x1f0ca4, 0x88dd98);
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(roomWillResignActive:), &hook_or_fn_0x1f0d04, 0x88dda0);
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(onStartLeaveRoomAnimation), &hook_or_fn_0x1f0d58, 0x88dda8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveLotteryStore"), DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(onStartLeaveRoomAnimation), &hook_or_fn_0x1f0d58);
    g_data_0x88ddb0 = r3;
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveLotteryStore"), @selector(setCurrentLottery:), &hook_or_fn_0x1f0d9c, 0x88ddb8);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveLotteryFragment"), DYCallSDK(objc_getClass, "IESLiveLotteryStore"), @selector(setCurrentLottery:), &hook_or_fn_0x1f0d9c);
    g_data_0x88ddc0 = r4;
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveLotteryFragment"), @selector(setStore:), &hook_or_fn_0x1f0df0, 0x88ddc8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveLotteryFloatingView"), DYCallSDK(objc_getClass, "IESLiveLotteryFragment"), @selector(setStore:), &hook_or_fn_0x1f0df0);
    g_data_0x88ddd0 = r5;
    DYins_GatedHookMethod("DIProLiveTools", DYCallSDK(objc_getClass, "IESLiveLotteryFloatingView"), @selector(updateTime:), &hook_or_fn_0x1f0e60, 0x88ddd8);

label_0x1f0b84: ;
    r6 = hook_or_fn_0x1f0ec0(0);
    r7 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveRecordEnabled", __global_block_0x1f14cc);
    r8 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveRecordQuality", __global_block_0x1f14b0);
    r9 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveAutoLikeEnabled", __global_block_0x1f140c);
    r10 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveAutoLikeTarget", __global_block_0x1f13e0);
    r11 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveAutoLikeInterval", __global_block_0x1f13b4);
    r12 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveLuckyEnabled", __global_block_0x1f135c);
    r13 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveLuckyAutoJoin", __global_block_0x1f1348);
    r14 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveLuckyLeadSec", __global_block_0x1f1318);
    r15 = DKSettingsRegisterItemBlock(@"DYInsPro_LiveLuckySkipFans", __global_block_0x1f1304);
    DKSettingsRegisterItemBlock(@"DYInsPro_LiveLuckyHistory", __global_block_0x1f1138);
    return;

label_0x1f0a80: ;
    return;
}

// [0x1f55b4..0x1f5694] // Keys: DYInsPro_SpecialFollowAlerts, DYInsPro_SpecialFollowEnabled, DYInsPro_SpecialFollowEvents, DYInsPro_SpecialFollowInterval | Refs: AWEUserDetailViewController
__attribute__((constructor)) static void DYins_Constructor_057_0x1f55b4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f55d0;
    return;

label_0x1f55d0: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsPro_SpecialFollowEnabled", __global_block_0x1f603c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsPro_SpecialFollowInterval", __global_block_0x1f6008);
    r4 = DKSettingsRegisterItemBlock(@"DYInsPro_SpecialFollowAlerts", __global_block_0x1f5ff4);
    r5 = DKSettingsRegisterItemBlock(@"DYInsPro_SpecialFollowManage", __global_block_0x1f5f78);
    r6 = DKSettingsRegisterItemBlock(@"DYInsPro_SpecialFollowEvents", __global_block_0x1f5efc);
    r7 = DYCallSDK(dispatch_time, 0, 0xee6b2800);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, __global_block_0x1f5ddc);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserDetailViewController"), dispatch_main_q, __global_block_0x1f5ddc);
    DYins_GatedHookMethod("DIProSpecialFollow", DYCallSDK(objc_getClass, "AWEUserDetailViewController"), @selector(viewDidAppear:), &hook_or_fn_0x1f5694, 0x88de00);
    return;
}

// [0x1f60a4..0x1f66e0] // Keys: DYInsHideCommentMenu., DYInsPro_AutoOriginalPhoto, DYInsPro_CommentMenuClean, DYInsPro_DisableGlobalHDR | Refs: AVPlayer, AVPlayerItem, AWEAccountForceUpgradeManager, AWEBaseListSectionViewModel
__attribute__((constructor)) static void DYins_Constructor_058_0x1f60a4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1f66cc;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_DisableGlobalHDR");
    if (!r3) goto label_0x1f629c;
    r4 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AVPlayer"), arg1, @"DYInsPro_DisableGlobalHDR", arg3);
    r5 = DYCallSDK(class_getSuperclass, r4, arg1, @"DYInsPro_DisableGlobalHDR", arg3);
    g_data_0x88de10 = r5;
    DYins_GatedHookMethod("DIProSystemAndMedia", r4, @selector(availableHDRModes), &hook_or_fn_0x1f66e0, 0x88de18);
    DYins_GatedHookMethod("DIProSystemAndMedia", r4, @selector(eligibleForHDRPlayback), &hook_or_fn_0x1f6714, 0x88de20);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AVPlayerItem"), r4, @selector(eligibleForHDRPlayback), &hook_or_fn_0x1f6714);
    g_data_0x88de28 = r6;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AVPlayerItem"), @selector(setAppliesPerFrameHDRDisplayMetadata:), &hook_or_fn_0x1f6748, 0x88de30);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AVPlayerItem"), @selector(appliesPerFrameHDRDisplayMetadata), &hook_or_fn_0x1f6778, 0x88de38);
    if (!DYCallSDK(objc_getClass, "AWEVideoModel")) goto label_0x1f629c;
    if (!DYCallSDK(objc_getClass, "AWEPlayVideoViewController")) goto label_0x1f629c;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVideoModel"), DYCallSDK(objc_getClass, "AVPlayerItem"), @selector(appliesPerFrameHDRDisplayMetadata), &hook_or_fn_0x1f6778);
    g_data_0x88de40 = r7;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVideoModel"), @selector(enableHDR), &hook_or_fn_0x1f67ac, 0x88de48);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVideoModel"), @selector(setEnableHDR:), &hook_or_fn_0x1f67e0, 0x88de50);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVideoModel"), @selector(isHDRVideo), &hook_or_fn_0x1f6810, 0x88de58);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVideoModel"), @selector(setIsHDRVideo:), &hook_or_fn_0x1f6844, 0x88de60);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEVideoModel"), @selector(setIsHDRVideo:), &hook_or_fn_0x1f6844);
    g_data_0x88de68 = r8;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(enableHDR), &hook_or_fn_0x1f6874, 0x88de70);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setEnableHDR:), &hook_or_fn_0x1f68a8, 0x88de78);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(awe_isHDRVideo), &hook_or_fn_0x1f68d8, 0x88de80);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(awe_isCurrentVideoHDR), &hook_or_fn_0x1f690c, 0x88de88);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setEnablePlayHDR:), &hook_or_fn_0x1f6940, 0x88de90);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setupHDREnable:), &hook_or_fn_0x1f6970, 0x88de98);

label_0x1f629c: ;
    r9 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_DisableHotUpdate");
    if (!r9) goto label_0x1f6494;
    if (DYCallSDK(objc_getClass, "AWENewVersionAlertManager")) goto label_0x1f62bc;
    if (!DYCallSDK(objc_getClass, "AWEVersionUpdateAlert")) goto label_0x1f6494;

label_0x1f62bc: ;
    r10 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEMRLaunchForceUpdateManager"));
    r11 = DYCallSDK(class_getSuperclass, r10);
    g_data_0x88dea0 = r11;
    DYins_GatedHookMethod("DIProSystemAndMedia", r10, @selector(judgeResultWithNeedBlock:reason:), &hook_or_fn_0x1f69a0, 0x88dea8);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), r10, @selector(judgeResultWithNeedBlock:reason:), &hook_or_fn_0x1f69a0);
    g_data_0x88deb0 = r12;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(checkAppNewVersion), &hook_or_fn_0x1f69f4, 0x88deb8);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(checkAppNewVersionInhouse), &hook_or_fn_0x1f6a24, 0x88dec0);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(checkAppNewVersionTestFlight), &hook_or_fn_0x1f6a54, 0x88dec8);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(showAlertViewWithInfo:confirmAction:cancelAction:), &hook_or_fn_0x1f6a84, 0x88ded0);
    r13 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEVersionUpdateAlert"), DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(showAlertViewWithInfo:confirmAction:cancelAction:), &hook_or_fn_0x1f6a84);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVersionUpdateAlert"), DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(showAlertViewWithInfo:confirmAction:cancelAction:), &hook_or_fn_0x1f6a84);
    g_data_0x88ded8 = r14;
    r15 = DYCallSDK(class_getSuperclass, r13, DYCallSDK(objc_getClass, "AWENewVersionAlertManager"), @selector(showAlertViewWithInfo:confirmAction:cancelAction:), &hook_or_fn_0x1f6a84);
    g_data_0x88dee0 = r15;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVersionUpdateAlert"), @selector(canShow), &hook_or_fn_0x1f6ad8, 0x88dee8);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVersionUpdateAlert"), @selector(showDialog), &hook_or_fn_0x1f6b0c, 0x88def0);
    DYins_GatedHookMethod("DIProSystemAndMedia", r13, @selector(delayTriggerVersionUpdateIfNeeded), &hook_or_fn_0x1f6b3c, 0x88def8);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVersionUpdatePopup"), r13, @selector(delayTriggerVersionUpdateIfNeeded), &hook_or_fn_0x1f6b3c);
    g_data_0x88df00 = r16;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVersionUpdatePopup"), @selector(showDialog), &hook_or_fn_0x1f6b70, 0x88df08);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEVersionUpdatePopup"), @selector(showInfoPanel), &hook_or_fn_0x1f6ba0, 0x88df10);
    r17 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEAccountForceUpgradeManager"), DYCallSDK(objc_getClass, "AWEVersionUpdatePopup"), @selector(showInfoPanel), &hook_or_fn_0x1f6ba0);
    r18 = DYCallSDK(class_getSuperclass, r17, DYCallSDK(objc_getClass, "AWEVersionUpdatePopup"), @selector(showInfoPanel), &hook_or_fn_0x1f6ba0);
    g_data_0x88df18 = r18;
    DYins_GatedHookMethod("DIProSystemAndMedia", r17, @selector(shouldShowUpgradeAPPPanel), &hook_or_fn_0x1f6bd0, 0x88df20);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWETeenVersionUpdateManager"), r17, @selector(shouldShowUpgradeAPPPanel), &hook_or_fn_0x1f6bd0);
    g_data_0x88df28 = r19;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWETeenVersionUpdateManager"), @selector(canShow), &hook_or_fn_0x1f6c04, 0x88df30);
    r20 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWECheckVersionTask"), DYCallSDK(objc_getClass, "AWETeenVersionUpdateManager"), @selector(canShow), &hook_or_fn_0x1f6c04);
    r21 = DYCallSDK(class_getSuperclass, r20, DYCallSDK(objc_getClass, "AWETeenVersionUpdateManager"), @selector(canShow), &hook_or_fn_0x1f6c04);
    g_data_0x88df38 = r21;
    DYins_GatedHookMethod("DIProSystemAndMedia", r20, @selector(execute), &hook_or_fn_0x1f6c38, 0x88df40);

label_0x1f6494: ;
    r22 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_AutoOriginalPhoto");
    if (!r22) goto label_0x1f64fc;
    if (!DYCallSDK(objc_getClass, "AWEIMPhotoPickerFunctionModel")) goto label_0x1f64fc;
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMPhotoPickerFunctionModel"), @"DYInsPro_AutoOriginalPhoto");
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEIMPhotoPickerFunctionModel"), @selector(setUseShadowIcon:), &hook_or_fn_0x1f6c68, 0x88df50);
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEIMPhotoPickerFunctionModel"), @selector(isSelected), &hook_or_fn_0x1f6cc0, 0x88df48);

label_0x1f64fc: ;
    r24 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r25 = DYMsg(r24, @selector(dictionaryRepresentation));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r26) goto label_0x1f6584;

label_0x1f6538: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1f6548;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"DYInsHideCommentMenu.");
    if (!r28) goto label_0x1f6570;
    r29 = DYMsg(r25, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r30 = DYMsg(r29, @selector(boolValue));
    if ((r30 & 1)) goto label_0x1f6590;
    if ((0 + 1) < r26) goto label_0x1f653c;
    r31 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r31) goto label_0x1f6538;
    goto label_0x1f6678;
    if (!DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.AWECommentLongPressPanelListViewModel")) goto label_0x1f6678;
    if (!DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionViewModel")) goto label_0x1f6678;
    if (!DYCallSDK(NSClassFromString, @"AWEBaseListViewModel")) goto label_0x1f6678;
    if (!DYCallSDK(NSClassFromString, @"AWEBaseListSectionViewModel")) goto label_0x1f6678;
    if (!DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionController")) goto label_0x1f6678;
    r32 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionController"), @selector(sizeForFooterWithCollectionViewSize:), &local_0x0, &local_0x48);
    if (!r32) goto label_0x1f6678;
    r33 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseListViewModel"), @selector(sizeForFooterWithCollectionViewSize:), &local_0x0, &local_0x48);
    g_data_0x88df60 = r33;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEBaseListViewModel"), @selector(replaceBySectionViewModels:sync:), &hook_or_fn_0x1f6d1c, 0x88df68);
    r34 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseListSectionViewModel"), DYCallSDK(objc_getClass, "AWEBaseListViewModel"), @selector(replaceBySectionViewModels:sync:), &hook_or_fn_0x1f6d1c);
    g_data_0x88df70 = r34;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(objc_getClass, "AWEBaseListSectionViewModel"), @selector(replaceByModels:animated:sync:), &hook_or_fn_0x1f6f10, 0x88df78);
    r35 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionController"), DYCallSDK(objc_getClass, "AWEBaseListSectionViewModel"), @selector(replaceByModels:animated:sync:), &hook_or_fn_0x1f6f10);
    g_data_0x88df80 = r35;
    DYins_GatedHookMethod("DIProSystemAndMedia", DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionController"), @selector(sizeForFooterWithCollectionViewSize:), &hook_or_fn_0x1f71c8, 0x88df88);

label_0x1f6678: ;
    r36 = DKSettingsRegisterItemBlock(@"DYInsPro_DisableHotUpdate", __global_block_0x1f78d8);
    r37 = DKSettingsRegisterItemBlock(@"DYInsPro_DisableGlobalHDR", __global_block_0x1f787c);
    r38 = DKSettingsRegisterItemBlock(@"DYInsPro_AutoOriginalPhoto", __global_block_0x1f7830);
    r39 = DKSettingsRegisterItemBlock(@"DYInsPro_CommentMenuClean", __global_block_0x1f7208);
    if (stack_chk_guard != v8) goto label_0x1f66dc;
    return;

label_0x1f66dc: ;

label_0x1f653c: ;
label_0x1f6548: ;
label_0x1f6570: ;
label_0x1f6584: ;
label_0x1f6590: ;
label_0x1f66cc: ;
    return;
}

// [0x1f7afc..0x1f7b58] // Keys: DYInsPro_PreventWatchOnce
__attribute__((constructor)) static void DYins_Constructor_059_0x1f7afc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f7b18;
    return;

label_0x1f7b18: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsPro_PreventWatchOnce", __global_block_0x1f7f80);
    r3 = hook_or_fn_0x1f7b58(r2, __global_block_0x1f7f80);
    r4 = DYCallSDK(dispatch_time, 0, 0x3b9aca00);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, __global_block_0x1f7b80);
    return;
}

// [0x1f94e0..0x1f9598] // Keys: DYInsToastCenterDefaultFixV1, DYInsToastCenterEnabled, DYInsToastCenterManage | Refs: NSUserDefaults
__attribute__((constructor)) static void DYins_Constructor_060_0x1f94e0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f9500;
    return;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsToastCenterDefaultFixV1");
    if ((r3 & 1)) goto label_0x1f9568;
    r4 = DYMsg(r2, @selector(setBool:forKey:), 1, @"DYInsToastCenterDefaultFixV1");
    r5 = DYMsg(r2, @selector(objectForKey:), @"DYInsToastCenterEnabled");
    if (!r5) goto label_0x1f9564;
    r6 = DYMsg(r2, @selector(boolForKey:), @"DYInsToastCenterEnabled");
    if ((r6 & 1)) goto label_0x1f9564;
    r7 = DYMsg(r2, @selector(setBool:forKey:), 1, @"DYInsToastCenterEnabled");
    r8 = DYMsg(r2, @selector(synchronize));
    r9 = DKSettingsRegisterItemBlock(@"DYInsToastCenterEnabled", __global_block_0x1f974c, 1, @"DYInsToastCenterEnabled");
    DKSettingsRegisterItemBlock(@"DYInsToastCenterManage", __global_block_0x1f9598, 1, @"DYInsToastCenterEnabled");
    return;

label_0x1f9500: ;
label_0x1f9564: ;
label_0x1f9568: ;
    return;
}

// [0x20afdc..0x20b2a0] // Keys: DYInsChatTimeEnabled, DYInsChatTimeSettings, DYInsFansProfileLevel, DYInsFansQueryEnabled
__attribute__((constructor)) static void DYins_Constructor_061_0x20afdc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x20aff4;
    return;

label_0x20aff4: ;
    r2 = hook_or_fn_0x190488();
    r3 = DKSettingsRegisterItemBlock(@"DYInsRecordExtendedDuration", __global_block_0x20d830);
    r4 = DKSettingsRegisterItemBlock(@"DYInsListBatchClearEnabled", __global_block_0x20d814);
    r5 = DKSettingsRegisterItemBlock(@"DYInsListBatchClearManage", __global_block_0x20d7b8);
    r6 = DKSettingsRegisterItemBlock(@"DYInsLocalProfileStatsEnabled", __global_block_0x20d79c);
    r7 = DKSettingsRegisterItemBlock(@"DYInsLocalProfileStatsManage", __global_block_0x20d740);
    r8 = DKSettingsRegisterItemBlock(@"DYInsLiveMysteryRevealEnabled", __global_block_0x20d6b0);
    r9 = DKSettingsRegisterItemBlock(@"DYInsLiveMysteryRevealSettings", __global_block_0x20d654);
    r10 = DKSettingsRegisterItemBlock(@"DYInsLiveAnalysisEnabled", __global_block_0x20d638);
    r11 = DKSettingsRegisterItemBlock(@"DYInsLiveAnalysisSettings", __global_block_0x20d614);
    r12 = DKSettingsRegisterItemBlock(@"DYInsLivePKBarEnabled", __global_block_0x20d5f8);
    r13 = DKSettingsRegisterItemBlock(@"DYInsLiveSeatAudienceEnabled", __global_block_0x20d5dc);
    r14 = DKSettingsRegisterItemBlock(@"DYInsLiveTimedDanmakuEnabled", __global_block_0x20d5c0);
    r15 = DKSettingsRegisterItemBlock(@"DYInsLiveTimedDanmakuManage", __global_block_0x20d59c);
    r16 = DKSettingsRegisterItemBlock(@"DYInsLiveIdentityEnabled", __global_block_0x20d580);
    r17 = DKSettingsRegisterItemBlock(@"DYInsLiveIdentityManage", __global_block_0x20d55c);
    r18 = DKSettingsRegisterItemBlock(@"DYInsLiveLampEnabled", __global_block_0x20d540);
    r19 = DKSettingsRegisterItemBlock(@"DYInsLiveLampManage", __global_block_0x20d51c);
    r20 = DKSettingsRegisterItemBlock(@"DYInsLiveRedEnvelopeEnabled", __global_block_0x20d500);
    r21 = DKSettingsRegisterItemBlock(@"DYInsLiveRedEnvelopeAutoDismiss", __global_block_0x20d4e4);
    r22 = DKSettingsRegisterItemBlock(@"DYInsLiveRedEnvelopeManage", __global_block_0x20d4c0);
    r23 = DKSettingsRegisterItemBlock(@"DYInsProLiveLuckyAutoDismiss", __global_block_0x20d4a4);
    r24 = DKSettingsRegisterItemBlock(@"DYInsLiveSuperLuckyEnabled", __global_block_0x20d488);
    r25 = DKSettingsRegisterItemBlock(@"DYInsLiveSuperLuckyAutoDismiss", __global_block_0x20d46c);
    r26 = DKSettingsRegisterItemBlock(@"DYInsLiveSuperLuckyManage", __global_block_0x20d448);
    r27 = DKSettingsRegisterItemBlock(@"DYInsLiveFansCheckinEnabled", __global_block_0x20d42c);
    r28 = DKSettingsRegisterItemBlock(@"DYInsLiveFansCheckinManage", __global_block_0x20d408);
    r29 = DKSettingsRegisterItemBlock(@"DYInsLiveAutoPointsEnabled", __global_block_0x20d37c);
    r30 = DKSettingsRegisterItemBlock(@"DYInsLiveAutoPointsManage", __global_block_0x20d358);
    r31 = DKSettingsRegisterItemBlock(@"DYInsFansQueryEnabled", __global_block_0x20d2d4);
    r32 = DKSettingsRegisterItemBlock(@"DYInsFansProfileLevel", __global_block_0x20d250);
    r33 = DKSettingsRegisterItemBlock(@"DYInsFansQuerySettings", __global_block_0x20d22c);
    r34 = DKSettingsRegisterItemBlock(@"DYInsChatTimeEnabled", __global_block_0x20d1a4);
    r35 = DKSettingsRegisterItemBlock(@"DYInsChatTimeSettings", __global_block_0x20d0d8);
    DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x20b2a0);
    return;
}

// [0x20e0ec..0x20e520] // Keys: DYInsCommentGlass, DYInsCommentGlassAlpha, DYInsCommentGlassTheme | Refs: AWECommentABTestSettings, AWECommentContainerViewController, AWECommentInputViewSwiftImpl.CommentInputContainerView, AWECommentMiniEmoticonPanelView
__attribute__((constructor)) static void DYins_Constructor_062_0x20e0ec(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x20e518;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e060 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e068 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e070 = r4;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e078 = r5;
    r6 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e0a0 = r6;
    r7 = DKSettingsRegisterItemBlock(@"DYInsCommentGlass", __global_block_0x2113dc, arg2, arg3);
    r8 = DKSettingsRegisterItemBlock(@"DYInsCommentGlassTheme", __global_block_0x2112f8, arg2, arg3);
    r9 = DKSettingsRegisterItemBlock(@"DYInsCommentGlassAlpha", __global_block_0x2111b0, arg2, arg3);
    r10 = hook_or_fn_0x02b0e4(r9, __global_block_0x2111b0, arg2, arg3);
    if (!r10) goto label_0x20e518;
    r11 = hook_or_fn_0x20de44(r10, __global_block_0x2111b0, arg2, arg3);
    if (!r11) goto label_0x20e518;
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"), __global_block_0x2111b0, arg2, arg3);
    g_data_0x88e0c0 = r12;
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x20e520, 0x88e0c8);
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x20e55c, 0x88e0d0);
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x20e598, 0x88e0d8);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIView"), DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x20e598);
    g_data_0x88e0e0 = r13;
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x20e5d4, 0x88e0e8);
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView")) goto label_0x20e2c8;
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"), DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x20e5d4);
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"), @selector(layoutSubviews), &hook_or_fn_0x20e684, 0x88e0f8);
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"), @selector(setFrame:), &hook_or_fn_0x20e6e4, 0x88e100);
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"), @selector(setCenter:), &hook_or_fn_0x20e744, 0x88e0f0);

label_0x20e2c8: ;
    r15 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r16 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r17 = DYMsg(r15, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIKeyboardWillShowNotification), 0, r16, __global_block_0x210fec);
    r18 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r19 = DYMsg(r15, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIKeyboardWillChangeFrameNotification), 0, r18, __global_block_0x210fec);
    r20 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r21 = DYMsg(r15, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIKeyboardWillHideNotification), 0, r20, __global_block_0x210f44);
    r22 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r23 = DYMsg(r15, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIKeyboardDidShowNotification), 0, r22, __global_block_0x210ed8);
    r24 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r25 = DYMsg(r15, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIKeyboardDidHideNotification), 0, r24, __global_block_0x210ed8);
    if (!DYCallSDK(NSClassFromString, @"AWECommentMiniEmoticonPanelView")) goto label_0x20e428;
    r26 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), DYVal(UIKeyboardDidHideNotification), 0);
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(layoutSubviews), &hook_or_fn_0x20e7a4, 0x88e120);

label_0x20e428: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPublishGuidanceView")) goto label_0x20e458;
    r27 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentPublishGuidanceView"));
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWECommentPublishGuidanceView"), @selector(setBackgroundColor:), &hook_or_fn_0x20e7e0, 0x88e130);

label_0x20e458: ;
    if (!DYCallSDK(NSClassFromString, @"AWEListKitMagicCollectionView")) goto label_0x20e490;
    r28 = hook_or_fn_0x20e81c(DYCallSDK(NSClassFromString, @"AWEListKitMagicCollectionView"));
    if (!r28) goto label_0x20e490;
    r29 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"));
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), @selector(layoutSubviews), &hook_or_fn_0x20e868, 0x88e140);

label_0x20e490: ;
    r30 = DYMsg(DYCallSDK(NSClassFromString, @"AWECommentSearchViewController"), @selector(instancesRespondToSelector:), @selector(obtainPanelColor));
    if (!r30) goto label_0x20e4cc;
    r31 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentSearchViewController"), @selector(obtainPanelColor));
    DYins_GatedHookMethod("DKCommentGlass", DYCallSDK(objc_getClass, "AWECommentSearchViewController"), @selector(obtainPanelColor), &hook_or_fn_0x20ea18, 0x88e150);

label_0x20e4cc: ;
    r32 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWECommentABTestSettings"), @selector(enableCommentRenderingOptimize:));
    if (!(r32 & 1)) goto label_0x20e50c;
    r33 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWECommentABTestSettings"), @selector(enableCommentRenderingOptimize:));
    r34 = DYCallSDK(class_getSuperclass, r33, @selector(enableCommentRenderingOptimize:));
    DYins_GatedHookMethod("DKCommentGlass", r33, @selector(enableCommentRenderingOptimize:), &hook_or_fn_0x20ea88, 0x88e160);

label_0x20e50c: ;
    return;

label_0x20e518: ;
    return;
}

// [0x22c518..0x22c654] // Keys: DYInsCommentRemoveAllTabs, DYInsCommentRemoveAllTopTags
__attribute__((constructor)) static void DYins_Constructor_063_0x22c518(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x40, local_0x8, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x22c640;
    r2 = DKSettingsRegisterItemBlock(@"DYInsCommentRemoveAllTopTags", __global_block_0x22f4c0, arg2, arg3);
    r3 = DKSettingsRegisterItemBlock(@"DYInsCommentRemoveAllTabs", __global_block_0x22f450, arg2, arg3);
    r4 = hook_or_fn_0x22c654(r3, __global_block_0x22f450, arg2, arg3);
    if (!r4) goto label_0x22c570;
    r5 = hook_or_fn_0x22c70c(r4, __global_block_0x22f450, arg2, arg3);
    r6 = hook_or_fn_0x22c734(r5, __global_block_0x22f450, arg2, arg3);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r7) goto label_0x22c63c;

label_0x22c5ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x22c5bc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r11 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 2);
    r12 = DKSettingsRegisterItemBlock(r9, &local_0x8, 2);
    if ((0 + 1) < r7) goto label_0x22c5b0;
    r13 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r13) goto label_0x22c5ac;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x22c650;
    return;

label_0x22c650: ;

label_0x22c570: ;
label_0x22c5b0: ;
label_0x22c5bc: ;
label_0x22c63c: ;
label_0x22c640: ;
    return;
}

// [0x2410ec..0x241160] // Keys: DYInsCommentMediaCleanBottomBar | Refs: NSHashTable
__attribute__((constructor)) static void DYins_Constructor_064_0x2410ec(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x241108;
    return;

label_0x241108: ;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e480 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e488 = r3;
    r4 = hook_or_fn_0x241160(g_data_0x88e488);
    if (!r4) goto label_0x241148;
    r5 = hook_or_fn_0x24116c(r4);

label_0x241148: ;
    DKSettingsRegisterItemBlock(@"DYInsCommentMediaCleanBottomBar", __global_block_0x241194);
    return;
}

// [0x296a94..0x296ad8] // Keys: DYInsRemoveCommentSurvey
__attribute__((constructor)) static void DYins_Constructor_065_0x296a94(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x296ad0;
    r2 = DKSettingsRegisterItemBlock(@"DYInsRemoveCommentSurvey", __global_block_0x296b9c, arg2, arg3);
    r3 = DKPrefBool(@"DYInsRemoveCommentSurvey", __global_block_0x296b9c, arg2, arg3);
    if (!r3) goto label_0x296ad0;
    hook_or_fn_0x296ad8(r3, __global_block_0x296b9c, arg2, arg3);
    return;

label_0x296ad0: ;
    return;
}

// [0x2d0078..0x2d02a8] // Refs: AWEDanmakuContentLabel, AWEDanmakuDiggNumView, AWEDanmakuItemActivityView, AWEDanmakuItemAdView
__attribute__((constructor)) static void DYins_Constructor_066_0x2d0078(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d0098;
    return;

label_0x2d0098: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuItemCommonView"));
    g_data_0x88e6f0 = r2;
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemCommonView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d02a8, 0x88e6f8);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemCommonView"), @selector(updateDanmaKuUnitView), &hook_or_fn_0x2d032c, 0x88e700);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemCommonView"), @selector(prepareForReuse), &hook_or_fn_0x2d03b0, 0x88e708);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemCommonView"), @selector(didMoveToWindow), &hook_or_fn_0x2d04b0, 0x88e710);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuItemAuthorView"), DYCallSDK(objc_getClass, "AWEDanmakuItemCommonView"), @selector(didMoveToWindow), &hook_or_fn_0x2d04b0);
    g_data_0x88e718 = r3;
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemAuthorView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d052c, 0x88e720);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuItemActivityView"), DYCallSDK(objc_getClass, "AWEDanmakuItemAuthorView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d052c);
    g_data_0x88e728 = r4;
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemActivityView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d05b0, 0x88e730);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuItemAdView"), DYCallSDK(objc_getClass, "AWEDanmakuItemActivityView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d05b0);
    g_data_0x88e738 = r5;
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuItemAdView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d0634, 0x88e740);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuDiggNumView"), DYCallSDK(objc_getClass, "AWEDanmakuItemAdView"), @selector(updateWithDescriptor:), &hook_or_fn_0x2d0634);
    g_data_0x88e748 = r6;
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuDiggNumView"), @selector(updateDiggImageAndDiggLabel), &hook_or_fn_0x2d06b8, 0x88e750);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuDiggNumView"), @selector(configDanmakuDiggImageWithModel:), &hook_or_fn_0x2d0754, 0x88e758);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuDiggNumView"), @selector(updateLayOutIfNeed), &hook_or_fn_0x2d0800, 0x88e760);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuDiggNumView"), @selector(layoutSubviews), &hook_or_fn_0x2d089c, 0x88e768);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), DYCallSDK(objc_getClass, "AWEDanmakuDiggNumView"), @selector(layoutSubviews), &hook_or_fn_0x2d089c);
    g_data_0x88e770 = r7;
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), @selector(setTextColor:), &hook_or_fn_0x2d0900, 0x88e778);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), @selector(setAttributedText:), &hook_or_fn_0x2d098c, 0x88e780);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), @selector(setText:), &hook_or_fn_0x2d0a18, 0x88e788);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), @selector(setStrokeWidth:), &hook_or_fn_0x2d0aa4, 0x88e790);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), @selector(setStrokeColor:), &hook_or_fn_0x2d0b44, 0x88e798);
    DYins_GatedHookMethod("DKDanmakuColorHook", DYCallSDK(objc_getClass, "AWEDanmakuContentLabel"), @selector(drawTextInRect:), &hook_or_fn_0x2d0bd0);
    return;
}

// [0x2e1b50..0x2e1bd0] // Keys: DYInsDanmakuColorMode, DYInsDanmakuFixedColor, DYInsDanmakuGradientColors, DYInsDanmakuHexColor
__attribute__((constructor)) static void DYins_Constructor_067_0x2e1b50(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2e1b68;
    return;

label_0x2e1b68: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsEnableDanmakuColor", __global_block_0x2e1f1c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsDanmakuColorMode", __global_block_0x2e1ea4);
    r4 = DKSettingsRegisterItemBlock(@"DYInsDanmakuFixedColor", __global_block_0x2e1e4c);
    r5 = DKSettingsRegisterItemBlock(@"DYInsDanmakuHexColor", __global_block_0x2e1dd8);
    DKSettingsRegisterItemBlock(@"DYInsDanmakuGradientColors", __global_block_0x2e1bd0);
    return;
}

// [0x2f7a48..0x2f7c0c] // Keys: DYInsFilterAdChapter | Refs: AWECodeGenChapterDataModel, AWEContentVideoOfAWEFeedABTestServiceObjc, AWEFeedABTestServiceObjc, AWEPlayInteractionViewController
__attribute__((constructor)) static void DYins_Constructor_068_0x2f7a48(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2f7a68;
    return;

label_0x2f7a68: ;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e8a0 = r2;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserverForName:object:queue:usingBlock:), DYVal(NSUserDefaultsDidChangeNotification), 0, 0, __global_block_0x2f9288);
    if (!DYCallSDK(objc_getClass, "AWEFeedABTestServiceObjc")) goto label_0x2f7af8;
    r5 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEFeedABTestServiceObjc"), DYVal(NSUserDefaultsDidChangeNotification), 0);
    r6 = DYCallSDK(class_getSuperclass, r5, DYVal(NSUserDefaultsDidChangeNotification), 0);
    DYins_GatedHookMethod("DIAdChapterSkip", r5, @selector(enableAdChapterAutoSkip), &hook_or_fn_0x2f7c0c, 0x88e8a8);
    if (!DYCallSDK(objc_getClass, "AWEContentVideoOfAWEFeedABTestServiceObjc")) goto label_0x2f7b24;
    r7 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEContentVideoOfAWEFeedABTestServiceObjc"), r5, @selector(enableAdChapterAutoSkip), &hook_or_fn_0x2f7c0c);
    r8 = DYCallSDK(class_getSuperclass, r7, r5, @selector(enableAdChapterAutoSkip), &hook_or_fn_0x2f7c0c);
    DYins_GatedHookMethod("DIAdChapterSkip", r7, @selector(enableAdChapterAutoSkip), &hook_or_fn_0x2f7c44, 0x88e8b8);
    if (!DYCallSDK(objc_getClass, "AWECodeGenChapterDataModel")) goto label_0x2f7b5c;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECodeGenChapterDataModel"), r7, @selector(enableAdChapterAutoSkip), &hook_or_fn_0x2f7c44);
    DYins_GatedHookMethod("DIAdChapterSkip", DYCallSDK(objc_getClass, "AWECodeGenChapterDataModel"), @selector(adChapterAutoSkipIndexArray), &hook_or_fn_0x2f7c7c, 0x88e8c8);
    if (!DYCallSDK(objc_getClass, "AWEProgressChapterController")) goto label_0x2f7ba8;
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProgressChapterController"), DYCallSDK(objc_getClass, "AWECodeGenChapterDataModel"), @selector(adChapterAutoSkipIndexArray), &hook_or_fn_0x2f7c7c);
    DYins_GatedHookMethod("DIAdChapterSkip", DYCallSDK(objc_getClass, "AWEProgressChapterController"), @selector(configModels), &hook_or_fn_0x2f7d0c, 0x88e8e0);
    DYins_GatedHookMethod("DIAdChapterSkip", DYCallSDK(objc_getClass, "AWEProgressChapterController"), @selector(chapterPointList), &hook_or_fn_0x2f7d38, 0x88e8d8);
    if (!DYCallSDK(objc_getClass, "AWEPlayInteractionViewController")) goto label_0x2f7bf4;
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEProgressChapterController"), @selector(chapterPointList), &hook_or_fn_0x2f7d38);
    DYins_GatedHookMethod("DIAdChapterSkip", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(willDisplay), &hook_or_fn_0x2f7d70, 0x88e8f8);
    DYins_GatedHookMethod("DIAdChapterSkip", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(videoPlayPeriodObserver:duration:), &hook_or_fn_0x2f7e1c, 0x88e8f0);

label_0x2f7bf4: ;
    DKSettingsRegisterItemBlock(@"DYInsFilterAdChapter", __global_block_0x2f892c);
    return;

label_0x2f7af8: ;
label_0x2f7b24: ;
label_0x2f7b5c: ;
label_0x2f7ba8: ;
    return;
}

// [0x30f82c..0x30f950] // Keys: DYInsFilterAd, DYInsFilterAuthors, DYInsFilterKeywords, DYInsFilterLive | Refs: NSNotificationCenter
__attribute__((constructor)) static void DYins_Constructor_069_0x30f82c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x30f848;
    return;

label_0x30f848: ;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(addObserverForName:object:queue:usingBlock:), DYVal(NSUserDefaultsDidChangeNotification), 0, 0, __global_block_0x312ba8);
    r4 = DKSettingsRegisterItemBlock(@"DYInsFilterAd", __global_block_0x312b8c, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r5 = DKSettingsRegisterItemBlock(@"DYInsFilterLive", __global_block_0x312b70, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r6 = DKSettingsRegisterItemBlock(@"DYInsFilterShopping", __global_block_0x312b54, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r7 = DKSettingsRegisterItemBlock(@"DYInsFilterPhoto", __global_block_0x312b38, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r8 = DKSettingsRegisterItemBlock(@"DYInsFilterSpecialCard", __global_block_0x312b1c, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r9 = DKSettingsRegisterItemBlock(@"DYInsFilterPaid", __global_block_0x312b00, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r10 = DKSettingsRegisterItemBlock(@"DYInsFilterLowDigg", __global_block_0x312ae4, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r11 = DKSettingsRegisterItemBlock(@"DYInsFilterLongVideo", __global_block_0x312ac8, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r12 = DKSettingsRegisterItemBlock(@"DYInsFilterKeywords", __global_block_0x312aac, DYVal(NSUserDefaultsDidChangeNotification), 0);
    DKSettingsRegisterItemBlock(@"DYInsFilterAuthors", __global_block_0x312a90, DYVal(NSUserDefaultsDidChangeNotification), 0);
    return;
}

// [0x30f950..0x30fbec] // Refs: AWEDCFeedDefaultDataController, AWEFeedMultiQueueDataController, AWEFeedTableViewController, AWEHotListDataController
__attribute__((constructor)) static void DYins_Constructor_070_0x30f950(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x30f974;
    return;

label_0x30f974: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEHotListDataController"));
    g_data_0x88ea90 = r2;
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEHotListDataController"), @selector(transferAwemeListIfNeededWithArray:isInitFetch:), &hook_or_fn_0x30fbec, 0x88ea98);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEHotListDataController"), @selector(p_handleFeedCacheList:completion:), &hook_or_fn_0x30fc8c, 0x88eaa0);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEHotListDataController"), @selector(loadMoreWithFilteredCompletion:), &hook_or_fn_0x30fd34, 0x88eaa8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedMultiQueueDataController"), DYCallSDK(objc_getClass, "AWEHotListDataController"), @selector(loadMoreWithFilteredCompletion:), &hook_or_fn_0x30fd34);
    g_data_0x88eab0 = r3;
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedMultiQueueDataController"), @selector(transferAwemeListIfNeededWithArray:isInitFetch:), &hook_or_fn_0x30fde0, 0x88eab8);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDCFeedDefaultDataController"), DYCallSDK(objc_getClass, "AWEFeedMultiQueueDataController"), @selector(transferAwemeListIfNeededWithArray:isInitFetch:), &hook_or_fn_0x30fde0);
    g_data_0x88eac0 = r4;
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEDCFeedDefaultDataController"), @selector(transferAwemeListIfNeededWithArray:isInitFetch:), &hook_or_fn_0x30fe80, 0x88eac8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListDataController"), DYCallSDK(objc_getClass, "AWEDCFeedDefaultDataController"), @selector(transferAwemeListIfNeededWithArray:isInitFetch:), &hook_or_fn_0x30fe80);
    g_data_0x88ead0 = r5;
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEListDataController"), @selector(loadMoreWithFilteredCompletion:), &hook_or_fn_0x30ff20, 0x88ead8);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEListDataController"), @selector(setDataSource:), &hook_or_fn_0x30ffd8, 0x88eae0);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEListDataController"), @selector(setFilteredDataSource:), &hook_or_fn_0x310090, 0x88eae8);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEListDataController"), @selector(calculateFilteredDataSource), &hook_or_fn_0x310148, 0x88eaf0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTableViewController"), DYCallSDK(objc_getClass, "AWEListDataController"), @selector(calculateFilteredDataSource), &hook_or_fn_0x310148);
    g_data_0x88eaf8 = r6;
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(initialFetchCompletion:error:), &hook_or_fn_0x310208, 0x88eb00);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(loadMoreCompletion:error:isFooterRefreshing:), &hook_or_fn_0x3102d8, 0x88eb08);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(refreshCompletion:error:needAnimation:), &hook_or_fn_0x3103ac, 0x88eb10);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(_replaceDataSourceWithArray:retainCount:replaceType:), &hook_or_fn_0x310480, 0x88eb18);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(replaceAweme:withModel:), &hook_or_fn_0x31052c, 0x88eb20);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(replaceAweme:withModel:byBiz:), &hook_or_fn_0x310594, 0x88eb28);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(dataSourceReplaceAweme:withModel:byBiz:), &hook_or_fn_0x310608, 0x88eb30);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(onDataSourceReload), &hook_or_fn_0x31067c, 0x88eb38);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(filterGlobalDuplicatedDatasource), &hook_or_fn_0x3106e8, 0x88eb40);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:), &hook_or_fn_0x310750, 0x88eb48);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:), &hook_or_fn_0x310750);
    g_data_0x88eb50 = r7;
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(play), &hook_or_fn_0x3109b8, 0x88eb58);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(deceleratingEndToDisplay), &hook_or_fn_0x310a48, 0x88eb60);
    DYins_GatedHookMethod("DIFeedContentFilter", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(viewDidAppear:), &hook_or_fn_0x310aec);
    return;
}

// [0x341498..0x3414c8] // Keys: DYInsDoubleColumnRemoveCopilot
__attribute__((constructor)) static void DYins_Constructor_071_0x341498(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3414b0;
    return;

label_0x3414b0: ;
    DKSettingsRegisterItemBlock(@"DYInsDoubleColumnRemoveCopilot", __global_block_0x3415e4);
    return;
}

// [0x3414c8..0x341548] // Refs: AWEDCFeedCopilotController
__attribute__((constructor)) static void DYins_Constructor_072_0x3414c8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3414e8;
    return;

label_0x3414e8: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDCFeedCopilotController"));
    g_data_0x88ed48 = r2;
    DYins_GatedHookMethod("DKDoubleColumnCopilot", DYCallSDK(objc_getClass, "AWEDCFeedCopilotController"), @selector(setupUI), &hook_or_fn_0x341548, 0x88ed50);
    DYins_GatedHookMethod("DKDoubleColumnCopilot", DYCallSDK(objc_getClass, "AWEDCFeedCopilotController"), @selector(copilotViewInvisible), &hook_or_fn_0x3415a4);
    return;
}

// [0x35be38..0x35bf3c] // Refs: AWEDCFeedListViewController, AWEDCFeedSectionWaterfallLayout, AWEFeedNewDoubleColumnViewController, AWEMVChannelDCDelegator
__attribute__((constructor)) static void DYins_Constructor_073_0x35be38(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x35be58;
    return;

label_0x35be58: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedNewDoubleColumnViewController"));
    g_data_0x88ee10 = r2;
    DYins_GatedHookMethod("DKDoubleColumnImmersion", DYCallSDK(objc_getClass, "AWEFeedNewDoubleColumnViewController"), @selector(dcFeed:frameForCollectionView:), &hook_or_fn_0x35bf3c, 0x88ee18);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEMVChannelDCDelegator"), DYCallSDK(objc_getClass, "AWEFeedNewDoubleColumnViewController"), @selector(dcFeed:frameForCollectionView:), &hook_or_fn_0x35bf3c);
    g_data_0x88ee20 = r3;
    DYins_GatedHookMethod("DKDoubleColumnImmersion", DYCallSDK(objc_getClass, "AWEMVChannelDCDelegator"), @selector(dcFeed:frameForCollectionView:), &hook_or_fn_0x35bf9c, 0x88ee28);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDCFeedSectionWaterfallLayout"), DYCallSDK(objc_getClass, "AWEMVChannelDCDelegator"), @selector(dcFeed:frameForCollectionView:), &hook_or_fn_0x35bf9c);
    g_data_0x88ee30 = r4;
    DYins_GatedHookMethod("DKDoubleColumnImmersion", DYCallSDK(objc_getClass, "AWEDCFeedSectionWaterfallLayout"), @selector(totalSectionsInset), &hook_or_fn_0x35c048, 0x88ee38);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEMVSectionWaterfallLayout"), DYCallSDK(objc_getClass, "AWEDCFeedSectionWaterfallLayout"), @selector(totalSectionsInset), &hook_or_fn_0x35c048);
    g_data_0x88ee40 = r5;
    DYins_GatedHookMethod("DKDoubleColumnImmersion", DYCallSDK(objc_getClass, "AWEMVSectionWaterfallLayout"), @selector(totalSectionsInset), &hook_or_fn_0x35c09c, 0x88ee48);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDCFeedListViewController"), DYCallSDK(objc_getClass, "AWEMVSectionWaterfallLayout"), @selector(totalSectionsInset), &hook_or_fn_0x35c09c);
    g_data_0x88ee50 = r6;
    DYins_GatedHookMethod("DKDoubleColumnImmersion", DYCallSDK(objc_getClass, "AWEDCFeedListViewController"), @selector(awelistkit_insetAtSectionIndex:), &hook_or_fn_0x35c0f0);
    return;
}

// [0x36fb00..0x36fc24] // Keys: DYInsBackupRestore, DYInsCheckUpdate, DYInsDisclaimerEntry, DYInsDonateEntry | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_074_0x36fb00(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x36fb20;
    return;

label_0x36fb20: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsBackupRestore", __global_block_0x3710c4);
    r3 = DKSettingsRegisterItemBlock(@"DYInsDonateEntry", __global_block_0x371030);
    r4 = DKSettingsRegisterItemBlock(@"DYInsMutePluginUpdate", __global_block_0x370fb8);
    r5 = DKSettingsRegisterItemBlock(@"DYInsCheckUpdate", __global_block_0x370f8c);
    r6 = DKSettingsRegisterItemBlock(@"DYInsDisclaimerEntry", __global_block_0x370ec0);
    r7 = DKSettingsRegisterItemBlock(@"DYInsGroupTGChat", __global_block_0x370e4c);
    r8 = DKSettingsRegisterItemBlock(@"DYInsGroupTGGather", __global_block_0x370dd8);
    r9 = DKSettingsRegisterItemBlock(@"DYInsGroupQQ", __global_block_0x370d64);
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r12 = DYMsg(r10, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r11, __global_block_0x370d60);
    DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x36fc24, DYVal(UIApplicationDidBecomeActiveNotification), 0);
    return;
}

// [0x374820..0x3748f8] // Refs: NSString, UIDevice
__attribute__((constructor)) static void DYins_Constructor_075_0x374820(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x374844;
    return;

label_0x374844: ;
    r2 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r3 = DYMsg(r2, @selector(systemVersion));
    r4 = hook_or_fn_0x45a5f0(r3);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"v=%@ iOS=%@ glass=%d");
    r6 = hook_or_fn_0x3748f8(@"boot", r5, @"v=%@ iOS=%@ glass=%d");
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x375180, @"v=%@ iOS=%@ glass=%d");
    r8 = DYCallSDK(dispatch_time, 0, 0x77359400, @"v=%@ iOS=%@ glass=%d");
    r9 = DYCallSDK(dispatch_after, r8, dispatch_main_q, __global_block_0x374a00);
    return;
}

// [0x380758..0x3807e0] // Refs: UIWindow
__attribute__((constructor)) static void DYins_Constructor_076_0x380758(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x380778;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIWindow"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DIAuthorWrench", DYCallSDK(objc_getClass, "UIWindow"), @selector(becomeKeyWindow), &hook_or_fn_0x3807e0, 0x88ef38);
    DYins_GatedHookMethod("DIAuthorWrench", DYCallSDK(objc_getClass, "UIWindow"), @selector(makeKeyAndVisible), &hook_or_fn_0x38081c, 0x88ef40);
    DYins_GatedHookMethod("DIAuthorWrench", DYCallSDK(objc_getClass, "UIWindow"), @selector(setHidden:), &hook_or_fn_0x380858);
    return;

label_0x380778: ;
    return;
}

// [0x3826d8..0x3827bc] // Refs: AWEConcernRelation, AWEConcernRelationServiceImpl, AWEOFGUser
__attribute__((constructor)) static void DYins_Constructor_077_0x3826d8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3826f8;
    return;

label_0x3826f8: ;
    r2 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEConcernRelationServiceImpl"));
    r3 = DYCallSDK(class_getSuperclass, r2);
    g_data_0x88efa8 = r3;
    r4 = hook_or_fn_0x3827fc(r2, @selector(unfollow:completion:), &hook_or_fn_0x3827bc, 0x88efb0);
    r5 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEConcernRelation"), @selector(unfollow:completion:), &hook_or_fn_0x3827bc, 0x88efb0);
    r6 = DYCallSDK(class_getSuperclass, r5, @selector(unfollow:completion:), &hook_or_fn_0x3827bc, 0x88efb0);
    g_data_0x88efb8 = r6;
    r7 = hook_or_fn_0x3827fc(r5, @selector(unfollow:completion:), &hook_or_fn_0x38287c, 0x88efc0);
    r8 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEOFGUser"), @selector(unfollow:completion:), &hook_or_fn_0x38287c, 0x88efc0);
    r9 = DYCallSDK(class_getSuperclass, r8, @selector(unfollow:completion:), &hook_or_fn_0x38287c, 0x88efc0);
    g_data_0x88efc8 = r9;
    r10 = hook_or_fn_0x3827fc(r8, @selector(unfollow:completion:ofgClientKey:ofgAppID:ofgError:), &hook_or_fn_0x3828bc, 0x88efd0);
    hook_or_fn_0x3827fc(r8, @selector(unfollowWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:), &hook_or_fn_0x382928, 0x88efd8);
    return;
}

// [0x3829a4..0x382a60] // Keys: DYInsBottomInputGlass, DYInsChatShareReplyInputGlass, DYInsDanmakuInputGlass, DYInsThemeDidChangeNotification | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_078_0x3829a4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3829c0;
    return;

label_0x3829c0: ;
    r2 = hook_or_fn_0x382a60();
    if (!r2) goto label_0x3829cc;
    r3 = hook_or_fn_0x382a90(r2);

label_0x3829cc: ;
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r6 = DYMsg(r4, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsThemeDidChangeNotification", 0, r5, __global_block_0x385b04);
    r7 = DKSettingsRegisterItemBlock(@"DYInsBottomInputGlass", __global_block_0x384ce8, @"DYInsThemeDidChangeNotification", 0);
    r8 = DKSettingsRegisterItemBlock(@"DYInsDanmakuInputGlass", __global_block_0x382fc8, @"DYInsThemeDidChangeNotification", 0);
    DKSettingsRegisterItemBlock(@"DYInsChatShareReplyInputGlass", __global_block_0x382ab8, @"DYInsThemeDidChangeNotification", 0);
    return;
}

// [0x38cd34..0x38cd78] // Keys: DYInsBugFeedback, DYInsFeatureSuggestion
__attribute__((constructor)) static void DYins_Constructor_079_0x38cd34(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x38cd4c;
    return;

label_0x38cd4c: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsBugFeedback", __global_block_0x38d210);
    DKSettingsRegisterItemBlock(@"DYInsFeatureSuggestion", __global_block_0x38cd78);
    return;
}

// [0x38d240..0x38d294] // Refs: AWEPlayInteractionViewController
__attribute__((constructor)) static void DYins_Constructor_080_0x38d240(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x38d25c;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKHideMusicInfo", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(hideMusicInfo), &hook_or_fn_0x38d294);
    return;

label_0x38d25c: ;
    return;
}

// [0x38d3b0..0x38d4d4] // Keys: DYInsCustomChatOtherTextColor, DYInsCustomChatSelfTextColor, DYInsCustomCommentAuthorColor, DYInsCustomCommentTextColor
__attribute__((constructor)) static void DYins_Constructor_081_0x38d3b0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x38d3c8;
    return;

label_0x38d3c8: ;
    r2 = hook_or_fn_0x393a5c();
    r3 = DKSettingsRegisterItemBlock(@"DYInsStyleHomeTagColorHex", __global_block_0x394e8c);
    r4 = DKSettingsRegisterItemBlock(@"DYInsCustomCommentTextColor", __global_block_0x394e78);
    r5 = DKSettingsRegisterItemBlock(@"DYInsCustomCommentTimeColor", __global_block_0x394e64);
    r6 = DKSettingsRegisterItemBlock(@"DYInsCustomCommentAuthorColor", __global_block_0x394e50);
    r7 = DKSettingsRegisterItemBlock(@"DYInsCustomFeedAuthorColor", __global_block_0x394e3c);
    r8 = DKSettingsRegisterItemBlock(@"DYInsCustomFeedDescColor", __global_block_0x394e28);
    r9 = DKSettingsRegisterItemBlock(@"DYInsCustomChatOtherTextColor", __global_block_0x394e14);
    r10 = DKSettingsRegisterItemBlock(@"DYInsCustomChatSelfTextColor", __global_block_0x394e00);
    r11 = DKSettingsRegisterItemBlock(@"DYInsCustomFeedMetaColor", __global_block_0x3946dc);
    r12 = DKSettingsRegisterItemBlock(@"DYInsGentleTextEnable", __global_block_0x394680);
    r13 = DKSettingsRegisterItemBlock(@"DYInsGentleTextPalette", __global_block_0x394624);
    r14 = DKSettingsRegisterItemBlock(@"DYInsGentleTextCustomColors", __global_block_0x394170);
    DKSettingsRegisterItemBlock(@"DYInsCustomTextColorReset", __global_block_0x393d34);
    return;
}

// [0x38d4d4..0x38d714] // Refs: IESIMTextKitLabel, UIImageView, UILabel, YYLabel
__attribute__((constructor)) static void DYins_Constructor_082_0x38d4d4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x38d4f8;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UILabel"), arg1, arg2, arg3);
    g_data_0x88f120 = r2;
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UILabel"), @selector(setText:), &hook_or_fn_0x38d714, 0x88f128);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UILabel"), @selector(setAttributedText:), &hook_or_fn_0x38d764, 0x88f130);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UILabel"), @selector(setTextColor:), &hook_or_fn_0x38d7b4, 0x88f138);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UILabel"), @selector(didMoveToWindow), &hook_or_fn_0x38d848, 0x88f140);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UILabel"), @selector(layoutSubviews), &hook_or_fn_0x38d8c0, 0x88f148);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIImageView"), DYCallSDK(objc_getClass, "UILabel"), @selector(layoutSubviews), &hook_or_fn_0x38d8c0);
    g_data_0x88f150 = r3;
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UIImageView"), @selector(setImage:), &hook_or_fn_0x38d938, 0x88f158);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UIImageView"), @selector(setTintColor:), &hook_or_fn_0x38d9b4, 0x88f160);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UIImageView"), @selector(didMoveToWindow), &hook_or_fn_0x38da2c, 0x88f168);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "UIImageView"), @selector(layoutSubviews), &hook_or_fn_0x38daa4, 0x88f170);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "YYLabel"), DYCallSDK(objc_getClass, "UIImageView"), @selector(layoutSubviews), &hook_or_fn_0x38daa4);
    g_data_0x88f178 = r4;
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "YYLabel"), @selector(setTextLayout:), &hook_or_fn_0x38db1c, 0x88f180);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "YYLabel"), @selector(setAttributedText:), &hook_or_fn_0x38dd4c, 0x88f188);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "YYLabel"), @selector(setTextColor:), &hook_or_fn_0x38dd9c, 0x88f190);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "YYLabel"), @selector(didMoveToWindow), &hook_or_fn_0x38de38, 0x88f198);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMTextKitLabel"), DYCallSDK(objc_getClass, "YYLabel"), @selector(didMoveToWindow), &hook_or_fn_0x38de38);
    g_data_0x88f1a0 = r5;
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(setTextLayout:), &hook_or_fn_0x38de94, 0x88f1a8);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(setAttributedText:), &hook_or_fn_0x38e124, 0x88f1b0);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(setTextColor:), &hook_or_fn_0x38e2f8, 0x88f1b8);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(didMoveToWindow), &hook_or_fn_0x38e458, 0x88f1c0);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(didMoveToSuperview), &hook_or_fn_0x38e4b4, 0x88f1c8);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(layoutSubviews), &hook_or_fn_0x38e510, 0x88f1d0);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(textKitEngine:didChangeAttributedString:), &hook_or_fn_0x38e56c, 0x88f1d8);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(activateDynamicForegroundColor), &hook_or_fn_0x38e6b0, 0x88f1e0);
    DYins_GatedHookMethod("DICustomTextColors", DYCallSDK(objc_getClass, "IESIMTextKitLabel"), @selector(setEngine:), &hook_or_fn_0x38e70c);
    return;

label_0x38d4f8: ;
    return;
}

// [0x3990cc..0x399174] // Refs: AWEDPlayerViewController_Merge, AWEPlayVideoViewController
__attribute__((constructor)) static void DYins_Constructor_085_0x3990cc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3990ec;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg1, arg2, arg3);
    g_data_0x88f248 = r2;
    DYins_GatedHookMethod("DIInsBottomBlur", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(viewWillAppear:), &hook_or_fn_0x399174, 0x88f250);
    DYins_GatedHookMethod("DIInsBottomBlur", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3991a0, 0x88f258);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3991a0);
    g_data_0x88f260 = r3;
    DYins_GatedHookMethod("DIInsBottomBlur", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3991cc, 0x88f268);
    DYins_GatedHookMethod("DIInsBottomBlur", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x399250);
    return;

label_0x3990ec: ;
    return;
}

// [0x399cfc..0x399dbc] // Keys: DYInsCacheAutoCleanOnLaunch, DYInsCacheCleanNow, DYInsCacheHidePrompt | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_086_0x399cfc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x399d1c;
    return;

label_0x399d1c: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsCacheCleanNow", __global_block_0x39a85c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsCacheAutoCleanOnLaunch", __global_block_0x39a840);
    r4 = DKSettingsRegisterItemBlock(@"DYInsCacheHidePrompt", __global_block_0x39a824);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r7 = DYMsg(r5, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidFinishLaunchingNotification), 0, r6, __global_block_0x399dbc);
    return;
}

// [0x3a35c0..0x3a365c] // Keys: DYInsThemeDidChangeNotification | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_087_0x3a35c0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3a35dc;
    return;

label_0x3a35dc: ;
    r2 = hook_or_fn_0x45cbb0();
    if ((r2 & 1)) goto label_0x3a35f8;
    r3 = hook_or_fn_0x45cc34(r2);
    if (d0 > 0.0) goto label_0x3a35f8;
    r4 = hook_or_fn_0x45c7b8(r3);
    if (!r4) goto label_0x3a35fc;

label_0x3a35f8: ;
    r5 = hook_or_fn_0x3a365c();

label_0x3a35fc: ;
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsThemeDidChangeNotification", 0, r7, __global_block_0x3a3684);
    return;
}

// [0x3b0104..0x3b0174] // Keys: DYInsCustomParseEnabled, DYInsCustomParseURL, DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
__attribute__((constructor)) static void DYins_Constructor_088_0x3b0104(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3b011c;
    return;

label_0x3b011c: ;
    r2 = hook_or_fn_0x3b0174();
    r3 = DKSettingsRegisterItemBlock(@"DYInsCustomParseEnabled", __global_block_0x3b02e4);
    r4 = DKSettingsRegisterItemBlock(@"DYInsCustomParseURL", __global_block_0x3b026c);
    r5 = DKSettingsRegisterItemBlock(@"DYInsWorkDataAPIURL", __global_block_0x3b0204);
    DKSettingsRegisterItemBlock(@"DYInsWorkDataAPIKey", __global_block_0x3b019c);
    return;
}

// [0x3c97c4..0x3c9998] // Keys: DYInsAutoPlayNext, DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar, DYInsCleanHideDanmaku
__attribute__((constructor)) static void DYins_Constructor_089_0x3c97c4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3c97e0;
    return;

label_0x3c97e0: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreEnabled", __global_block_0x3cc240);
    r3 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreStyle", __global_block_0x3cc224);
    r4 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreCustomize", __global_block_0x3cc100);
    r5 = DKSettingsRegisterItemBlock(@"DYInsCleanHideRightBar", __global_block_0x3cc0ec);
    r6 = DKSettingsRegisterItemBlock(@"DYInsCleanHideAuthorInfo", __global_block_0x3cc0d8);
    r7 = DKSettingsRegisterItemBlock(@"DYInsCleanHideTopBar", __global_block_0x3cc0c4);
    r8 = DKSettingsRegisterItemBlock(@"DYInsCleanHideBottomTabBar", __global_block_0x3cc0b0);
    r9 = DKSettingsRegisterItemBlock(@"DYInsCleanHideProgress", __global_block_0x3cc09c);
    r10 = DKSettingsRegisterItemBlock(@"DYInsCleanHideDanmaku", __global_block_0x3cc088);
    r11 = DKSettingsRegisterItemBlock(@"DYInsLiveCleanTopProfile", __global_block_0x3cc034);
    r12 = DKSettingsRegisterItemBlock(@"DYInsLiveCleanRankRow", __global_block_0x3cbfe0);
    r13 = DKSettingsRegisterItemBlock(@"DYInsLiveCleanLotteryRow", __global_block_0x3cbf8c);
    r14 = DKSettingsRegisterItemBlock(@"DYInsLiveCleanComments", __global_block_0x3cbf38);
    r15 = DKSettingsRegisterItemBlock(@"DYInsLiveCleanGiftTray", __global_block_0x3cbee4);
    r16 = DKSettingsRegisterItemBlock(@"DYInsLiveCleanBottomBar", __global_block_0x3cbe20);
    r17 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreCustomIcon", __global_block_0x3cba3c);
    r18 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreBtnScale", __global_block_0x3cba08);
    r19 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreBtnAlpha", __global_block_0x3cb9d4);
    r20 = DKSettingsRegisterItemBlock(@"DYInsAutoPlayNext", __global_block_0x3cb9c0);
    r21 = DKSettingsRegisterItemBlock(@"DYInsDefaultLiveQuality", __global_block_0x3cb9a4);
    r22 = DKSettingsRegisterItemBlock(@"DYInsEnhancedMoreResetPos", __global_block_0x3cb8f4);
    return;
}

// [0x3c9998..0x3c9fc0] // Refs: AWEAwemeDetailContainerPlayControlConfig, AWEAwemeDetailTableViewController, AWEAwemePlayVideoViewController, AWEDPlayerFeedPlayerViewController
__attribute__((constructor)) static void DYins_Constructor_090_0x3c9998(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3c99bc;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), arg1, arg2, arg3);
    g_data_0x88f3b0 = r2;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3c9fc0, 0x88f3b8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x3c9fdc, 0x88f3c0);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x3c9ff8, 0x88f3c8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3ca014, 0x88f3d0);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UITabBarController"), DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3ca014);
    g_data_0x88f3d8 = r3;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UITabBarController"), @selector(setSelectedIndex:), &hook_or_fn_0x3ca0a4, 0x88f3e0);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UITabBarController"), @selector(setSelectedViewController:), &hook_or_fn_0x3ca0c0, 0x88f3e8);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UINavigationController"), DYCallSDK(objc_getClass, "UITabBarController"), @selector(setSelectedViewController:), &hook_or_fn_0x3ca0c0);
    g_data_0x88f3f0 = r4;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UINavigationController"), @selector(pushViewController:animated:), &hook_or_fn_0x3ca0dc, 0x88f3f8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UINavigationController"), @selector(popViewControllerAnimated:), &hook_or_fn_0x3ca0f8, 0x88f400);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UINavigationController"), @selector(popToRootViewControllerAnimated:), &hook_or_fn_0x3ca12c, 0x88f408);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UINavigationController"), @selector(setViewControllers:animated:), &hook_or_fn_0x3ca160, 0x88f410);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIViewController"), DYCallSDK(objc_getClass, "UINavigationController"), @selector(setViewControllers:animated:), &hook_or_fn_0x3ca160);
    g_data_0x88f418 = r5;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UIViewController"), @selector(presentViewController:animated:completion:), &hook_or_fn_0x3ca17c, 0x88f420);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "UIViewController"), @selector(dismissViewControllerAnimated:completion:), &hook_or_fn_0x3ca198, 0x88f428);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "UIViewController"), @selector(dismissViewControllerAnimated:completion:), &hook_or_fn_0x3ca198);
    g_data_0x88f430 = r6;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(playerWillLoopPlaying:), &hook_or_fn_0x3ca1b4, 0x88f438);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setModel:), &hook_or_fn_0x3ca1dc, 0x88f440);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(playerDidReadyForDisplay:), &hook_or_fn_0x3ca204, 0x88f448);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(play), &hook_or_fn_0x3ca22c, 0x88f450);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setVideoControllerPlaybackRate:), &hook_or_fn_0x3ca25c, 0x88f458);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setPlaybackRate:), &hook_or_fn_0x3ca2c8, 0x88f460);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setPlaybackRate:), &hook_or_fn_0x3ca2c8);
    g_data_0x88f468 = r7;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(playerWillLoopPlaying:), &hook_or_fn_0x3ca334, 0x88f470);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(setModel:), &hook_or_fn_0x3ca35c, 0x88f478);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(setIsAutoPlay:), &hook_or_fn_0x3ca384, 0x88f480);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(play), &hook_or_fn_0x3ca3ac, 0x88f488);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(prepareForDisplay), &hook_or_fn_0x3ca3dc, 0x88f490);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(setVideoControllerPlaybackRate:), &hook_or_fn_0x3ca404, 0x88f498);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(setPlaybackRate:), &hook_or_fn_0x3ca470, 0x88f4a0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), DYCallSDK(objc_getClass, "AWEAwemePlayVideoViewController"), @selector(setPlaybackRate:), &hook_or_fn_0x3ca470);
    g_data_0x88f4a8 = r8;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(playerWillLoopPlaying:), &hook_or_fn_0x3ca4dc, 0x88f4b0);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(setModel:), &hook_or_fn_0x3ca504, 0x88f4b8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(setIsAutoPlay:), &hook_or_fn_0x3ca52c, 0x88f4c0);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(play), &hook_or_fn_0x3ca554, 0x88f4c8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(prepareForDisplay), &hook_or_fn_0x3ca584, 0x88f4d0);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(setVideoControllerPlaybackRate:), &hook_or_fn_0x3ca5ac, 0x88f4d8);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), DYCallSDK(objc_getClass, "AWEDPlayerFeedPlayerViewController"), @selector(setVideoControllerPlaybackRate:), &hook_or_fn_0x3ca5ac);
    g_data_0x88f4e0 = r9;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(playerWillLoopPlaying:), &hook_or_fn_0x3ca618, 0x88f4e8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setModel:), &hook_or_fn_0x3ca640, 0x88f4f0);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setIsAutoPlay:), &hook_or_fn_0x3ca668, 0x88f4f8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(play), &hook_or_fn_0x3ca690, 0x88f500);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(prepareForDisplay), &hook_or_fn_0x3ca6c0, 0x88f508);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setVideoControllerPlaybackRate:), &hook_or_fn_0x3ca6e8, 0x88f510);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "TTVideoEngine"), DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setVideoControllerPlaybackRate:), &hook_or_fn_0x3ca6e8);
    g_data_0x88f518 = r10;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "TTVideoEngine"), @selector(setPlaybackSpeed:), &hook_or_fn_0x3ca754, 0x88f520);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "TTVideoEngine"), @selector(play), &hook_or_fn_0x3ca7c0, 0x88f528);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESVideoPlayer"), DYCallSDK(objc_getClass, "TTVideoEngine"), @selector(play), &hook_or_fn_0x3ca7c0);
    g_data_0x88f530 = r11;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESVideoPlayer"), @selector(setPlaybackSpeed:), &hook_or_fn_0x3ca860, 0x88f538);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESVideoPlayer"), @selector(play), &hook_or_fn_0x3ca8cc, 0x88f540);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), DYCallSDK(objc_getClass, "IESVideoPlayer"), @selector(play), &hook_or_fn_0x3ca8cc);
    g_data_0x88f548 = r12;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewWillAppear:), &hook_or_fn_0x3ca96c, 0x88f550);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3ca994, 0x88f558);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3ca9bc, 0x88f560);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x3caa44, 0x88f568);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x3caa60, 0x88f570);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "HTSLive4LayerContainerView"), DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x3caa60);
    g_data_0x88f578 = r13;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "HTSLive4LayerContainerView"), @selector(didAddSubview:), &hook_or_fn_0x3caa9c, 0x88f580);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "HTSLive4LayerContainerView"), @selector(layoutSubviews), &hook_or_fn_0x3caaf0, 0x88f588);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), DYCallSDK(objc_getClass, "HTSLive4LayerContainerView"), @selector(layoutSubviews), &hook_or_fn_0x3caaf0);
    g_data_0x88f590 = r14;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(hasIphoneAutoPlaySwitch), &hook_or_fn_0x3cab38, 0x88f598);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailContainerPlayControlConfig"), DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(hasIphoneAutoPlaySwitch), &hook_or_fn_0x3cab38);
    g_data_0x88f5a0 = r15;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEAwemeDetailContainerPlayControlConfig"), @selector(enableUserProfilePostAutoPlay), &hook_or_fn_0x3cab70, 0x88f5a8);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedIPhoneAutoPlayManager"), DYCallSDK(objc_getClass, "AWEAwemeDetailContainerPlayControlConfig"), @selector(enableUserProfilePostAutoPlay), &hook_or_fn_0x3cab70);
    g_data_0x88f5b0 = r16;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEFeedIPhoneAutoPlayManager"), @selector(isAutoPlayOpen), &hook_or_fn_0x3caba8, 0x88f5b8);
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEFeedIPhoneAutoPlayManager"), @selector(getFeedIphoneAutoPlayState), &hook_or_fn_0x3cabe0, 0x88f5c0);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedModuleService"), DYCallSDK(objc_getClass, "AWEFeedIPhoneAutoPlayManager"), @selector(getFeedIphoneAutoPlayState), &hook_or_fn_0x3cabe0);
    g_data_0x88f5c8 = r17;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "AWEFeedModuleService"), @selector(getFeedIphoneAutoPlayState), &hook_or_fn_0x3cac18, 0x88f5d0);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "HTSLiveStreamQualityFragment"), DYCallSDK(objc_getClass, "AWEFeedModuleService"), @selector(getFeedIphoneAutoPlayState), &hook_or_fn_0x3cac18);
    g_data_0x88f5d8 = r18;
    DYins_GatedHookMethod("DIInsEnhancedMore", DYCallSDK(objc_getClass, "HTSLiveStreamQualityFragment"), @selector(setupStreamQuality:), &hook_or_fn_0x3cac50);
    return;

label_0x3c99bc: ;
    return;
}

// [0x3d888c..0x3d8ed8] // Refs: AFDRecommendToFriendEntranceLabel, AFDStoryPlayInteractionViewController, AWEBaseElementView, AWEDProgressCoreContainer
__attribute__((constructor)) static void DYins_Constructor_091_0x3d888c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3d88b0;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), arg1, arg2, arg3);
    g_data_0x88f6f0 = r2;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(didMoveToWindow), &hook_or_fn_0x3d8ed8, 0x88f6f8);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(layoutSubviews), &hook_or_fn_0x3d8f04, 0x88f700);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(setImage:), &hook_or_fn_0x3d8f30, 0x88f708);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(setImage:hdrColor:), &hook_or_fn_0x3d8fbc, 0x88f710);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(setImageNameString:), &hook_or_fn_0x3d9060, 0x88f718);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(setImageNameString:hdrColor:), &hook_or_fn_0x3d90ec, 0x88f720);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(setImageWithScaleAmimation:), &hook_or_fn_0x3d9190, 0x88f728);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(_onTouchUpInside), &hook_or_fn_0x3d921c, 0x88f730);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(_onSafeTouchUpInside:withEvent:), &hook_or_fn_0x3d9374, 0x88f738);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(runLottieAnimWithLottieFilePath:inBundle:Completion:), &hook_or_fn_0x3d951c, 0x88f740);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEFeedVideoButton"), @selector(runLottieAnimWithLottieFilePath:inBundle:Completion:), &hook_or_fn_0x3d951c);
    g_data_0x88f748 = r3;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onLikeButtonClicked:), &hook_or_fn_0x3d95bc, 0x88f750);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x3d97a0, 0x88f758);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), &hook_or_fn_0x3d9824, 0x88f760);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedVideoButtonContainerView"), DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), &hook_or_fn_0x3d9824);
    g_data_0x88f768 = r4;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedVideoButtonContainerView"), @selector(layoutSubviews), &hook_or_fn_0x3d989c, 0x88f770);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseElementView"), DYCallSDK(objc_getClass, "AWEFeedVideoButtonContainerView"), @selector(layoutSubviews), &hook_or_fn_0x3d989c);
    g_data_0x88f778 = r5;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(pointInside:withEvent:), &hook_or_fn_0x3d992c, 0x88f780);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(hitTest:withEvent:), &hook_or_fn_0x3d9a8c, 0x88f788);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEElementStackView"), DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(hitTest:withEvent:), &hook_or_fn_0x3d9a8c);
    g_data_0x88f790 = r6;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(setCenter:), &hook_or_fn_0x3d9c2c, 0x88f798);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(pointInside:withEvent:), &hook_or_fn_0x3d9cd8, 0x88f7a0);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(hitTest:withEvent:), &hook_or_fn_0x3d9e6c, 0x88f7a8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionUserProfilePictureView"), DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(hitTest:withEvent:), &hook_or_fn_0x3d9e6c);
    g_data_0x88f7b0 = r7;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionUserProfilePictureView"), @selector(configWithUser:enterFrom:awemodel:), &hook_or_fn_0x3d9ff8, 0x88f7b8);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionUserProfilePictureView"), @selector(layoutSubviews), &hook_or_fn_0x3da078, 0x88f7c0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressHidePluginContainer"), DYCallSDK(objc_getClass, "AWEPlayInteractionUserProfilePictureView"), @selector(layoutSubviews), &hook_or_fn_0x3da078);
    g_data_0x88f7c8 = r8;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEDProgressHidePluginContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x3da140, 0x88f7d0);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), DYCallSDK(objc_getClass, "AWEDProgressHidePluginContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x3da140);
    g_data_0x88f7d8 = r9;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x3da178, 0x88f7e0);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), DYCallSDK(objc_getClass, "AWEDProgressCoreContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x3da178);
    g_data_0x88f7e8 = r10;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x3da1b0, 0x88f7f0);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), DYCallSDK(objc_getClass, "AWEDProgressStateChangeContainer"), @selector(shouldTransparentProgressSliderOnStableState), &hook_or_fn_0x3da1b0);
    g_data_0x88f7f8 = r11;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setAlpha:), &hook_or_fn_0x3da1e8, 0x88f800);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(layoutSubviews), &hook_or_fn_0x3da234, 0x88f808);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(layoutSubviews), &hook_or_fn_0x3da234);
    g_data_0x88f810 = r12;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(layoutSubviews), &hook_or_fn_0x3da4d8, 0x88f818);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(didMoveToWindow), &hook_or_fn_0x3da504, 0x88f820);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(setRightContainerAlpha:), &hook_or_fn_0x3da550, 0x88f828);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), DYCallSDK(objc_getClass, "AWEFeedTopBarContainer"), @selector(setRightContainerAlpha:), &hook_or_fn_0x3da550);
    g_data_0x88f830 = r13;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), @selector(setAlpha:), &hook_or_fn_0x3da598, 0x88f838);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEHPTopTabItemView"), DYCallSDK(objc_getClass, "AWEHPDiscoverFeedEntranceView"), @selector(setAlpha:), &hook_or_fn_0x3da598);
    g_data_0x88f840 = r14;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEHPTopTabItemView"), @selector(updateSelected:animated:), &hook_or_fn_0x3da5cc, 0x88f848);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEHPTopTabItemView"), @selector(setSelected:), &hook_or_fn_0x3da600, 0x88f850);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEHPTopTabItemView"), @selector(layoutSubviews), &hook_or_fn_0x3da634, 0x88f858);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedMultiTabSelectedContainerView"), DYCallSDK(objc_getClass, "AWEHPTopTabItemView"), @selector(layoutSubviews), &hook_or_fn_0x3da634);
    g_data_0x88f860 = r15;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedMultiTabSelectedContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x3da688, 0x88f868);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEFeedMultiTabSelectedContainerView"), @selector(layoutSubviews), &hook_or_fn_0x3da6e8, 0x88f870);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESharePanelViewController"), DYCallSDK(objc_getClass, "AWEFeedMultiTabSelectedContainerView"), @selector(layoutSubviews), &hook_or_fn_0x3da6e8);
    g_data_0x88f878 = r16;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(viewWillAppear:), &hook_or_fn_0x3da728, 0x88f880);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(functionDidFinishRender), &hook_or_fn_0x3da764, 0x88f888);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(contactDidFinishRender:), &hook_or_fn_0x3da7bc, 0x88f890);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3da804, 0x88f898);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionShareElement"), DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3da804);
    g_data_0x88f8a0 = r17;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionShareElement"), @selector(onShareButtonClicked), &hook_or_fn_0x3da85c, 0x88f8a8);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEQuickShareInputViewController"), DYCallSDK(objc_getClass, "AWEPlayInteractionShareElement"), @selector(onShareButtonClicked), &hook_or_fn_0x3da85c);
    g_data_0x88f8b0 = r18;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEQuickShareInputViewController"), @selector(didClickShareButton:), &hook_or_fn_0x3da880, 0x88f8b8);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEQuickShareInputViewController"), @selector(clickCloseButton), &hook_or_fn_0x3da89c, 0x88f8c0);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEQuickShareTaskManager"), DYCallSDK(objc_getClass, "AWEQuickShareInputViewController"), @selector(clickCloseButton), &hook_or_fn_0x3da89c);
    g_data_0x88f8c8 = r19;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEQuickShareTaskManager"), @selector(startTaskWithShareToStoryModel:), &hook_or_fn_0x3da8cc, 0x88f8d0);
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPublishBaseTask"), DYCallSDK(objc_getClass, "AWEQuickShareTaskManager"), @selector(startTaskWithShareToStoryModel:), &hook_or_fn_0x3da8cc);
    g_data_0x88f8d8 = r20;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPublishBaseTask"), @selector(trackPublishFinish:stage:), &hook_or_fn_0x3da8e8, 0x88f8e0);
    r21 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionUserAvatarElement"), DYCallSDK(objc_getClass, "AWEPublishBaseTask"), @selector(trackPublishFinish:stage:), &hook_or_fn_0x3da8e8);
    g_data_0x88f8e8 = r21;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionUserAvatarElement"), @selector(updateAvatarImageByData:), &hook_or_fn_0x3da944, 0x88f8f0);
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), DYCallSDK(objc_getClass, "AWEPlayInteractionUserAvatarElement"), @selector(updateAvatarImageByData:), &hook_or_fn_0x3da944);
    g_data_0x88f8f8 = r22;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(setHidden:), &hook_or_fn_0x3da980, 0x88f900);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(didMoveToWindow), &hook_or_fn_0x3da9b8, 0x88f908);
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIWindow"), DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(didMoveToWindow), &hook_or_fn_0x3da9b8);
    g_data_0x88f910 = r23;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x3da9f4, 0x88f918);
    r24 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), DYCallSDK(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x3da9f4);
    g_data_0x88f920 = r24;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x3daa80, 0x88f928);
    r25 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x3daa80);
    g_data_0x88f930 = r25;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(didMoveToWindow), &hook_or_fn_0x3dab04, 0x88f938);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(layoutSubviews), &hook_or_fn_0x3dab30, 0x88f940);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(setHidden:), &hook_or_fn_0x3dab5c, 0x88f948);
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(setAlpha:), &hook_or_fn_0x3dab8c, 0x88f950);
    r26 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionFollowPromptView"), DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(setAlpha:), &hook_or_fn_0x3dab8c);
    g_data_0x88f958 = r26;
    DYins_GatedHookMethod("DIInsFeedUI", DYCallSDK(objc_getClass, "AWEPlayInteractionFollowPromptView"), @selector(hitTest:withEvent:), &hook_or_fn_0x3dabc0);
    return;

label_0x3d88b0: ;
    return;
}

// [0x418be8..0x418c18]
__attribute__((constructor)) static void DYins_Constructor_092_0x418be8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x418c00;
    return;

label_0x418c00: ;
    hook_or_fn_0x3751a8(@"home_feed", __global_block_0x419d64);
    return;
}

// [0x418c18..0x418d88] // Refs: AFDColorRingView, AWEBaseRootNavigationController, AWEDPlayerViewController_Merge, AWEIMSkylightListView
__attribute__((constructor)) static void DYins_Constructor_093_0x418c18(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x418c38;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg1, arg2, arg3);
    g_data_0x88fa98 = r2;
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(play), &hook_or_fn_0x418d88, 0x88faa0);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(play), &hook_or_fn_0x418d88);
    g_data_0x88faa8 = r3;
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(play), &hook_or_fn_0x418ddc, 0x88fab0);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkylightViewComponent"), DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(play), &hook_or_fn_0x418ddc);
    g_data_0x88fab8 = r4;
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEIMSkylightViewComponent"), @selector(applySnapshot:animatingDifferences:completion:), &hook_or_fn_0x418e30, 0x88fac0);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkylightListView"), DYCallSDK(objc_getClass, "AWEIMSkylightViewComponent"), @selector(applySnapshot:animatingDifferences:completion:), &hook_or_fn_0x418e30);
    g_data_0x88fac8 = r5;
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEIMSkylightListView"), @selector(layoutSubviews), &hook_or_fn_0x418e98, 0x88fad0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDColorRingView"), DYCallSDK(objc_getClass, "AWEIMSkylightListView"), @selector(layoutSubviews), &hook_or_fn_0x418e98);
    g_data_0x88fad8 = r6;
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AFDColorRingView"), @selector(setHidden:), &hook_or_fn_0x418f0c, 0x88fae0);
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AFDColorRingView"), @selector(didMoveToWindow), &hook_or_fn_0x418f44, 0x88fae8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), DYCallSDK(objc_getClass, "AFDColorRingView"), @selector(didMoveToWindow), &hook_or_fn_0x418f44);
    g_data_0x88faf0 = r7;
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(pushViewController:animated:), &hook_or_fn_0x418fa0, 0x88faf8);
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(popViewControllerAnimated:), &hook_or_fn_0x419208, 0x88fb00);
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(popToViewController:animated:), &hook_or_fn_0x419310, 0x88fb08);
    DYins_GatedHookMethod("DIInsHomeFeedUI", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(popToRootViewControllerAnimated:), &hook_or_fn_0x419444);
    return;

label_0x418c38: ;
    return;
}

// [0x41fa10..0x41fdc4] // Refs: AFDStoryDiverseDiggAnimator, AFDStoryPlayInteractionLikeElement, AFDStoryPlayInteractionViewController, AFDStroyDiverseDiggAnimationController
__attribute__((constructor)) static void DYins_Constructor_094_0x41fa10(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x41fa30;

label_0x41fa28: ;
    return;

label_0x41fa30: ;
    r2 = hook_or_fn_0x4509b4();
    if ((r2 & 1)) goto label_0x41fa50;
    r3 = hook_or_fn_0x44d0c8(r2);
    if ((r3 & 1)) goto label_0x41fa50;
    r4 = hook_or_fn_0x45ed8c(r3);
    if ((r4 & 1)) goto label_0x41fa50;
    r5 = hook_or_fn_0x45ed8c(r4);
    if (!r5) goto label_0x41fa28;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIWindow"));
    g_data_0x88fc20 = r6;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x41fdc4, 0x88fc28);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x41fdc4);
    g_data_0x88fc30 = r7;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x41fe74, 0x88fc38);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), &hook_or_fn_0x41ff0c, 0x88fc40);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), &hook_or_fn_0x41ff0c);
    g_data_0x88fc48 = r8;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x41ff98, 0x88fc50);
    r9 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEDiggAnimationManager"), DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x41ff98);
    r10 = DYCallSDK(class_getSuperclass, r9, DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x41ff98);
    g_data_0x88fc58 = r10;
    DYins_GatedHookMethod("DIInsLikeAnim", r9, @selector(playDiggAnimationInView:location:), &hook_or_fn_0x420030, 0x88fc60);
    DYins_GatedHookMethod("DIInsLikeAnim", r9, @selector(playDiggAnimationInView:location:image:), &hook_or_fn_0x4200d8, 0x88fc68);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionLikeAnimationView"), r9, @selector(playDiggAnimationInView:location:image:), &hook_or_fn_0x4200d8);
    g_data_0x88fc70 = r11;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeAnimationView"), @selector(showWithModel:withViewController:), &hook_or_fn_0x420194, 0x88fc78);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionLikeViewSubElement"), DYCallSDK(objc_getClass, "AWEPlayInteractionLikeAnimationView"), @selector(showWithModel:withViewController:), &hook_or_fn_0x420194);
    g_data_0x88fc80 = r12;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeViewSubElement"), @selector(_playLikeAnimation), &hook_or_fn_0x4201d8, 0x88fc88);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeViewSubElement"), @selector(_playLikeAnimationWithStaticImage), &hook_or_fn_0x42023c, 0x88fc90);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeViewSubElement"), @selector(_playDislikeAnimation), &hook_or_fn_0x4202a0, 0x88fc98);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeViewSubElement"), @selector(_playDislikeAnimationWithStaticImage), &hook_or_fn_0x420304, 0x88fca0);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionLikeElement"), DYCallSDK(objc_getClass, "AWEPlayInteractionLikeViewSubElement"), @selector(_playDislikeAnimationWithStaticImage), &hook_or_fn_0x420304);
    g_data_0x88fca8 = r13;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeElement"), @selector(playDiggAnimation:inView:), &hook_or_fn_0x420368, 0x88fcb0);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionLikeElement"), @selector(onLikeTappedWithExtraInfo:), &hook_or_fn_0x420458, 0x88fcb8);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDStoryPlayInteractionLikeElement"), DYCallSDK(objc_getClass, "AWEPlayInteractionLikeElement"), @selector(onLikeTappedWithExtraInfo:), &hook_or_fn_0x420458);
    g_data_0x88fcc0 = r14;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AFDStoryPlayInteractionLikeElement"), @selector(playDiggAnimation:inView:), &hook_or_fn_0x4206f4, 0x88fcc8);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AFDStoryPlayInteractionLikeElement"), @selector(playAnimation), &hook_or_fn_0x4207a4, 0x88fcd0);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AFDStoryPlayInteractionLikeElement"), @selector(onLikeTapped), &hook_or_fn_0x420800, 0x88fcd8);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDStroyDiverseDiggAnimationController"), DYCallSDK(objc_getClass, "AFDStoryPlayInteractionLikeElement"), @selector(onLikeTapped), &hook_or_fn_0x420800);
    g_data_0x88fce0 = r15;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AFDStroyDiverseDiggAnimationController"), @selector(playAnimationWithContext:), &hook_or_fn_0x4209e8, 0x88fce8);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDStoryDiverseDiggAnimator"), DYCallSDK(objc_getClass, "AFDStroyDiverseDiggAnimationController"), @selector(playAnimationWithContext:), &hook_or_fn_0x4209e8);
    g_data_0x88fcf0 = r16;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AFDStoryDiverseDiggAnimator"), @selector(startAnimationWithContext:), &hook_or_fn_0x420a1c, 0x88fcf8);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), DYCallSDK(objc_getClass, "AFDStoryDiverseDiggAnimator"), @selector(startAnimationWithContext:), &hook_or_fn_0x420a1c);
    g_data_0x88fd00 = r17;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(playFavoriteAnimation), &hook_or_fn_0x420a50, 0x88fd08);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(playUnfavoriteAnimation), &hook_or_fn_0x420a9c, 0x88fd10);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(_playFavoriteAnimation), &hook_or_fn_0x420ae8, 0x88fd18);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(_playUnfavoriteAnimation), &hook_or_fn_0x420b34, 0x88fd20);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(_playFavoriteAnimationWithStaticImage), &hook_or_fn_0x420b80, 0x88fd28);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(_playUnfavoriteAnimationWithStaticImage), &hook_or_fn_0x420bcc, 0x88fd30);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionStaticFavoriteAnimationView"), DYCallSDK(objc_getClass, "AWEPlayInteractionFavoriteElement"), @selector(_playUnfavoriteAnimationWithStaticImage), &hook_or_fn_0x420bcc);
    g_data_0x88fd38 = r18;
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionStaticFavoriteAnimationView"), @selector(beginAnimation), &hook_or_fn_0x420c18, 0x88fd40);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionStaticFavoriteAnimationView"), @selector(playFavoriteAnimationWithCompletion:), &hook_or_fn_0x420c50, 0x88fd48);
    DYins_GatedHookMethod("DIInsLikeAnim", DYCallSDK(objc_getClass, "AWEPlayInteractionStaticFavoriteAnimationView"), @selector(playUnfavoriteAnimationWithCompletion:), &hook_or_fn_0x420c98);
    return;

label_0x41fa50: ;
    return;
}

// [0x422a5c..0x422b6c] // Refs: AWELongPressPanelSettingCell, AWEModernLongPressPanelTableViewController, AWEVideoLongPressPanelViewController
__attribute__((constructor)) static void DYins_Constructor_095_0x422a5c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x422a80;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), arg1, arg2, arg3);
    g_data_0x88fd68 = r2;
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewWillAppear:), &hook_or_fn_0x422b6c, 0x88fd70);
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x422b94, 0x88fd78);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x422b94);
    g_data_0x88fd80 = r3;
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewWillAppear:), &hook_or_fn_0x422bbc, 0x88fd88);
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x422be4, 0x88fd90);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x422be4);
    g_data_0x88fd98 = r4;
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), @selector(layoutSubviews), &hook_or_fn_0x422c0c, 0x88fda0);
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), @selector(sectionBackgroundColorForHighlighted:), &hook_or_fn_0x422c34, 0x88fda8);
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), @selector(setLongPressPanelVM:), &hook_or_fn_0x422cd0, 0x88fdb0);
    DYins_GatedHookMethod("DIInsLongPressUI", DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), @selector(setHighlighted:animated:), &hook_or_fn_0x422cf8);
    return;

label_0x422a80: ;
    return;
}

// [0x425538..0x425808] // Refs: AWEAwemePlayVideoPauseIcon, AWEDPlayerInteractionView, AWEDPlayerViewController_Merge, AWEPlayInteractionViewController
__attribute__((constructor)) static void DYins_Constructor_096_0x425538(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x425558;

label_0x425550: ;
    return;

label_0x425558: ;
    r2 = hook_or_fn_0x45ed64();
    if ((r2 & 1)) goto label_0x425570;
    r3 = hook_or_fn_0x4509b4(r2);
    if ((r3 & 1)) goto label_0x425570;
    r4 = hook_or_fn_0x44d0c8(r3);
    if (!r4) goto label_0x425550;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIWindow"));
    g_data_0x88fdd8 = r5;
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "UIWindow"), @selector(hitTest:withEvent:), &hook_or_fn_0x425808, 0x88fde0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerInteractionView"), DYCallSDK(objc_getClass, "UIWindow"), @selector(hitTest:withEvent:), &hook_or_fn_0x425808);
    g_data_0x88fde8 = r6;
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerInteractionView"), @selector(gestureRecognizer:shouldReceiveTouch:), &hook_or_fn_0x425d84, 0x88fdf0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEDPlayerInteractionView"), @selector(gestureRecognizer:shouldReceiveTouch:), &hook_or_fn_0x425d84);
    g_data_0x88fdf8 = r7;
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(gestureRecognizer:shouldReceiveTouch:), &hook_or_fn_0x425de4, 0x88fe00);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onPlayer:didSingleClick:), &hook_or_fn_0x425e44, 0x88fe08);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewSingleClicked:), &hook_or_fn_0x425f10, 0x88fe10);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewSingleClicked:), &hook_or_fn_0x425f10);
    g_data_0x88fe18 = r8;
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(setImage:), &hook_or_fn_0x425fe8, 0x88fe20);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(didMoveToWindow), &hook_or_fn_0x426034, 0x88fe28);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(layoutSubviews), &hook_or_fn_0x42605c, 0x88fe30);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(playAnimationWithPaused:duration:), &hook_or_fn_0x426084, 0x88fe38);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(playAnimationWithPaused:duration:customPauseIcon:), &hook_or_fn_0x4260ac, 0x88fe40);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(dimissPauseIcon), &hook_or_fn_0x4260d4, 0x88fe48);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(reset), &hook_or_fn_0x42611c, 0x88fe50);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(setHidden:), &hook_or_fn_0x426164, 0x88fe58);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(setAlpha:), &hook_or_fn_0x4261cc, 0x88fe60);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(setAlpha:), &hook_or_fn_0x4261cc);
    g_data_0x88fe68 = r9;
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(onPlayerSingleClick:), &hook_or_fn_0x42624c, 0x88fe70);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(play), &hook_or_fn_0x42628c, 0x88fe78);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(playWithAnimation), &hook_or_fn_0x426300, 0x88fe80);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(prepareToPlay), &hook_or_fn_0x426340, 0x88fe88);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(updateWithPlayerModel:), &hook_or_fn_0x426380, 0x88fe90);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(updateWithPlayerModel:videoConfig:), &hook_or_fn_0x4263c0, 0x88fe98);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setMute:), &hook_or_fn_0x426400, 0x88fea0);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setMuted:), &hook_or_fn_0x426440, 0x88fea8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(setMuted:), &hook_or_fn_0x426440);
    g_data_0x88feb0 = r10;
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setMuted:), &hook_or_fn_0x426480, 0x88feb8);
    DYins_GatedHookMethod("DIInsPlaybackToggle", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(setMuteWithInactiveAudio:), &hook_or_fn_0x4264c0);
    return;

label_0x425570: ;
    return;
}

// [0x4363ac..0x436670] // Refs: NSArray
__attribute__((constructor)) static void DYins_Constructor_097_0x4363ac(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x108, local_0x118, local_0x30, local_0x78, local_0xf8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x436658;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 2);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 2);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd8), 2);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe8), 2);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 2);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x118, 2);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x108, 2);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf8, 2);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 8);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r11) goto label_0x436650;

label_0x4365dc: ;
    if ((*DYVal(v8)) == g_data_0x75e088) goto label_0x4365ec;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x4365ec: ;
    r13 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r15 = DKSettingsRegisterItemBlock(r13, &local_0x0, 1);
    if ((0 + 1) < r11) goto label_0x4365e0;
    r16 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r16) goto label_0x4365dc;
    if (stack_chk_guard != v8) goto label_0x43666c;
    return;

label_0x43666c: ;

label_0x4365e0: ;
label_0x436650: ;
label_0x436658: ;
    return;
}

// [0x436670..0x436ca4] // Refs: AWEProfileAvatarCollectionViewCellV2, AWEProfileAvatarSectionControllerV2, AWEProfileAvatarStoryColorRingController, AWEProfileAvatarStoryPublishController
__attribute__((constructor)) static void DYins_Constructor_098_0x436670(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x436694;
    return;

label_0x436694: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserHomeViewControllerV2"));
    g_data_0x88ff08 = r2;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserHomeViewControllerV2"), @selector(viewDidAppear:), &hook_or_fn_0x436ca4, 0x88ff10);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserHomeViewControllerV2"), @selector(headerHeight), &hook_or_fn_0x436d4c, 0x88ff18);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserDetailViewControllerV2"), DYCallSDK(objc_getClass, "AWEUserHomeViewControllerV2"), @selector(headerHeight), &hook_or_fn_0x436d4c);
    g_data_0x88ff20 = r3;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserDetailViewControllerV2"), @selector(viewDidAppear:), &hook_or_fn_0x436dc4, 0x88ff28);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserDetailViewControllerV2"), @selector(p_refreshWithUser:shouldRefreshTab:), &hook_or_fn_0x436e84, 0x88ff30);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserDetailViewControllerV2"), @selector(viewDidDisappear:), &hook_or_fn_0x436f94, 0x88ff38);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserDetailViewControllerV2"), @selector(headerHeight), &hook_or_fn_0x436fa0, 0x88ff40);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderContainerViewController"), DYCallSDK(objc_getClass, "AWEUserDetailViewControllerV2"), @selector(headerHeight), &hook_or_fn_0x436fa0);
    g_data_0x88ff48 = r4;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderContainerViewController"), @selector(headerViewHeight), &hook_or_fn_0x437030, 0x88ff50);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderMyProfileViewController"), DYCallSDK(objc_getClass, "AWEProfileHeaderContainerViewController"), @selector(headerViewHeight), &hook_or_fn_0x437030);
    g_data_0x88ff58 = r5;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderMyProfileViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4370b8, 0x88ff60);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), DYCallSDK(objc_getClass, "AWEProfileHeaderMyProfileViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4370b8);
    g_data_0x88ff68 = r6;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), @selector(navigationItemView), &hook_or_fn_0x437114, 0x88ff70);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), @selector(navigationItemView), &hook_or_fn_0x437114);
    g_data_0x88ff78 = r7;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), @selector(shouldShow), &hook_or_fn_0x437178, 0x88ff80);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), @selector(navigationItemView), &hook_or_fn_0x4371f0, 0x88ff88);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), @selector(navigationItemView), &hook_or_fn_0x4371f0);
    g_data_0x88ff90 = r8;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), @selector(navigationItemView), &hook_or_fn_0x437254, 0x88ff98);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavBackItemController"), DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), @selector(navigationItemView), &hook_or_fn_0x437254);
    g_data_0x88ffa0 = r9;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNavBackItemController"), @selector(navigationItemView), &hook_or_fn_0x4372b8, 0x88ffa8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavShakeItemController"), DYCallSDK(objc_getClass, "AWEProfileNavBackItemController"), @selector(navigationItemView), &hook_or_fn_0x4372b8);
    g_data_0x88ffb0 = r10;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNavShakeItemController"), @selector(canShow), &hook_or_fn_0x43731c, 0x88ffb8);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNormalBannerView"), DYCallSDK(objc_getClass, "AWEProfileNavShakeItemController"), @selector(canShow), &hook_or_fn_0x43731c);
    g_data_0x88ffc0 = r11;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNormalBannerView"), @selector(layoutSubviews), &hook_or_fn_0x437374, 0x88ffc8);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), DYCallSDK(objc_getClass, "AWEProfileNormalBannerView"), @selector(layoutSubviews), &hook_or_fn_0x437374);
    g_data_0x88ffd0 = r12;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4373d4, 0x88ffd8);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderMyProfileView"), DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4373d4);
    g_data_0x88ffe0 = r13;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderMyProfileView"), @selector(layoutSubviews), &hook_or_fn_0x437434, 0x88ffe8);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderNameAreaSectionCell_New"), DYCallSDK(objc_getClass, "AWEProfileHeaderMyProfileView"), @selector(layoutSubviews), &hook_or_fn_0x437434);
    g_data_0x88fff0 = r14;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderNameAreaSectionCell_New"), @selector(layoutSubviews), &hook_or_fn_0x437494, 0x88fff8);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarCollectionViewCellV2"), DYCallSDK(objc_getClass, "AWEProfileHeaderNameAreaSectionCell_New"), @selector(layoutSubviews), &hook_or_fn_0x437494);
    g_data_0x890000 = r15;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarCollectionViewCellV2"), @selector(layoutSubviews), &hook_or_fn_0x4377bc, 0x890008);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarSectionControllerV2"), DYCallSDK(objc_getClass, "AWEProfileAvatarCollectionViewCellV2"), @selector(layoutSubviews), &hook_or_fn_0x4377bc);
    g_data_0x890010 = r16;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarSectionControllerV2"), @selector(configCell:index:model:), &hook_or_fn_0x43795c, 0x890018);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarStoryColorRingController"), DYCallSDK(objc_getClass, "AWEProfileAvatarSectionControllerV2"), @selector(configCell:index:model:), &hook_or_fn_0x43795c);
    g_data_0x890020 = r17;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarStoryColorRingController"), @selector(showStory25RingView), &hook_or_fn_0x437a34, 0x890028);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileImagePreviewView"), DYCallSDK(objc_getClass, "AWEProfileAvatarStoryColorRingController"), @selector(showStory25RingView), &hook_or_fn_0x437a34);
    g_data_0x890030 = r18;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileImagePreviewView"), @selector(setupUI), &hook_or_fn_0x437ac0, 0x890038);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileImagePreviewView"), @selector(layoutSubviews), &hook_or_fn_0x437aec, 0x890040);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarViewController"), DYCallSDK(objc_getClass, "AWEProfileImagePreviewView"), @selector(layoutSubviews), &hook_or_fn_0x437aec);
    g_data_0x890048 = r19;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarViewController"), @selector(viewDidLoad), &hook_or_fn_0x437b18, 0x890050);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarViewController"), @selector(viewDidAppear:), &hook_or_fn_0x437b40, 0x890058);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x437b68, 0x890060);
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), DYCallSDK(objc_getClass, "AWEProfileAvatarViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x437b68);
    g_data_0x890068 = r20;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), @selector(updateUIWithContainerView:anchorView:), &hook_or_fn_0x437b90, 0x890070);
    r21 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), @selector(updateUIWithContainerView:anchorView:), &hook_or_fn_0x437b90);
    g_data_0x890078 = r21;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), @selector(layoutSubviews), &hook_or_fn_0x437c54, 0x890080);
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), @selector(layoutSubviews), &hook_or_fn_0x437c54);
    g_data_0x890088 = r22;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), @selector(layoutSubviews), &hook_or_fn_0x437cd4, 0x890090);
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), @selector(layoutSubviews), &hook_or_fn_0x437cd4);
    g_data_0x890098 = r23;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(layoutSubviews), &hook_or_fn_0x437d1c, 0x8900a0);
    r24 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderFollowAreaCellV2"), DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(layoutSubviews), &hook_or_fn_0x437d1c);
    g_data_0x8900a8 = r24;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderFollowAreaCellV2"), @selector(layoutSubviews), &hook_or_fn_0x437d64, 0x8900b0);
    r25 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfilePostJustWatchedView"), DYCallSDK(objc_getClass, "AWEProfileHeaderFollowAreaCellV2"), @selector(layoutSubviews), &hook_or_fn_0x437d64);
    g_data_0x8900b8 = r25;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfilePostJustWatchedView"), @selector(layoutSubviews), &hook_or_fn_0x437ff0, 0x8900c0);
    r26 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderSectionProviderManager"), DYCallSDK(objc_getClass, "AWEProfilePostJustWatchedView"), @selector(layoutSubviews), &hook_or_fn_0x437ff0);
    g_data_0x8900c8 = r26;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderSectionProviderManager"), @selector(sectionViewModelArray), &hook_or_fn_0x438048, 0x8900d0);
    r27 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderVirtualPersonalCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderSectionProviderManager"), @selector(sectionViewModelArray), &hook_or_fn_0x438048);
    g_data_0x8900d8 = r27;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderVirtualPersonalCell"), @selector(layoutSubviews), &hook_or_fn_0x438248, 0x8900e0);
    r28 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderTagAreaCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderVirtualPersonalCell"), @selector(layoutSubviews), &hook_or_fn_0x438248);
    g_data_0x8900e8 = r28;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderTagAreaCell"), @selector(layoutSubviews), &hook_or_fn_0x4382b0, 0x8900f0);
    r29 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEProfileMixCollectionViewCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderTagAreaCell"), @selector(layoutSubviews), &hook_or_fn_0x4382b0);
    r30 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileMixCollectionViewCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderTagAreaCell"), @selector(layoutSubviews), &hook_or_fn_0x4382b0);
    g_data_0x8900f8 = r30;
    r31 = DYCallSDK(class_getSuperclass, r29, DYCallSDK(objc_getClass, "AWEProfileHeaderTagAreaCell"), @selector(layoutSubviews), &hook_or_fn_0x4382b0);
    g_data_0x890100 = r31;
    DYins_GatedHookMethod("DIInsProfileUI", r29, @selector(itemSizeWithCollectionView:), &hook_or_fn_0x438318, 0x890108);
    DYins_GatedHookMethod("DIInsProfileUI", r29, @selector(itemSizeWithCollectionView:mixDataSource:), &hook_or_fn_0x43836c, 0x890110);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileMixCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4383c0, 0x890118);
    r32 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserWorkCollectionViewComponentCell"), DYCallSDK(objc_getClass, "AWEProfileMixCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4383c0);
    g_data_0x890120 = r32;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserWorkCollectionViewComponentCell"), @selector(layoutSubviews), &hook_or_fn_0x438444, 0x890128);
    r33 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWERLSegmentView"), DYCallSDK(objc_getClass, "AWEUserWorkCollectionViewComponentCell"), @selector(layoutSubviews), &hook_or_fn_0x438444);
    g_data_0x890130 = r33;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWERLSegmentView"), @selector(layoutSubviews), &hook_or_fn_0x4384c0, 0x890138);
    r34 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWERLSegmentItemView"), DYCallSDK(objc_getClass, "AWERLSegmentView"), @selector(layoutSubviews), &hook_or_fn_0x4384c0);
    g_data_0x890140 = r34;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWERLSegmentItemView"), @selector(layoutSubviews), &hook_or_fn_0x438538, 0x890148);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWERLSegmentItemView"), @selector(setSelected:), &hook_or_fn_0x4385cc, 0x890150);
    r35 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderFollowAreaViewV2"), DYCallSDK(objc_getClass, "AWERLSegmentItemView"), @selector(setSelected:), &hook_or_fn_0x4385cc);
    g_data_0x890158 = r35;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileHeaderFollowAreaViewV2"), @selector(p_handleComponentButtonTapped:), &hook_or_fn_0x438660, 0x890160);
    r36 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserProfileTabHelper"), DYCallSDK(objc_getClass, "AWEProfileHeaderFollowAreaViewV2"), @selector(p_handleComponentButtonTapped:), &hook_or_fn_0x438660);
    g_data_0x890168 = r36;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEUserProfileTabHelper"), @selector(tabArray), &hook_or_fn_0x438920, 0x890170);
    r37 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileMoreMenuViewController"), DYCallSDK(objc_getClass, "AWEUserProfileTabHelper"), @selector(tabArray), &hook_or_fn_0x438920);
    g_data_0x890178 = r37;
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileMoreMenuViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x438af0, 0x890180);
    DYins_GatedHookMethod("DIInsProfileUI", DYCallSDK(objc_getClass, "AWEProfileMoreMenuViewController"), @selector(viewDidAppear:), &hook_or_fn_0x438b2c);
    return;
}

// [0x43d0fc..0x43d154] // Keys: DYInsCommentCornerRadius, DYInsProgressStyle, DYInsSpeedLockGlass
__attribute__((constructor)) static void DYins_Constructor_099_0x43d0fc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x43d114;
    return;

label_0x43d114: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsCommentCornerRadius", __global_block_0x43e25c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsProgressStyle", __global_block_0x43e200);
    DKSettingsRegisterItemBlock(@"DYInsSpeedLockGlass", __global_block_0x43e0cc);
    return;
}

// [0x43d154..0x43d300] // Refs: AFDFastSpeedView, AWEFeedProgressSlider
__attribute__((constructor)) static void DYins_Constructor_100_0x43d154(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x43d178;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), arg1, arg2, arg3);
    g_data_0x8901d0 = r2;
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(layoutSubviews), &hook_or_fn_0x43d300, 0x8901d8);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setValue:), &hook_or_fn_0x43d328, 0x8901e0);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setValue:animatedDuration:), &hook_or_fn_0x43d360, 0x8901e8);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setHidden:), &hook_or_fn_0x43d398, 0x8901f0);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setAlpha:), &hook_or_fn_0x43d3d0, 0x8901f8);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(setClipsToBounds:), &hook_or_fn_0x43d408, 0x890200);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(didMoveToWindow), &hook_or_fn_0x43d444, 0x890208);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDFastSpeedView"), DYCallSDK(objc_getClass, "AWEFeedProgressSlider"), @selector(didMoveToWindow), &hook_or_fn_0x43d444);
    g_data_0x890210 = r3;
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(layoutSubviews), &hook_or_fn_0x43d47c, 0x890218);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(updateSpeedLockBottomWithText:Type:), &hook_or_fn_0x43d4a4, 0x890220);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(updateUIIfFastSpeed:shouldDragEnterPureMode:text:), &hook_or_fn_0x43d4cc, 0x890228);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(updateFoldableBottomTextBackgroundForLockStyle:), &hook_or_fn_0x43d4f4, 0x890230);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(showAndPlayAnimationOnView:speed:type:), &hook_or_fn_0x43d51c, 0x890238);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(didMoveToWindow), &hook_or_fn_0x43d550, 0x890240);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(removeFromSuperview), &hook_or_fn_0x43d5e4, 0x890248);
    DYins_GatedHookMethod("DIInsProgressAndSpeed", DYCallSDK(objc_getClass, "AFDFastSpeedView"), @selector(setHidden:), &hook_or_fn_0x43d604);
    return;

label_0x43d178: ;
    return;
}

// [0x442304..0x442414] // Keys: DYInsTwoFingerLongPressMenu | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_101_0x442304(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x442324;
    return;

label_0x442324: ;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r4 = DYMsg(r2, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, r3, __global_block_0x443c68);
    r5 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r6 = DYMsg(r2, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidEnterBackgroundNotification), 0, r5, __global_block_0x443c64);
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r2, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r7, __global_block_0x443c3c);
    r9 = DYCallSDK(dispatch_time, 0, 0x23c34600, DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r10 = DYCallSDK(dispatch_after, r9, dispatch_main_q, __global_block_0x443c1c, 0);
    r11 = DKSettingsRegisterItemBlock(@"DYInsTwoFingerLongPressMenu", __global_block_0x443468, __global_block_0x443c1c, 0);
    return;
}

// [0x442414..0x4425b0] // Refs: AWEAwemePlayVideoPauseIcon, AWEDPlayerViewController_Merge, AWEPlayVideoViewController, AWESearchViewController
__attribute__((constructor)) static void DYins_Constructor_102_0x442414(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x442438;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UITextField"), arg1, arg2, arg3);
    g_data_0x890278 = r2;
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "UITextField"), @selector(becomeFirstResponder), &hook_or_fn_0x4425b0, 0x890280);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "UITextField"), @selector(resignFirstResponder), &hook_or_fn_0x4425d8, 0x890288);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UITextView"), DYCallSDK(objc_getClass, "UITextField"), @selector(resignFirstResponder), &hook_or_fn_0x4425d8);
    g_data_0x890290 = r3;
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "UITextView"), @selector(becomeFirstResponder), &hook_or_fn_0x442608, 0x890298);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "UITextView"), @selector(resignFirstResponder), &hook_or_fn_0x442630, 0x8902a0);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchViewController"), DYCallSDK(objc_getClass, "UITextView"), @selector(resignFirstResponder), &hook_or_fn_0x442630);
    g_data_0x8902a8 = r4;
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWESearchViewController"), @selector(viewWillAppear:), &hook_or_fn_0x442660, 0x8902b0);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWESearchViewController"), @selector(viewDidAppear:), &hook_or_fn_0x44268c, 0x8902b8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), DYCallSDK(objc_getClass, "AWESearchViewController"), @selector(viewDidAppear:), &hook_or_fn_0x44268c);
    g_data_0x8902c0 = r5;
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(playAnimationWithPaused:duration:), &hook_or_fn_0x4426e8, 0x8902c8);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(playAnimationWithPaused:duration:customPauseIcon:), &hook_or_fn_0x442730, 0x8902d0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), DYCallSDK(objc_getClass, "AWEAwemePlayVideoPauseIcon"), @selector(playAnimationWithPaused:duration:customPauseIcon:), &hook_or_fn_0x442730);
    g_data_0x8902d8 = r6;
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(onPlayerSingleClick:), &hook_or_fn_0x442784, 0x8902e0);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(play), &hook_or_fn_0x4427b0, 0x8902e8);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(pause), &hook_or_fn_0x442810, 0x8902f0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), @selector(pause), &hook_or_fn_0x442810);
    g_data_0x8902f8 = r7;
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(play), &hook_or_fn_0x442850, 0x890300);
    DYins_GatedHookMethod("DIInsQuickPanel", DYCallSDK(objc_getClass, "AWEPlayVideoViewController"), @selector(pause), &hook_or_fn_0x4428b0);
    return;

label_0x442438: ;
    return;
}

// [0x449018..0x449074] // Refs: AWENormalModeTabBarAvatarView
__attribute__((constructor)) static void DYins_Constructor_103_0x449018(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x449034;
    return;

label_0x449034: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarAvatarView"));
    DYins_GatedHookMethod("DIInsRepostOverlay", DYCallSDK(objc_getClass, "AWENormalModeTabBarAvatarView"), @selector(layoutSubviews), &hook_or_fn_0x449074);
    return;
}

// [0x449714..0x4498ec] // Refs: AFDColorRingCircleAnimationView, AFDColorRingConfig, AFDColorRingGradientView, AFDColorRingViewManager
__attribute__((constructor)) static void DYins_Constructor_104_0x449714(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x449734;
    return;

label_0x449734: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkyLivePendantView"));
    g_data_0x8903e8 = r2;
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AWEIMSkyLivePendantView"), @selector(layoutSubviews), &hook_or_fn_0x4498ec, 0x8903f0);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AWEIMSkyLivePendantView"), @selector(setHidden:), &hook_or_fn_0x449918, 0x8903f8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDColorRingGradientView"), DYCallSDK(objc_getClass, "AWEIMSkyLivePendantView"), @selector(setHidden:), &hook_or_fn_0x449918);
    g_data_0x890400 = r3;
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingGradientView"), @selector(setConfig:), &hook_or_fn_0x449944, 0x890408);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingGradientView"), @selector(updateView), &hook_or_fn_0x4499bc, 0x890410);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingGradientView"), @selector(layoutSubviews), &hook_or_fn_0x449a1c, 0x890418);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDColorRingCircleAnimationView"), DYCallSDK(objc_getClass, "AFDColorRingGradientView"), @selector(layoutSubviews), &hook_or_fn_0x449a1c);
    g_data_0x890420 = r4;
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingCircleAnimationView"), @selector(setGradientColors:), &hook_or_fn_0x449a80, 0x890428);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingCircleAnimationView"), @selector(setGradientLocations:), &hook_or_fn_0x449afc, 0x890430);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDColorRingViewManager"), DYCallSDK(objc_getClass, "AFDColorRingCircleAnimationView"), @selector(setGradientLocations:), &hook_or_fn_0x449afc);
    g_data_0x890438 = r5;
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingViewManager"), @selector(getDisplayConfigWithColorStatus:scene:), &hook_or_fn_0x449b84, 0x890440);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingViewManager"), @selector(getDisplayConfigWithDataStatus:scene:), &hook_or_fn_0x449bc4, 0x890448);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDColorRingConfig"), DYCallSDK(objc_getClass, "AFDColorRingViewManager"), @selector(getDisplayConfigWithDataStatus:scene:), &hook_or_fn_0x449bc4);
    g_data_0x890450 = r6;
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AFDColorRingConfig"), @selector(shouldShowLoadingOnClick), &hook_or_fn_0x449c04, 0x890458);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedLiveMarkView"), DYCallSDK(objc_getClass, "AFDColorRingConfig"), @selector(shouldShowLoadingOnClick), &hook_or_fn_0x449c04);
    g_data_0x890460 = r7;
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AWEFeedLiveMarkView"), @selector(layoutSubviews), &hook_or_fn_0x449c48, 0x890468);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AWEFeedLiveMarkView"), @selector(setMarkLayerGradientColor:), &hook_or_fn_0x449ca8, 0x890470);
    DYins_GatedHookMethod("DIInsStoryAndLiveRing", DYCallSDK(objc_getClass, "AWEFeedLiveMarkView"), @selector(setMarkLayerGradientColorWithType:), &hook_or_fn_0x449cd0);
    return;
}

// [0x44bcf8..0x44bd6c] // Refs: AWEPlayInteractionUserAvatarSendMsgController
__attribute__((constructor)) static void DYins_Constructor_105_0x44bcf8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x44bd18;
    return;

label_0x44bd18: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionUserAvatarSendMsgController"));
    DYins_GatedHookMethod("DKFriendCleanSendMessage", DYCallSDK(objc_getClass, "AWEPlayInteractionUserAvatarSendMsgController"), @selector(shouldShowSendMessageView:), &hook_or_fn_0x44bd6c, 0x8904c0);
    DYins_GatedHookMethod("DKFriendCleanSendMessage", DYCallSDK(objc_getClass, "AWEPlayInteractionUserAvatarSendMsgController"), @selector(showSendMessageViewWithAnimation:), &hook_or_fn_0x44bdb0);
    return;
}

// [0x4579b8..0x458300] // Keys: DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike, DYInsDuoDockIconStyle | Refs: NSArray, NSUserDefaults
__attribute__((constructor)) static void DYins_Constructor_106_0x4579b8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104;
    DYVal local_0x0, local_0x120, local_0x28, local_0x50, local_0x78, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4582d8;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "NSUserDefaults"), arg1, arg2, arg3);
    r3 = hook_or_fn_0x458398(DYCallSDK(objc_getClass, "NSUserDefaults"), @selector(setObject:forKey:), &hook_or_fn_0x458300, 0x890510);
    r4 = hook_or_fn_0x458398(DYCallSDK(objc_getClass, "NSUserDefaults"), @selector(removeObjectForKey:), &hook_or_fn_0x458418, 0x890508);
    DYins_GatedRunModuleBlock("DIInsStyleWindow", __global_block_0x45ba44);
    r5 = hook_or_fn_0x458480("DIInsStyleWindow", __global_block_0x45ba44, &hook_or_fn_0x458418, 0x890508);
    r6 = hook_or_fn_0x4584fc(r5, __global_block_0x45ba44, &hook_or_fn_0x458418, 0x890508);
    r7 = DYCallSDK(objc_sync_enter, r6, __global_block_0x45ba44, &hook_or_fn_0x458418, 0x890508);
    r8 = hook_or_fn_0x4584fc(r7, __global_block_0x45ba44, &hook_or_fn_0x458418, 0x890508);
    r9 = DYMsg(r8, @selector(copy));
    r10 = DYCallSDK(objc_sync_exit, r6, __global_block_0x45ba44, &hook_or_fn_0x458418, 0x890508);
    r11 = DYMsg(r9, @selector(count));
    if (!r11) goto label_0x457b2c;
    g_data_0x88bf0f = 1;
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf0), 16);
    if (!r13) goto label_0x457b18;

label_0x457ac0: ;

label_0x457ac4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x457ad4;
    r14 = DYCallSDK(objc_enumerationMutation, r9);

label_0x457ad4: ;
    r15 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsHomeSeenHistoryIDs");
    if ((r15 & 1)) goto label_0x457b00;
    r16 = DYMsg(r9, @selector(objectForKeyedSubscript:), v8[0]);
    r17 = DYMsg(r12, @selector(setObject:forKey:), r16, v8[0]);
    if ((0 + 1) < r13) goto label_0x457ac4;
    r18 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf0), 16);
    if (r18) goto label_0x457ac0;
    r19 = DYMsg(r12, @selector(synchronize));
    g_data_0x88bf0f = 0;
    r20 = DYins_HookGate_FlushDeferredModules(r19, &local_0xe0, (v29 - 0xf0));
    r21 = DKSettingsRegisterItemBlock(@"DYInsStyleEnabled", __global_block_0x45b758, &local_0xe0, (v29 - 0xf0));
    r22 = DKSettingsRegisterItemBlock(@"DYInsStyleBottomBlur", __global_block_0x45b744, &local_0xe0, (v29 - 0xf0));
    r23 = DKSettingsRegisterItemBlock(@"DYInsStyleTabBar", __global_block_0x45b6fc, &local_0xe0, (v29 - 0xf0));
    r24 = DKSettingsRegisterItemBlock(@"DYInsStyleTabBarHaptic", __global_block_0x45b6e8, &local_0xe0, (v29 - 0xf0));
    r25 = DKSettingsRegisterItemBlock(@"DYInsStyleTabBarScrollShrink", __global_block_0x45b6d4, &local_0xe0, (v29 - 0xf0));
    r26 = DKSettingsRegisterItemBlock(@"DYInsTabBarIdleShrinkSec", __global_block_0x45b68c, &local_0xe0, (v29 - 0xf0));
    r27 = DKSettingsRegisterItemBlock(@"DYInsTabBarIdleShrinkPos", __global_block_0x45b630, &local_0xe0, (v29 - 0xf0));
    r28 = DKSettingsRegisterItemBlock(@"DYInsTabBarIdleShrinkMode", __global_block_0x45b5d4, &local_0xe0, (v29 - 0xf0));
    r29 = DKSettingsRegisterItemBlock(@"DYInsTabBarIdleShrinkSize", __global_block_0x45b59c, &local_0xe0, (v29 - 0xf0));
    r30 = DKSettingsRegisterItemBlock(@"DYInsTabBarGlassStyle", __global_block_0x45b25c, &local_0xe0, (v29 - 0xf0));
    r31 = DKSettingsRegisterItemBlock(@"DYInsDuoDockIconStyle", __global_block_0x45b200, &local_0xe0, (v29 - 0xf0));
    r32 = DKSettingsRegisterItemBlock(@"DYInsDuoDockSide", __global_block_0x45b1a4, &local_0xe0, (v29 - 0xf0));
    r33 = DKSettingsRegisterItemBlock(@"DYInsDuoExtraBtnAction", __global_block_0x45b138, &local_0xe0, (v29 - 0xf0));
    r34 = DKSettingsRegisterItemBlock(@"DYInsDuoExtraBtnPosition", __global_block_0x45b0dc, &local_0xe0, (v29 - 0xf0));
    r35 = DKSettingsRegisterItemBlock(@"DYInsDuoExtraSearchBtn", __global_block_0x45b074, &local_0xe0, (v29 - 0xf0));
    r36 = DKSettingsRegisterItemBlock(@"DYInsDuoDockLiveAdjust", __global_block_0x45b010, &local_0xe0, (v29 - 0xf0));
    r37 = DKSettingsRegisterItemBlock(@"DYInsDuoDockOrder", __global_block_0x45afb0, &local_0xe0, (v29 - 0xf0));
    r38 = DKSettingsRegisterItemBlock(@"DYInsTabBarOrder", __global_block_0x45af50, &local_0xe0, (v29 - 0xf0));
    r39 = DKSettingsRegisterItemBlock(@"DYInsFauxGlassStyle", __global_block_0x45aef4, &local_0xe0, (v29 - 0xf0));
    r40 = DKSettingsRegisterItemBlock(@"DYInsTabBarBlurPercent", __global_block_0x45a5ac, &local_0xe0, (v29 - 0xf0));
    r41 = DKSettingsRegisterItemBlock(@"DYInsStyleHomeFeed", __global_block_0x45a44c, &local_0xe0, (v29 - 0xf0));
    r42 = DKSettingsRegisterItemBlock(@"DYInsStyleProfileUI", __global_block_0x45a2bc, &local_0xe0, (v29 - 0xf0));
    r43 = DKSettingsRegisterItemBlock(@"DYInsStyleOtherProfileUI", __global_block_0x45a0f8, &local_0xe0, (v29 - 0xf0));
    r44 = DKSettingsRegisterItemBlock(@"DYInsStyleProfileNoteBubble", __global_block_0x45a0e4, &local_0xe0, (v29 - 0xf0));
    r45 = DKSettingsRegisterItemBlock(@"DYInsStyleProfileIconTabs", __global_block_0x45a0d0, &local_0xe0, (v29 - 0xf0));
    r46 = DKSettingsRegisterItemBlock(@"DYInsStyleProfileTabStyle", __global_block_0x45a074, &local_0xe0, (v29 - 0xf0));
    r47 = DKSettingsRegisterItemBlock(@"DYInsStyleProfileMoreMenuStyle", __global_block_0x45a018, &local_0xe0, (v29 - 0xf0));
    r48 = DKSettingsRegisterItemBlock(@"DYInsStyleProfileStatsCount", __global_block_0x459fac, &local_0xe0, (v29 - 0xf0));
    r49 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x120, 4);

label_0x457dd8: ;
    if (0 == 4) goto label_0x457e5c;
    r50 = DYMsg(r49, @selector(objectAtIndexedSubscript:), 0);
    r51 = DYMsg(@[@"统计栏第 1 项", @"统计栏第 2 项", @"统计栏第 3 项", @"统计栏第 4 项"], @selector(objectAtIndexedSubscript:), 0);
    r52 = DKSettingsRegisterItemBlock(r50, &local_0xa0, 0);
    goto label_0x457dd8;
    r53 = DKSettingsRegisterItemBlock(@"DYInsStyleHomeTheme", __global_block_0x459f50, 0);
    r54 = DKSettingsRegisterItemBlock(@"DYInsStyleHomeLogoChevron", __global_block_0x459f3c, 0);
    r55 = DKSettingsRegisterItemBlock(@"DYInsStyleStartupTab", __global_block_0x459ed0, 0);
    r56 = DKSettingsRegisterItemBlock(@"DYInsStyleHomeLogoText", __global_block_0x459e74, 0);
    r57 = DKSettingsRegisterItemBlock(@"DYInsStyleCommentUI", __global_block_0x459e10, 0);
    r58 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedUI", __global_block_0x459ca0, 0);
    r59 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedNoticeUnderAuthor", __global_block_0x459c58, 0);
    r60 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedNoticeSimplify", __global_block_0x459be0, 0);
    r61 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedDateNextToFollow", __global_block_0x459b78, 0);
    r62 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedDateMode", __global_block_0x459b1c, 0);
    r63 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedDateCustomFmt", __global_block_0x4599b4, 0);
    r64 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedDatePosition", __global_block_0x459958, 0);
    r65 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedShowIP", __global_block_0x4598f0, 0);
    r66 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedShowCity", __global_block_0x4598dc, 0);
    r67 = DKSettingsRegisterItemBlock(@"DYInsStyleFeedHideRecommendTag", __global_block_0x4598c8, 0);
    r68 = DKSettingsRegisterItemBlock(@"DYInsStyleHomeDefaultSound", __global_block_0x45986c, 0);
    r69 = DKSettingsRegisterItemBlock(@"DYInsStyleRightBottomMusicMode", __global_block_0x459800, 0);
    r70 = DKSettingsRegisterItemBlock(@"DYInsStyleRightStackSpacing", __global_block_0x459584, 0);
    r71 = DKSettingsRegisterItemBlock(@"DYInsStyleRightStackAdjust", __global_block_0x45937c, 0);
    r72 = DKSettingsRegisterItemBlock(@"DYInsStyleInfoLiveAdjust", __global_block_0x459318, 0);
    r73 = DKSettingsRegisterItemBlock(@"DYInsStyleDoubleTapZoneEnabled", __global_block_0x4592bc, 0);
    r74 = DKSettingsRegisterItemBlock(@"DYInsStyleDoubleTapLeft", &local_0x78, 0);
    r75 = DKSettingsRegisterItemBlock(@"DYInsStyleDoubleTapRight", &local_0x50, 0);
    r76 = DKSettingsRegisterItemBlock(@"DYInsStyleDoubleTapTop", &local_0x28, 0);
    r77 = DKSettingsRegisterItemBlock(@"DYInsStyleDoubleTapBottom", &local_0x0, 0);
    r78 = DKSettingsRegisterItemBlock(@"DYInsConfirmFollow", __global_block_0x4592a8, 0);
    r79 = DKSettingsRegisterItemBlock(@"DYInsConfirmLike", __global_block_0x459294, 0);
    r80 = DKSettingsRegisterItemBlock(@"DYInsConfirmFavorite", __global_block_0x459280, 0);
    r81 = DKSettingsRegisterItemBlock(@"DYInsStylePlaybackToggle", __global_block_0x45926c, 0);
    r82 = DKSettingsRegisterItemBlock(@"DYInsStyleHideNativeLikeFX", __global_block_0x459258, 0);
    r83 = DKSettingsRegisterItemBlock(@"DYInsStyleRepostTapAction", __global_block_0x4591fc, 0);
    r84 = DKSettingsRegisterItemBlock(@"DYInsStyleRepostCount", __global_block_0x4591b0, 0);
    r85 = DKSettingsRegisterItemBlock(@"DYInsStyleStoryRing", __global_block_0x45919c, 0);
    r86 = DKSettingsRegisterItemBlock(@"DYInsStyleTopBar", __global_block_0x4590f0, 0);
    r87 = DKSettingsRegisterItemBlock(@"DYInsStyleTopBarAlwaysVisible", __global_block_0x45900c, 0);
    r88 = DKSettingsRegisterItemBlock(@"DYInsStyleTopBarHidePlus", __global_block_0x458fb4, 0);
    r89 = DKSettingsRegisterItemBlock(@"DYInsTopBarChannelGlass", __global_block_0x458f4c, 0);
    r90 = DKSettingsRegisterItemBlock(@"DYInsTopBarSideButtonsGlass", __global_block_0x458ee4, 0);
    r91 = DKSettingsRegisterItemBlock(@"DYInsTopBarGlassStyle", __global_block_0x458e88, 0);
    r92 = DKSettingsRegisterItemBlock(@"DYInsTopBarHideIndicator", __global_block_0x458e2c, 0);
    r93 = DKSettingsRegisterItemBlock(@"DYInsStyleTopBarReelsTitle", __global_block_0x458824, 0);
    r94 = DKSettingsRegisterItemBlock(@"DYInsStyleChatHideInputVoice", __global_block_0x4587c0, 0);
    r95 = DKSettingsRegisterItemBlock(@"DYInsStyleChatHideInputEmoji", __global_block_0x45875c, 0);
    r96 = DKSettingsRegisterItemBlock(@"DYInsStyleChatHideInputPlus", __global_block_0x4586f8, 0);
    r97 = DKSettingsRegisterItemBlock(@"DYInsStyleHideRightLike", __global_block_0x4586e4, 0);
    r98 = DKSettingsRegisterItemBlock(@"DYInsStyleHideRightComment", __global_block_0x4586d0, 0);
    r99 = DKSettingsRegisterItemBlock(@"DYInsStyleHideRightRepost", __global_block_0x4586bc, 0);
    r100 = DKSettingsRegisterItemBlock(@"DYInsStyleHideRightShare", __global_block_0x4586a8, 0);
    r101 = DKSettingsRegisterItemBlock(@"DYInsStyleHideRightFavorite", __global_block_0x458694, 0);
    r102 = DKSettingsRegisterItemBlock(@"DYInsStyleHideRightMore", __global_block_0x458638, 0);
    if (stack_chk_guard != &hook_or_fn_0x458590) goto label_0x4582ec;
    return;

label_0x4582ec: ;
    r103 = DYCallSDK(objc_sync_exit, &local_0x50);
    goto label_0x4582fc;
    r104 = __Unwind_Resume(r103);

label_0x457b00: ;
label_0x457b18: ;
label_0x457b2c: ;
label_0x457e5c: ;
label_0x4582d8: ;
label_0x4582fc: ;
    return;
}

// [0x4648c4..0x4648f4]
__attribute__((constructor)) static void DYins_Constructor_107_0x4648c4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4648dc;
    return;

label_0x4648dc: ;
    hook_or_fn_0x3751a8(@"tabbar", __global_block_0x469ee0);
    return;
}

// [0x4648f4..0x464df4] // Refs: AWEBaseRootNavigationController, AWEBaseTabBarController, AWECommentContainerViewController, AWEFakeTabBar
__attribute__((constructor)) static void DYins_Constructor_108_0x4648f4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x464918;
    return;

label_0x464918: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarController"));
    g_data_0x890600 = r2;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(viewDidLoad), &hook_or_fn_0x464df4, 0x890608);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(viewWillAppear:), &hook_or_fn_0x464e54, 0x890610);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(recoverColdLaunchButtons), &hook_or_fn_0x464eb4, 0x890618);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(viewDidAppear:), &hook_or_fn_0x464f1c, 0x890620);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x464fb8, 0x890628);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(setTabBarHidden:animated:), &hook_or_fn_0x465078, 0x890630);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(setTabBarHidden:), &hook_or_fn_0x46510c, 0x890638);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(updateTabBarHidden:withBusinessID:), &hook_or_fn_0x465188, 0x890640);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(updateTabBarAlpha:withBusinessID:animateDuration:), &hook_or_fn_0x4651f0, 0x890648);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseTabBarController"), DYCallSDK(objc_getClass, "AWENormalModeTabBarController"), @selector(updateTabBarAlpha:withBusinessID:animateDuration:), &hook_or_fn_0x4651f0);
    g_data_0x890650 = r3;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseTabBarController"), @selector(setNavigationTransitionFlag:), &hook_or_fn_0x465268, 0x890658);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseTabBarController"), @selector(setNavigationPopTransitionFlag:), &hook_or_fn_0x465390, 0x890660);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseTabBarController"), @selector(navigationControllerDidChangeViewControllerStack:isPop:), &hook_or_fn_0x4654b8, 0x890668);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), DYCallSDK(objc_getClass, "AWEBaseTabBarController"), @selector(navigationControllerDidChangeViewControllerStack:isPop:), &hook_or_fn_0x4654b8);
    g_data_0x890670 = r4;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(pushViewController:animated:), &hook_or_fn_0x465554, 0x890678);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(popViewControllerAnimated:), &hook_or_fn_0x46566c, 0x890680);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(popToRootViewControllerAnimated:), &hook_or_fn_0x465778, 0x890688);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(popToViewController:animated:), &hook_or_fn_0x465850, 0x890690);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(notifyViewControllerStackDidChangeForPop:), &hook_or_fn_0x46591c, 0x890698);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedRootViewController"), DYCallSDK(objc_getClass, "AWEBaseRootNavigationController"), @selector(notifyViewControllerStackDidChangeForPop:), &hook_or_fn_0x46591c);
    g_data_0x8906a0 = r5;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(transition_willStartTransitionWithGesture:context:), &hook_or_fn_0x4659b8, 0x8906a8);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(transition_didStartTransitionWithContext:), &hook_or_fn_0x465a8c, 0x8906b0);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(transition_didCancelPercentDrivenTransitionWithContext:), &hook_or_fn_0x465b40, 0x8906b8);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(transition_didPopDoneTransitionWithContext:), &hook_or_fn_0x465b7c, 0x8906c0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"), DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(transition_didPopDoneTransitionWithContext:), &hook_or_fn_0x465b7c);
    g_data_0x8906c8 = r6;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x465bb8, 0x8906d0);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x465bec, 0x8906d8);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x465c08, 0x8906e0);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x465c4c, 0x8906e8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBar"), DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x465c4c);
    g_data_0x8906f0 = r7;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(setHidden:), &hook_or_fn_0x465c84, 0x8906f8);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(setAlpha:), &hook_or_fn_0x465d24, 0x890700);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(setTransform:), &hook_or_fn_0x465dd0, 0x890708);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(setFrame:), &hook_or_fn_0x465e70, 0x890710);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(layoutSubviews), &hook_or_fn_0x465ee8, 0x890718);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(didMoveToWindow), &hook_or_fn_0x465f14, 0x890720);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(traitCollectionDidChange:), &hook_or_fn_0x465f4c, 0x890728);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFakeTabBar"), DYCallSDK(objc_getClass, "AWENormalModeTabBar"), @selector(traitCollectionDidChange:), &hook_or_fn_0x465f4c);
    g_data_0x890730 = r8;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFakeTabBar"), @selector(layoutSubviews), &hook_or_fn_0x465f90, 0x890738);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFakeTabBar"), @selector(didMoveToWindow), &hook_or_fn_0x465fbc, 0x890740);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), DYCallSDK(objc_getClass, "AWEFakeTabBar"), @selector(didMoveToWindow), &hook_or_fn_0x465fbc);
    g_data_0x890748 = r9;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), @selector(setStatus:), &hook_or_fn_0x466008, 0x890750);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarGeneralButton"), DYCallSDK(objc_getClass, "AWENormalModeTabBarButton"), @selector(setStatus:), &hook_or_fn_0x466008);
    g_data_0x890758 = r10;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarGeneralButton"), @selector(p_showBadgeWithStyle:count:text:config:), &hook_or_fn_0x466054, 0x890760);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarGeneralButton"), @selector(hideBadge), &hook_or_fn_0x4660b8, 0x890768);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarTextView"), DYCallSDK(objc_getClass, "AWENormalModeTabBarGeneralButton"), @selector(hideBadge), &hook_or_fn_0x4660b8);
    g_data_0x890770 = r11;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarTextView"), @selector(textColorChangedWithSelectedStatus:), &hook_or_fn_0x466110, 0x890778);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarTextView"), @selector(tabbarStatusDidChanged:animated:), &hook_or_fn_0x466140, 0x890780);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), DYCallSDK(objc_getClass, "AWENormalModeTabBarTextView"), @selector(tabbarStatusDidChanged:animated:), &hook_or_fn_0x466140);
    g_data_0x890788 = r12;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), @selector(layoutSubviews), &hook_or_fn_0x466170, 0x890790);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedTableViewController"), DYCallSDK(objc_getClass, "AWENormalModeTabBarBadgeContainerView"), @selector(layoutSubviews), &hook_or_fn_0x466170);
    g_data_0x890798 = r13;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(scrollViewDidEndDecelerating:), &hook_or_fn_0x4661bc, 0x8907a0);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(scrollViewDidEndScrollingAnimation:), &hook_or_fn_0x4661f4, 0x8907a8);
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(scrollViewDidEndDragging:willDecelerate:), &hook_or_fn_0x46622c, 0x8907b0);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIScrollView"), DYCallSDK(objc_getClass, "AWEFeedTableViewController"), @selector(scrollViewDidEndDragging:willDecelerate:), &hook_or_fn_0x46622c);
    g_data_0x8907b8 = r14;
    DYins_GatedHookMethod("DIInsTabBar", DYCallSDK(objc_getClass, "UIScrollView"), @selector(setContentOffset:), &hook_or_fn_0x4662b4);
    return;
}

// [0x4726fc..0x4727b0] // Keys: DYInsTopDropMenuAnimStyle, DYInsTopDropMenuCustomize, DYInsTopDropMenuDimBackground, DYInsTopDropMenuEnabled
__attribute__((constructor)) static void DYins_Constructor_109_0x4726fc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x472714;
    return;

label_0x472714: ;
    r2 = hook_or_fn_0x4727b0();
    if (!r2) goto label_0x472720;
    r3 = hook_or_fn_0x4727f4(r2);

label_0x472720: ;
    r4 = DKSettingsRegisterItemBlock(@"DYInsTopDropMenuEnabled", __global_block_0x472964);
    r5 = DKSettingsRegisterItemBlock(@"DYInsTopDropMenuGlassMode", __global_block_0x472948);
    r6 = DKSettingsRegisterItemBlock(@"DYInsTopDropMenuLayoutStyle", __global_block_0x47292c);
    r7 = DKSettingsRegisterItemBlock(@"DYInsTopDropMenuDimBackground", __global_block_0x472910);
    r8 = DKSettingsRegisterItemBlock(@"DYInsTopDropMenuRowSpacing", __global_block_0x4728dc);
    r9 = DKSettingsRegisterItemBlock(@"DYInsTopDropMenuAnimStyle", __global_block_0x4728c0);
    DKSettingsRegisterItemBlock(@"DYInsTopDropMenuCustomize", __global_block_0x47281c);
    return;
}

// [0x474898..0x474e58] // Keys: DYInsLiveExactCountDidUpdateNotification, DYInsLiveInRoomDuration, DYInsLiveInRoomDurationAttachMode, DYInsLivePrestreamDuration | Refs: AWELiveAudienceContainerController, AWELiveAudienceViewController, AWELiveFeedStatusLabel, AWELiveNewPreStreamViewController
__attribute__((constructor)) static void DYins_Constructor_110_0x474898(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4748bc;
    return;

label_0x4748bc: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELiveFeedStatusLabel"));
    g_data_0x8908d0 = r2;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveFeedStatusLabel"), @selector(layoutSubviews), &hook_or_fn_0x474e58, 0x8908d8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveFeedStatusLabel"), @selector(applyBreathBackgroundColor:), &hook_or_fn_0x474e94, 0x8908e0);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveFeedStatusLabel"), @selector(applyBreathBorderWidth:color:), &hook_or_fn_0x474efc, 0x8908e8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), DYCallSDK(objc_getClass, "AWELiveFeedStatusLabel"), @selector(applyBreathBorderWidth:color:), &hook_or_fn_0x474efc);
    g_data_0x8908f0 = r3;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(showDegradeBreathLayer), &hook_or_fn_0x474f6c, 0x8908f8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(p_startBreathGuideAnimation), &hook_or_fn_0x474fdc, 0x890900);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(p_animateBorderToStrongState), &hook_or_fn_0x475010, 0x890908);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(p_animateBorderToStrongStateForLayer:), &hook_or_fn_0x475044, 0x890910);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(layoutSubviews), &hook_or_fn_0x475078, 0x890918);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(updateLandscapeContainer:), &hook_or_fn_0x4750b4, 0x890920);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(updateLandscapeLayout), &hook_or_fn_0x475108, 0x890928);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(didMoveToWindow), &hook_or_fn_0x475144, 0x890930);
    r4 = DYCallSDK(sel_registerName, "dealloc", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), @selector(didMoveToWindow), &hook_or_fn_0x475144);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), r4, &hook_or_fn_0x4751a4, 0x890938);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), DYCallSDK(objc_getClass, "AWELivePrestreamGuideView"), r4, &hook_or_fn_0x4751a4);
    g_data_0x890940 = r5;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(prepareForReuse), &hook_or_fn_0x4751cc, 0x890948);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(configureWithModel:), &hook_or_fn_0x475218, 0x890950);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(setModel:), &hook_or_fn_0x475270, 0x890958);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(pageDidAppear:), &hook_or_fn_0x4752c8, 0x890960);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(viewDidAppear:), &hook_or_fn_0x475324, 0x890968);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(pageWillDisappear:), &hook_or_fn_0x47537c, 0x890970);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), DYCallSDK(objc_getClass, "AWELiveNewPreStreamViewController"), @selector(pageWillDisappear:), &hook_or_fn_0x47537c);
    g_data_0x890978 = r6;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(initWithRoomModel:), &hook_or_fn_0x4753e0, 0x890980);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(initWithRoomModel:config:), &hook_or_fn_0x47543c, 0x890988);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(initWithRoomModel:context:), &hook_or_fn_0x475498, 0x890990);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(initWithRoomModel:context:player:), &hook_or_fn_0x4754f4, 0x890998);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(setAudienceVC:), &hook_or_fn_0x475550, 0x8909a0);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(setRoomModel:), &hook_or_fn_0x475578, 0x8909a8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(createAudienceViewController:beginTime:), &hook_or_fn_0x4755a0, 0x8909b0);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(audienceControllerWithRoom:beginTime:), &hook_or_fn_0x4755f4, 0x8909b8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(updateWithRoomModel:config:), &hook_or_fn_0x475654, 0x8909c0);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(updateWithRoomModel:context:), &hook_or_fn_0x47567c, 0x8909c8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(updateWithRoomModel:context:player:), &hook_or_fn_0x4756a4, 0x8909d0);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(clearAudience), &hook_or_fn_0x4756cc, 0x8909d8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(prepareForReuse), &hook_or_fn_0x475730, 0x8909e0);
    r7 = DYCallSDK(sel_registerName, "dealloc", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), @selector(prepareForReuse), &hook_or_fn_0x475730);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), r7, &hook_or_fn_0x475794, 0x8909e8);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), DYCallSDK(objc_getClass, "AWELiveAudienceContainerController"), r7, &hook_or_fn_0x475794);
    g_data_0x8909f0 = r8;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), @selector(initWithRoomModel:), &hook_or_fn_0x4757f8, 0x8909f8);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), @selector(setRoomModel:), &hook_or_fn_0x475854, 0x890a00);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), @selector(setAudienceViewController:), &hook_or_fn_0x47587c, 0x890a08);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4758a4, 0x890a10);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4758cc, 0x890a18);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), DYCallSDK(objc_getClass, "AWELiveAudienceViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4758cc);
    g_data_0x890a20 = r9;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidLoad), &hook_or_fn_0x47598c, 0x890a28);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewWillAppear:), &hook_or_fn_0x4759c8, 0x890a30);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidAppear:), &hook_or_fn_0x475a04, 0x890a38);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x475a40, 0x890a40);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(didEnterRoom:), &hook_or_fn_0x475a7c, 0x890a48);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(didPreloadRoom:), &hook_or_fn_0x475ac4, 0x890a50);
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x475b0c, 0x890a58);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveUserSeqlistFragment"), DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x475b0c);
    g_data_0x890a60 = r10;
    DYins_GatedHookMethod("DILivePrestreamGlass", DYCallSDK(objc_getClass, "IESLiveUserSeqlistFragment"), @selector(refreshVerticalUserCount:horizontalUserCount:trueValue:), &hook_or_fn_0x475b34, 0x890a68);
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r13 = DYMsg(r11, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsLiveExactCountDidUpdateNotification", 0, r12, __global_block_0x4799f4);
    r14 = hook_or_fn_0x3751a8(@"live_prestream", __global_block_0x4799c8, @"DYInsLiveExactCountDidUpdateNotification", 0);
    r15 = DKSettingsRegisterItemBlock(@"DYInsLivePrestreamEnterGlass", __global_block_0x47996c, @"DYInsLiveExactCountDidUpdateNotification", 0);
    r16 = DKSettingsRegisterItemBlock(@"DYInsLivePrestreamViewerCount", __global_block_0x4798f8, @"DYInsLiveExactCountDidUpdateNotification", 0);
    r17 = DKSettingsRegisterItemBlock(@"DYInsLivePrestreamDuration", __global_block_0x47989c, @"DYInsLiveExactCountDidUpdateNotification", 0);
    r18 = DKSettingsRegisterItemBlock(@"DYInsLiveInRoomDuration", __global_block_0x479834, @"DYInsLiveExactCountDidUpdateNotification", 0);
    r19 = DKSettingsRegisterItemBlock(@"DYInsLiveInRoomDurationAttachMode", __global_block_0x4797d8, @"DYInsLiveExactCountDidUpdateNotification", 0);
    DKSettingsRegisterItemBlock(@"DYInsLivePrestreamHideLandscape", __global_block_0x475c04, v30, 0);
    return;
}

// [0x47c4dc..0x47c698] // Refs: NSArray, NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_111_0x47c4dc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x47c680;
    r2 = DYMsg(__global_block_0x47c6e4, @selector(copy));
    g_data_0x88ef70 = r2;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r4) goto label_0x47c5d4;

label_0x47c568: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x47c578;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), (*DYVal(v8))[0], 0, r7, __global_block_0x47c6c0);
    if ((0 + 1) < r4) goto label_0x47c56c;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r9) goto label_0x47c568;
    r10 = DYMsg(@[@"AWERelationFollowedNotification", @"AWERelationUnFollowedNotification"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r10) goto label_0x47c670;

label_0x47c604: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x47c614;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"AWERelationFollowedNotification", @"AWERelationUnFollowedNotification"]);
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r14 = DYMsg(r12, @selector(addObserverForName:object:queue:usingBlock:), (*DYVal(v8))[0], 0, r13, __global_block_0x47c69c);
    if ((0 + 1) < r10) goto label_0x47c608;
    r15 = DYMsg(@[@"AWERelationFollowedNotification", @"AWERelationUnFollowedNotification"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r15) goto label_0x47c604;
    r16 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x47c698, &local_0x0, &local_0x80);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x47c694;
    return;

label_0x47c694: ;

label_0x47c56c: ;
label_0x47c578: ;
label_0x47c5d4: ;
label_0x47c608: ;
label_0x47c614: ;
label_0x47c670: ;
label_0x47c680: ;
    return;
}

// [0x47cd38..0x47d014] // Refs: AFDSnackBar, AWECommentABTestSettings, AWECommentContainerViewController, AWECommentMiniEmoticonPanelView
__attribute__((constructor)) static void DYins_Constructor_112_0x47cd38(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x47cd5c;
    r2 = hook_or_fn_0x45a5f0(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x47cd64;

label_0x47cd5c: ;
    return;
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"));
    g_data_0x890a78 = r3;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x47d014, 0x890a80);
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d050, 0x890a88);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIView"), DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d050);
    g_data_0x890a90 = r4;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x47d08c, 0x890a98);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), DYCallSDK(objc_getClass, "UIView"), @selector(setBackgroundColor:), &hook_or_fn_0x47d08c);
    g_data_0x890aa0 = r5;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(layoutSubviews), &hook_or_fn_0x47d11c, 0x890aa8);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentPublishGuidanceView"), DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(layoutSubviews), &hook_or_fn_0x47d11c);
    g_data_0x890ab0 = r6;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWECommentPublishGuidanceView"), @selector(setBackgroundColor:), &hook_or_fn_0x47d160, 0x890ab8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESharePanelViewController"), DYCallSDK(objc_getClass, "AWECommentPublishGuidanceView"), @selector(setBackgroundColor:), &hook_or_fn_0x47d160);
    g_data_0x890ac0 = r7;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d1d0, 0x890ac8);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "DUXContentSheet"), DYCallSDK(objc_getClass, "AWESharePanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d1d0);
    g_data_0x890ad0 = r8;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "DUXContentSheet"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d298, 0x890ad8);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputViewController"), DYCallSDK(objc_getClass, "DUXContentSheet"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d298);
    g_data_0x890ae0 = r9;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d404, 0x890ae8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d404);
    g_data_0x890af0 = r10;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(layoutSubviews), &hook_or_fn_0x47d4d4, 0x890af8);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMPlusPanelView"), DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(layoutSubviews), &hook_or_fn_0x47d4d4);
    g_data_0x890b00 = r11;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEIMPlusPanelView"), @selector(layoutSubviews), &hook_or_fn_0x47d5e0, 0x890b08);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), DYCallSDK(objc_getClass, "AWEIMPlusPanelView"), @selector(layoutSubviews), &hook_or_fn_0x47d5e0);
    g_data_0x890b10 = r12;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d67c, 0x890b18);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedContentFilterContainerView"), DYCallSDK(objc_getClass, "AWEIMMessageBaseViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x47d67c);
    g_data_0x890b20 = r13;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEListenFeedContentFilterContainerView"), @selector(layoutSubviews), &hook_or_fn_0x47d79c, 0x890b28);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), DYCallSDK(objc_getClass, "AWEListenFeedContentFilterContainerView"), @selector(layoutSubviews), &hook_or_fn_0x47d79c);
    g_data_0x890b30 = r14;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), @selector(layoutSubviews), &hook_or_fn_0x47d828, 0x890b38);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDSnackBar"), DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), @selector(layoutSubviews), &hook_or_fn_0x47d828);
    g_data_0x890b40 = r15;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x47d8b0, 0x890b48);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x47d8b0);
    g_data_0x890b50 = r16;
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x47d928, 0x890b58);
    r17 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWECommentABTestSettings"), @selector(enableCommentRenderingOptimize:), @selector(layoutSubviews), &hook_or_fn_0x47d928);
    if (!(r17 & 1)) goto label_0x47cf80;
    r18 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWECommentABTestSettings"), @selector(enableCommentRenderingOptimize:), @selector(layoutSubviews), &hook_or_fn_0x47d928);
    r19 = DYCallSDK(class_getSuperclass, r18, @selector(enableCommentRenderingOptimize:), @selector(layoutSubviews), &hook_or_fn_0x47d928);
    DYins_GatedHookMethod("DILowSysGlass", r18, @selector(enableCommentRenderingOptimize:), &hook_or_fn_0x47d9a0, 0x890b60);

label_0x47cf80: ;
    r20 = DYMsg(DYCallSDK(NSClassFromString, @"AWECommentSearchViewController"), @selector(instancesRespondToSelector:), @selector(obtainPanelColor));
    if (!r20) goto label_0x47cfbc;
    r21 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentSearchViewController"), @selector(obtainPanelColor));
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWECommentSearchViewController"), @selector(obtainPanelColor), &hook_or_fn_0x47d9e8, 0x890b70);
    if (!DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedTopBarView")) goto label_0x47cfe0;
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedTopBarView"), DYCallSDK(objc_getClass, "AWECommentSearchViewController"), @selector(obtainPanelColor), &hook_or_fn_0x47d9e8);
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedTopBarView"), @selector(layoutSubviews), &hook_or_fn_0x47da34, 0x890b80);
    if (DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedCommentInputView")) goto label_0x47cff0;
    if (!DYCallSDK(objc_getClass, "AWEUGCKMPImpl.FullPageFeedKMPBottomBarView")) goto label_0x47cd5c;
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUGCKMPImpl.FullPageFeedKMPBottomBarView"), DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedTopBarView"), @selector(layoutSubviews), &hook_or_fn_0x47da34);
    DYins_GatedHookMethod("DILowSysGlass", DYCallSDK(objc_getClass, "AWEUGCKMPImpl.FullPageFeedKMPBottomBarView"), @selector(layoutSubviews), &hook_or_fn_0x47dab8);
    return;

label_0x47cd64: ;
label_0x47cfbc: ;
label_0x47cfe0: ;
label_0x47cff0: ;
    return;
}

// [0x47e7f8..0x47e9bc] // Keys: DYInsDisableNowPlayingInfo | Refs: AWEAwemeBackgroundPlayModule, AWEFeedBackgroundPlayManager, AWENowPlayingInfoCenter, MPNowPlayingInfoCenter
__attribute__((constructor)) static void DYins_Constructor_113_0x47e7f8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x47e81c;
    return;

label_0x47e81c: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeBackgroundPlayModule"));
    g_data_0x890ba0 = r2;
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEAwemeBackgroundPlayModule"), @selector(nowPlayingInfo), &hook_or_fn_0x47e9bc, 0x890ba8);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEAwemeBackgroundPlayModule"), @selector(refreshNowPlayingInfoIfNeeded), &hook_or_fn_0x47e9fc, 0x890bb0);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEAwemeBackgroundPlayModule"), @selector(updateNowPlayingInfoPlayback), &hook_or_fn_0x47ea30, 0x890bb8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), DYCallSDK(objc_getClass, "AWEAwemeBackgroundPlayModule"), @selector(updateNowPlayingInfoPlayback), &hook_or_fn_0x47ea30);
    g_data_0x890bc0 = r3;
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(nowPlayingInfo), &hook_or_fn_0x47ea64, 0x890bc8);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(setNowPlayingInfo:), &hook_or_fn_0x47eaa4, 0x890bd0);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(resetNowPlayingInfo:), &hook_or_fn_0x47eae0, 0x890bd8);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(refreshNowPlayingInfo), &hook_or_fn_0x47eb1c, 0x890be0);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(refreshNowPlayingInfoIsForce:), &hook_or_fn_0x47eb50, 0x890be8);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(updateNowPlayingInfoPlayback), &hook_or_fn_0x47eb94, 0x890bf0);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWENowPlayingInfoCenter"), DYCallSDK(objc_getClass, "AWEFeedBackgroundPlayManager"), @selector(updateNowPlayingInfoPlayback), &hook_or_fn_0x47eb94);
    g_data_0x890bf8 = r4;
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWENowPlayingInfoCenter"), @selector(becomePlayingPlayer:), &hook_or_fn_0x47ebc8, 0x890c00);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWENowPlayingInfoCenter"), @selector(setNowPlayingInfo:), &hook_or_fn_0x47ec04, 0x890c08);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "AWENowPlayingInfoCenter"), @selector(refreshNowPlayingInfo), &hook_or_fn_0x47ec40, 0x890c10);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "MPNowPlayingInfoCenter"), DYCallSDK(objc_getClass, "AWENowPlayingInfoCenter"), @selector(refreshNowPlayingInfo), &hook_or_fn_0x47ec40);
    g_data_0x890c18 = r5;
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "MPNowPlayingInfoCenter"), @selector(setNowPlayingInfo:), &hook_or_fn_0x47ec74, 0x890c20);
    DYins_GatedHookMethod("DINowPlayingBlocker", DYCallSDK(objc_getClass, "MPNowPlayingInfoCenter"), @selector(setPlaybackState:), &hook_or_fn_0x47ecac, 0x890c28);
    DKSettingsRegisterItemBlock(@"DYInsDisableNowPlayingInfo", __global_block_0x47ece0, @selector(setPlaybackState:), &hook_or_fn_0x47ecac);
    return;
}

// [0x47eea0..0x47eee4] // Keys: DYInsProfileCoverMetaMy, DYInsProfileCoverMetaOther
__attribute__((constructor)) static void DYins_Constructor_114_0x47eea0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x47eeb8;
    return;

label_0x47eeb8: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsProfileCoverMetaMy", __global_block_0x481cb0);
    DKSettingsRegisterItemBlock(@"DYInsProfileCoverMetaOther", __global_block_0x481c9c);
    return;
}

// [0x47eee4..0x47efa8] // Refs: UICollectionViewCell
__attribute__((constructor)) static void DYins_Constructor_115_0x47eee4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x47ef04;
    return;

label_0x47ef04: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UICollectionViewCell"));
    DYins_GatedHookMethod("DIProfileCoverMeta", DYCallSDK(objc_getClass, "UICollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x47efa8, 0x890c40);
    DYins_GatedHookMethod("DIProfileCoverMeta", DYCallSDK(objc_getClass, "UICollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x47f020, 0x890c48);
    DYins_GatedHookMethod("DIProfileCoverMeta", DYCallSDK(objc_getClass, "UICollectionViewCell"), @selector(setHidden:), &hook_or_fn_0x47f08c, 0x890c50);
    DYins_GatedHookMethod("DIProfileCoverMeta", DYCallSDK(objc_getClass, "UICollectionViewCell"), @selector(applyLayoutAttributes:), &hook_or_fn_0x47f0f4, 0x890c58);
    DYins_GatedHookMethod("DIProfileCoverMeta", DYCallSDK(objc_getClass, "UICollectionViewCell"), @selector(prepareForReuse), &hook_or_fn_0x47f138);
    return;
}

// [0x481cc4..0x481dd0] // Keys: DYInsHideStatusBarAlways, DYInsHideStatusBarOnClean | Refs: AFDPureModePageContainerViewController, AWEAwemeDetailTableViewController, AWEAwemeHotSpotTableViewController, AWEFeedRootViewController
__attribute__((constructor)) static void DYins_Constructor_116_0x481cc4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x481ce4;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedRootViewController"), arg1, arg2, arg3);
    g_data_0x890c98 = r2;
    DYins_GatedHookMethod("DIStatusBarHider", DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481dd0, 0x890ca0);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), DYCallSDK(objc_getClass, "AWEFeedRootViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481dd0);
    g_data_0x890ca8 = r3;
    DYins_GatedHookMethod("DIStatusBarHider", DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481e50, 0x890cb0);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), DYCallSDK(objc_getClass, "IESLiveAudienceViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481e50);
    g_data_0x890cb8 = r4;
    DYins_GatedHookMethod("DIStatusBarHider", DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481ed0, 0x890cc0);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEAwemeHotSpotTableViewController"), DYCallSDK(objc_getClass, "AWEAwemeDetailTableViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481ed0);
    g_data_0x890cc8 = r5;
    DYins_GatedHookMethod("DIStatusBarHider", DYCallSDK(objc_getClass, "AWEAwemeHotSpotTableViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481f50, 0x890cd0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFullPageFeedNewContainerViewController"), DYCallSDK(objc_getClass, "AWEAwemeHotSpotTableViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481f50);
    g_data_0x890cd8 = r6;
    DYins_GatedHookMethod("DIStatusBarHider", DYCallSDK(objc_getClass, "AWEFullPageFeedNewContainerViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481fd0, 0x890ce0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDPureModePageContainerViewController"), DYCallSDK(objc_getClass, "AWEFullPageFeedNewContainerViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x481fd0);
    g_data_0x890ce8 = r7;
    DYins_GatedHookMethod("DIStatusBarHider", DYCallSDK(objc_getClass, "AFDPureModePageContainerViewController"), @selector(prefersStatusBarHidden), &hook_or_fn_0x482050, 0x890cf0);
    r8 = DKSettingsRegisterItemBlock(@"DYInsHideStatusBarAlways", __global_block_0x482378, @selector(prefersStatusBarHidden), &hook_or_fn_0x482050);
    DKSettingsRegisterItemBlock(@"DYInsHideStatusBarOnClean", __global_block_0x4820d0, @selector(prefersStatusBarHidden), &hook_or_fn_0x482050);
    return;

label_0x481ce4: ;
    return;
}

// [0x482424..0x4824f4] // Keys: DYInsChatLiquidBubble, DYInsChatShareCardGlass, DYInsChatShareCardRadius, DYInsChatShareEmojiGlass
__attribute__((constructor)) static void DYins_Constructor_117_0x482424(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x48243c;
    return;

label_0x48243c: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsChatShareCardRadius", __global_block_0x48676c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsChatLiquidBubble", __global_block_0x486670);
    r4 = DKSettingsRegisterItemBlock(@"DYInsChatShareEmojiGlass", __global_block_0x486638);
    r5 = DKSettingsRegisterItemBlock(@"DYInsChatShareEmojiRadius", __global_block_0x48655c);
    r6 = DKSettingsRegisterItemBlock(@"DYInsChatShareLocationGlass", __global_block_0x486498);
    r7 = DKSettingsRegisterItemBlock(@"DYInsChatShareShootGlass", __global_block_0x4863d4);
    r8 = DKSettingsRegisterItemBlock(@"DYInsChatShareCardGlass", __global_block_0x4862f8);
    r9 = DKSettingsRegisterItemBlock(@"DYInsDanmakuIconGlass", __global_block_0x486234);
    DKSettingsRegisterItemBlock(@"DYInsRecommendTipGlass", __global_block_0x486170);
    return;
}

// [0x4824f4..0x482824] // Refs: AFDRecommendToFriendEntranceLabel, AWEIMCardBelowQuickEmoticonView, AWEIMGeneralAnchorView, AWEIMGestureView
__attribute__((constructor)) static void DYins_Constructor_118_0x4824f4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x482518;
    return;

label_0x482518: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"));
    g_data_0x890d68 = r2;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(layoutSubviews), &hook_or_fn_0x482824, 0x890d70);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(didMoveToWindow), &hook_or_fn_0x482850, 0x890d78);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(setGradientImage:), &hook_or_fn_0x48289c, 0x890d80);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(setImageView:), &hook_or_fn_0x4828d8, 0x890d88);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(setGradientHide:checkDiff:), &hook_or_fn_0x482914, 0x890d90);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(setBubbleViewHidden:), &hook_or_fn_0x482950, 0x890d98);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMReusableCommonCell"), DYCallSDK(objc_getClass, "AWEIMMessageBubbleGradientView"), @selector(setBubbleViewHidden:), &hook_or_fn_0x482950);
    g_data_0x890da0 = r3;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMReusableCommonCell"), @selector(prepareForReuse), &hook_or_fn_0x482994, 0x890da8);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMReusableCommonCell"), @selector(layoutSubviews), &hook_or_fn_0x482b10, 0x890db0);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMShareFeedCardView"), DYCallSDK(objc_getClass, "AWEIMReusableCommonCell"), @selector(layoutSubviews), &hook_or_fn_0x482b10);
    g_data_0x890db8 = r4;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMShareFeedCardView"), @selector(layoutSubviews), &hook_or_fn_0x482d90, 0x890dc0);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMShareFeedCardView"), @selector(didMoveToWindow), &hook_or_fn_0x482dd8, 0x890dc8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), DYCallSDK(objc_getClass, "AWEIMShareFeedCardView"), @selector(didMoveToWindow), &hook_or_fn_0x482dd8);
    g_data_0x890dd0 = r5;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(layoutSubviews), &hook_or_fn_0x482e40, 0x890dd8);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(didMoveToWindow), &hook_or_fn_0x482e6c, 0x890de0);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(setBackgroundColor:), &hook_or_fn_0x482eb8, 0x890de8);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), DYCallSDK(objc_getClass, "AWEPlayDanmakuInputContainView"), @selector(setBackgroundColor:), &hook_or_fn_0x482eb8);
    g_data_0x890df0 = r6;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(layoutSubviews), &hook_or_fn_0x482f60, 0x890df8);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(didMoveToWindow), &hook_or_fn_0x482f88, 0x890e00);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(configWithModel:), &hook_or_fn_0x482fd0, 0x890e08);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(updateBGImageViewWithModel:), &hook_or_fn_0x482ff8, 0x890e10);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(setBackgroundColor:), &hook_or_fn_0x483020, 0x890e18);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMCardBelowQuickEmoticonView"), DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(setBackgroundColor:), &hook_or_fn_0x483020);
    g_data_0x890e20 = r7;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMCardBelowQuickEmoticonView"), @selector(layoutSubviews), &hook_or_fn_0x4830c8, 0x890e28);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMCardBelowQuickEmoticonView"), @selector(didMoveToWindow), &hook_or_fn_0x4830f0, 0x890e30);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMCardBelowQuickEmoticonView"), @selector(renderWithModel:), &hook_or_fn_0x483138, 0x890e38);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMCardBelowQuickEmoticonView"), @selector(setBackgroundColor:), &hook_or_fn_0x483160, 0x890e40);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMGeneralAnchorView"), DYCallSDK(objc_getClass, "AWEIMCardBelowQuickEmoticonView"), @selector(setBackgroundColor:), &hook_or_fn_0x483160);
    g_data_0x890e48 = r8;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGeneralAnchorView"), @selector(layoutSubviews), &hook_or_fn_0x483208, 0x890e50);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGeneralAnchorView"), @selector(didMoveToWindow), &hook_or_fn_0x483234, 0x890e58);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGeneralAnchorView"), @selector(didAddSubview:), &hook_or_fn_0x483280, 0x890e60);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGeneralAnchorView"), @selector(setBackgroundColor:), &hook_or_fn_0x483304, 0x890e68);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMHighlightControl"), DYCallSDK(objc_getClass, "AWEIMGeneralAnchorView"), @selector(setBackgroundColor:), &hook_or_fn_0x483304);
    g_data_0x890e70 = r9;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMHighlightControl"), @selector(setBackgroundColor:), &hook_or_fn_0x4833ac, 0x890e78);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMHighlightControl"), @selector(layoutSubviews), &hook_or_fn_0x483490, 0x890e80);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMGestureView"), DYCallSDK(objc_getClass, "AWEIMHighlightControl"), @selector(layoutSubviews), &hook_or_fn_0x483490);
    g_data_0x890e88 = r10;
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGestureView"), @selector(layoutSubviews), &hook_or_fn_0x48351c, 0x890e90);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGestureView"), @selector(didMoveToWindow), &hook_or_fn_0x4835e0, 0x890e98);
    DYins_GatedHookMethod("DITgChatUI", DYCallSDK(objc_getClass, "AWEIMGestureView"), @selector(setBackgroundColor:), &hook_or_fn_0x4836bc);
    return;
}

// [0x486834..0x486b70] // Keys: DYInsFriendRemoveRecommendCard | Refs: NSArray
__attribute__((constructor)) static void DYins_Constructor_119_0x486834(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x100, local_0x118, local_0x130, local_0x148, local_0x160, local_0x40, local_0x8, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x486b58;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x160, 3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x148, 3);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x130, 3);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x118, 3);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x100, 3);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 8);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r11) goto label_0x486b3c;

label_0x486aac: ;
    if ((*DYVal(v8)) == g_data_0x7d0208) goto label_0x486abc;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r15 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 2);
    r16 = DKSettingsRegisterItemBlock(r13, &local_0x8, 2);
    if ((0 + 1) < r11) goto label_0x486ab0;
    r17 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r17) goto label_0x486aac;
    r18 = DKSettingsRegisterItemBlock(@"DYInsFriendRemoveRecommendCard", __global_block_0x486bd8, &local_0x40, &local_0x80);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x486b6c;
    return;

label_0x486b6c: ;

label_0x486ab0: ;
label_0x486abc: ;
label_0x486b3c: ;
label_0x486b58: ;
    return;
}

// [0x4aa480..0x4aaa94] // Keys: DYInsDuoDockAutoCollapse, DYInsDuoHideControlsMaster, DYInsXStyleActionGlass, DYInsXStyleActionIconPreset | Refs: AWECommentContainerViewController, AWEElementStackView, AWEFeedAnchorContainerView, AWEPlayInteractionViewController
__attribute__((constructor)) static void DYins_Constructor_120_0x4aa480(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x0, local_0x30, local_0x70;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4aaa80;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4aa4b0;
    r3 = hook_or_fn_0x45a55c(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4aa670;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEElementStackView"), arg1, arg2, arg3);
    g_data_0x890ee8 = r4;
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(setTransform:), &hook_or_fn_0x4aaa94, 0x890ef0);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(layoutSubviews), &hook_or_fn_0x4aab34, 0x890ef8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedAnchorContainerView"), DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(layoutSubviews), &hook_or_fn_0x4aab34);
    g_data_0x890f00 = r5;
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEFeedAnchorContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x4aad94, 0x890f08);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEFeedAnchorContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4aaed4, 0x890f10);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), DYCallSDK(objc_getClass, "AWEFeedAnchorContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4aaed4);
    g_data_0x890f18 = r6;
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4ab024, 0x890f20);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4ab060, 0x890f28);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(setModel:), &hook_or_fn_0x4ab09c, 0x890f30);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UINavigationController"), DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(setModel:), &hook_or_fn_0x4ab09c);
    g_data_0x890f38 = r7;
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "UINavigationController"), @selector(pushViewController:animated:), &hook_or_fn_0x4ab100, 0x890f40);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "UINavigationController"), @selector(popViewControllerAnimated:), &hook_or_fn_0x4ab130, 0x890f48);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "UINavigationController"), @selector(popToRootViewControllerAnimated:), &hook_or_fn_0x4ab19c, 0x890f50);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "UINavigationController"), @selector(setViewControllers:animated:), &hook_or_fn_0x4ab204, 0x890f58);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIViewController"), DYCallSDK(objc_getClass, "UINavigationController"), @selector(setViewControllers:animated:), &hook_or_fn_0x4ab204);
    g_data_0x890f60 = r8;
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "UIViewController"), @selector(presentViewController:animated:completion:), &hook_or_fn_0x4ab234, 0x890f68);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "UIViewController"), @selector(dismissViewControllerAnimated:completion:), &hook_or_fn_0x4ab264, 0x890f70);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"), DYCallSDK(objc_getClass, "UIViewController"), @selector(dismissViewControllerAnimated:completion:), &hook_or_fn_0x4ab264);
    g_data_0x890f78 = r9;
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x4ab2a0, 0x890f80);
    DYins_GatedHookMethod("DIXStyle", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x4ab2d0, 0x890f88);

label_0x4aa670: ;
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r12 = DYMsg(r10, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidEnterBackgroundNotification), 0, r11, __global_block_0x4acb64);
    r13 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r14 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r15 = DYMsg(r13, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, r14, __global_block_0x4acb40);
    r16 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r17 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r18 = DYMsg(r16, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r17, __global_block_0x4acb20);
    r19 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r20 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r21 = DYMsg(r19, @selector(addObserverForName:object:queue:usingBlock:), @"DIInsCleanScreenDidChangeNotification", 0, r20, __global_block_0x4acaf8);
    r22 = DKSettingsRegisterItemBlock(@"DYInsXStyleEnabled", __global_block_0x4ac980, @"DIInsCleanScreenDidChangeNotification", 0);
    r23 = DKSettingsRegisterItemBlock(@"DYInsXStyleAvatarStoryRing", __global_block_0x4ac928, @"DIInsCleanScreenDidChangeNotification", 0);
    r24 = DKSettingsRegisterItemBlock(@"DYInsXStyleCustomVerifiedIcon", __global_block_0x4ac814, @"DIInsCleanScreenDidChangeNotification", 0);
    r25 = DKSettingsRegisterItemBlock(@"DYInsXStyleHideHandle", __global_block_0x4ac5d0, @"DIInsCleanScreenDidChangeNotification", 0);
    r26 = DKSettingsRegisterItemBlock(@"DYInsXStyleActionGlass", __global_block_0x4ac574, @"DIInsCleanScreenDidChangeNotification", 0);
    r27 = DKSettingsRegisterItemBlock(@"DYInsXStyleActionIconPreset", __global_block_0x4ac518, @"DIInsCleanScreenDidChangeNotification", 0);
    r28 = DKSettingsRegisterItemBlock(@"DYInsXStyleCustomActionIcons", __global_block_0x4abce0, @"DIInsCleanScreenDidChangeNotification", 0);
    r29 = DKSettingsRegisterItemBlock(@"DYInsXStyleActionOrder", __global_block_0x4abb30, @"DIInsCleanScreenDidChangeNotification", 0);
    r30 = DKSettingsRegisterItemBlock(@"DYInsXStyleLiveAdjust", __global_block_0x4ab8d0, @"DIInsCleanScreenDidChangeNotification", 0);
    r31 = DKSettingsRegisterItemBlock(@"DYInsXStyleMusicDiscPos", __global_block_0x4ab874, @"DIInsCleanScreenDidChangeNotification", 0);
    r32 = DKSettingsRegisterItemBlock(@"DYInsDuoDockAutoCollapse", __global_block_0x4ab844, @"DIInsCleanScreenDidChangeNotification", 0);
    r33 = DKSettingsRegisterItemBlock(@"DYInsXStyleHideActionComment", __global_block_0x4ab438, @"DIInsCleanScreenDidChangeNotification", 0);
    r34 = DKSettingsRegisterItemBlock(@"DYInsDuoHideControlsMaster", __global_block_0x4ab3d0, @"DIInsCleanScreenDidChangeNotification", 0);
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 2);
    r36 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 2);
    r37 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 2);
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 2);
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 2);
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 5);
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r41) goto label_0x4aaa78;

label_0x4aaa08: ;
    if ((*DYVal(v8)) == g_data_0x7d03a8) goto label_0x4aaa18;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x4aaa18: ;
    r43 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r44 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r45 = DKSettingsRegisterItemBlock(r43, &local_0x0, 1);
    if ((0 + 1) < r41) goto label_0x4aaa0c;
    r46 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r46) goto label_0x4aaa08;
    if (stack_chk_guard != v8) goto label_0x4aaa90;
    return;

label_0x4aaa90: ;

label_0x4aa4b0: ;
label_0x4aaa0c: ;
label_0x4aaa78: ;
label_0x4aaa80: ;
    return;
}

// [0x4ad6cc..0x4ad6fc] // Keys: DYInsNumberUnitStyle
__attribute__((constructor)) static void DYins_Constructor_121_0x4ad6cc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ad6e4;
    return;

label_0x4ad6e4: ;
    DKSettingsRegisterItemBlock(@"DYInsNumberUnitStyle", __global_block_0x4ae524);
    return;
}

// [0x4ad6fc..0x4ad768] // Refs: UILabel
__attribute__((constructor)) static void DYins_Constructor_122_0x4ad6fc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ad71c;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UILabel"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DINumberUnitStyle", DYCallSDK(objc_getClass, "UILabel"), @selector(setText:), &hook_or_fn_0x4ad768, 0x890fc0);
    DYins_GatedHookMethod("DINumberUnitStyle", DYCallSDK(objc_getClass, "UILabel"), @selector(setAttributedText:), &hook_or_fn_0x4ad884);
    return;

label_0x4ad71c: ;
    return;
}

// [0x4ae5b8..0x4ae670] // Keys: DYInsTouchVisualizerEnabled, DYInsTouchVisualizerImage | Refs: NSNotificationCenter, NSOperationQueue
__attribute__((constructor)) static void DYins_Constructor_123_0x4ae5b8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ae5d8;
    return;

label_0x4ae5d8: ;
    r2 = hook_or_fn_0x4ae670();
    if (g_data_0x88bf43 != 1) goto label_0x4ae5e8;
    r3 = hook_or_fn_0x4ae774(r2);

label_0x4ae5e8: ;
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r6 = DYMsg(r4, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIScreenCapturedDidChangeNotification), 0, r5, __global_block_0x4ae980);
    r7 = DKSettingsRegisterItemBlock(@"DYInsTouchVisualizerEnabled", __global_block_0x4ae908, DYVal(UIScreenCapturedDidChangeNotification), 0);
    DKSettingsRegisterItemBlock(@"DYInsTouchVisualizerImage", __global_block_0x4ae79c, DYVal(UIScreenCapturedDidChangeNotification), 0);
    return;
}

// [0x4af48c..0x4af4c0] // Keys: DYInsMediaSaveGlass
__attribute__((constructor)) static void DYins_Constructor_124_0x4af48c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4af4a4;
    return;

label_0x4af4a4: ;
    r2 = hook_or_fn_0x4af4c0();
    DKSettingsRegisterItemBlock(@"DYInsMediaSaveGlass", __global_block_0x4af594);
    return;
}

// [0x4af6e4..0x4af7c0] // Refs: AWEBaseElementView, AWEElementStackView
__attribute__((constructor)) static void DYins_Constructor_125_0x4af6e4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4af704;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEElementStackView"), arg1, arg2, arg3);
    g_data_0x891010 = r2;
    DYins_GatedHookMethod("DIElementStackEntry", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(setAlpha:), &hook_or_fn_0x4af7c0, 0x891018);
    DYins_GatedHookMethod("DIElementStackEntry", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(setFrame:), &hook_or_fn_0x4af838, 0x891020);
    DYins_GatedHookMethod("DIElementStackEntry", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(setHidden:), &hook_or_fn_0x4af90c, 0x891028);
    DYins_GatedHookMethod("DIElementStackEntry", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(didMoveToWindow), &hook_or_fn_0x4af98c, 0x891030);
    DYins_GatedHookMethod("DIElementStackEntry", DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(layoutSubviews), &hook_or_fn_0x4af9d8, 0x891038);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseElementView"), DYCallSDK(objc_getClass, "AWEElementStackView"), @selector(layoutSubviews), &hook_or_fn_0x4af9d8);
    g_data_0x891040 = r3;
    DYins_GatedHookMethod("DIElementStackEntry", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(didAddSubview:), &hook_or_fn_0x4afcc8);
    return;

label_0x4af704: ;
    return;
}

// [0x4c1be4..0x4c1c64] // Keys: DYInsAuthorDebugMenu, DYInsSettingsCustomName, DYInsSettingsHeroBio, DYInsSettingsHeroDouyinID
__attribute__((constructor)) static void DYins_Constructor_126_0x4c1be4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4c1bfc;
    return;

label_0x4c1bfc: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsSettingsCustomName", __global_block_0x4c2f94);
    r3 = DKSettingsRegisterItemBlock(@"DYInsSettingsHeroNickname", __global_block_0x4c2f2c);
    r4 = DKSettingsRegisterItemBlock(@"DYInsSettingsHeroDouyinID", __global_block_0x4c2ec4);
    r5 = DKSettingsRegisterItemBlock(@"DYInsSettingsHeroBio", __global_block_0x4c28ac);
    DKSettingsRegisterItemBlock(@"DYInsAuthorDebugMenu", __global_block_0x4c271c);
    return;
}

// [0x4c1c64..0x4c1d0c] // Refs: AWESettingsTableViewCell, AWESettingsViewModel
__attribute__((constructor)) static void DYins_Constructor_127_0x4c1c64(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4c1c80;
    return;

label_0x4c1c80: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESettingsTableViewCell"));
    g_data_0x891078 = r2;
    r3 = hook_or_fn_0x4c1e54(DYCallSDK(objc_getClass, "AWESettingsTableViewCell"), @selector(updateSubviewsAfterLayout), &hook_or_fn_0x4c1d0c, 0x891080);
    r4 = hook_or_fn_0x4c1e54(DYCallSDK(objc_getClass, "AWESettingsTableViewCell"), @selector(updateSubviewsColor), &hook_or_fn_0x4c1ed4, 0x891088);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESettingsViewModel"), @selector(updateSubviewsColor), &hook_or_fn_0x4c1ed4, 0x891088);
    g_data_0x891090 = r5;
    hook_or_fn_0x4c1e54(DYCallSDK(objc_getClass, "AWESettingsViewModel"), @selector(sectionDataArray), &hook_or_fn_0x4c2004, 0x891098);
    return;
}

// [0x4cccc8..0x4ccdac] // Refs: AWEFamiliarNavView, AWEFamiliarSkylightBubbleView, AWEFamiliarSkylightViewController
__attribute__((constructor)) static void DYins_Constructor_128_0x4cccc8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ccce8;
    return;

label_0x4ccce8: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFamiliarNavView"));
    g_data_0x8910f8 = r2;
    DYins_GatedHookMethod("DKFriendCleanTopBar", DYCallSDK(objc_getClass, "AWEFamiliarNavView"), @selector(layoutSubviews), &hook_or_fn_0x4ccdac, 0x891100);
    DYins_GatedHookMethod("DKFriendCleanTopBar", DYCallSDK(objc_getClass, "AWEFamiliarNavView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4ccde0, 0x891108);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFamiliarSkylightBubbleView"), DYCallSDK(objc_getClass, "AWEFamiliarNavView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4ccde0);
    g_data_0x891110 = r3;
    DYins_GatedHookMethod("DKFriendCleanTopBar", DYCallSDK(objc_getClass, "AWEFamiliarSkylightBubbleView"), @selector(setHidden:), &hook_or_fn_0x4ccec0, 0x891118);
    DYins_GatedHookMethod("DKFriendCleanTopBar", DYCallSDK(objc_getClass, "AWEFamiliarSkylightBubbleView"), @selector(layoutSubviews), &hook_or_fn_0x4ccf3c, 0x891120);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFamiliarSkylightViewController"), DYCallSDK(objc_getClass, "AWEFamiliarSkylightBubbleView"), @selector(layoutSubviews), &hook_or_fn_0x4ccf3c);
    g_data_0x891128 = r4;
    DYins_GatedHookMethod("DKFriendCleanTopBar", DYCallSDK(objc_getClass, "AWEFamiliarSkylightViewController"), @selector(enableOpenWithEnterMethod:), &hook_or_fn_0x4ccf74);
    return;
}

// [0x4cd218..0x4cd2a8] // Refs: AWEFamiliarFeedPreloadResponse, AWEFamiliarFeedResponseModel
__attribute__((constructor)) static void DYins_Constructor_129_0x4cd218(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd238;
    return;

label_0x4cd238: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFamiliarFeedResponseModel"));
    g_data_0x891138 = r2;
    DYins_GatedHookMethod("DKFriendRecommendCardFilter", DYCallSDK(objc_getClass, "AWEFamiliarFeedResponseModel"), @selector(cardList), &hook_or_fn_0x4cd2a8, 0x891140);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFamiliarFeedPreloadResponse"), DYCallSDK(objc_getClass, "AWEFamiliarFeedResponseModel"), @selector(cardList), &hook_or_fn_0x4cd2a8);
    g_data_0x891148 = r3;
    DYins_GatedHookMethod("DKFriendRecommendCardFilter", DYCallSDK(objc_getClass, "AWEFamiliarFeedPreloadResponse"), @selector(cardList), &hook_or_fn_0x4cd2e8);
    return;
}

// [0x4cd4b8..0x4cd640] // Refs: AWEIMEmoticonFixedTab, AWEIMEmoticonPanelBoxComponent, AWEIMEmoticonPanelBoxView, AWEIMEmoticonTabCollectionViewCell
__attribute__((constructor)) static void DYins_Constructor_130_0x4cd4b8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4cd638;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891158 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891160 = r3;
    r4 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToWeakObjectsMapTable));
    g_data_0x891168 = r4;
    r5 = hook_or_fn_0x02b0e4(g_data_0x891168, arg1, arg2, arg3);
    if (!r5) goto label_0x4cd638;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonTabCollectionViewCell"), arg1, arg2, arg3);
    g_data_0x891170 = r6;
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonTabCollectionViewCell"), @selector(__refreshSelectedUI), &hook_or_fn_0x4cd640, 0x891178);
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonTabCollectionViewCell"), @selector(setHighlighted:), &hook_or_fn_0x4cd668, 0x891180);
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonTabCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4cd690, 0x891188);
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonTabCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4cd6b8, 0x891190);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxComponent"), DYCallSDK(objc_getClass, "AWEIMEmoticonTabCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4cd6b8);
    g_data_0x891198 = r7;
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxComponent"), @selector(verticalAlignmentCenter:boxView:), &hook_or_fn_0x4cd6e0, 0x8911a0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonFixedTab"), DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxComponent"), @selector(verticalAlignmentCenter:boxView:), &hook_or_fn_0x4cd6e0);
    g_data_0x8911a8 = r8;
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonFixedTab"), @selector(verticalAlignmentCenter:), &hook_or_fn_0x4cd738, 0x8911b0);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), DYCallSDK(objc_getClass, "AWEIMEmoticonFixedTab"), @selector(verticalAlignmentCenter:), &hook_or_fn_0x4cd738);
    g_data_0x8911b8 = r9;
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(layoutSubviews), &hook_or_fn_0x4cd794, 0x8911c0);
    DYins_GatedHookMethod("DKChatEmojiTabGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(didMoveToWindow), &hook_or_fn_0x4cd7c0);
    return;

label_0x4cd638: ;
    return;
}

// [0x4ce128..0x4ce29c] // Keys: DYInsDoubleTapOpenComment | Refs: AFDStoryPlayInteractionViewController, AWEPlayInteractionViewController, UIViewController
__attribute__((constructor)) static void DYins_Constructor_131_0x4ce128(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0xc;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4ce294;
    r2 = DKSettingsRegisterItemBlock(@"DYInsDoubleTapOpenComment", __global_block_0x4cf120, arg2, arg3);
    r3 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(isSubclassOfClass:), r3);
    if (!r4) goto label_0x4ce294;
    r5 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(performCommentAction), "v", arg3);
    if (!r5) goto label_0x4ce294;
    r6 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), "v@@", arg3);
    if (!r6) goto label_0x4ce1c4;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), "v@@", arg3);
    DYins_GatedHookMethod("DKDoubleTapComment", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x4ce368, 0x891210);

label_0x4ce1c4: ;
    r8 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), "v@");
    if (!r8) goto label_0x4ce200;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), "v@");
    DYins_GatedHookMethod("DKDoubleTapComment", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(onVideoPlayerViewDoubleClicked:), &hook_or_fn_0x4ce410, 0x891220);

label_0x4ce200: ;
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AFDStoryPlayInteractionViewController"), @selector(isSubclassOfClass:), NSClassFromString(@"AWEPlayInteractionViewController"));
    if (!r10) goto label_0x4ce294;
    r11 = DYCallSDK(class_copyMethodList, DYCallSDK(NSClassFromString, @"AFDStoryPlayInteractionViewController"), &local_0xc, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));

label_0x4ce228: ;
    if (0 >= 0) goto label_0x4ce290;
    r12 = DYCallSDK(method_getName, r11[0]);
    if (r12 != @selector(onPlayer:didDoubleClick:)) goto label_0x4ce228;
    r13 = DYCallSDK(free, r11);
    r14 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), "v@@");
    if (!r14) goto label_0x4ce294;
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), "v@@");
    DYins_GatedHookMethod("DKDoubleTapComment", DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x4ce480);
    return;
    r16 = DYCallSDK(free, DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), DYCallSDK(objc_getClass, "AFDStoryPlayInteractionViewController"), @selector(onPlayer:didDoubleClick:), &hook_or_fn_0x4ce480);

label_0x4ce294: ;
    return;

label_0x4ce290: ;
    return;
}

// [0x4cf190..0x4cf1e4] // Refs: AWEBaseElementView
__attribute__((constructor)) static void DYins_Constructor_132_0x4cf190(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cf1ac;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEBaseElementView"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKElementRowHiding", DYCallSDK(objc_getClass, "AWEBaseElementView"), @selector(setHidden:), &hook_or_fn_0x4cf1e4);
    return;

label_0x4cf1ac: ;
    return;
}

// [0x4cf5f4..0x4cf624] // Keys: DYInsFollowButtonDisplayMode
__attribute__((constructor)) static void DYins_Constructor_133_0x4cf5f4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cf60c;
    return;

label_0x4cf60c: ;
    DKSettingsRegisterItemBlock(@"DYInsFollowButtonDisplayMode", __global_block_0x4cf76c);
    return;
}

// [0x4cf624..0x4cf678] // Refs: AWEPlayInteractionFollowPromptView
__attribute__((constructor)) static void DYins_Constructor_134_0x4cf624(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cf640;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionFollowPromptView"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKHideFollowButton", DYCallSDK(objc_getClass, "AWEPlayInteractionFollowPromptView"), @selector(layoutSubviews), &hook_or_fn_0x4cf678);
    return;

label_0x4cf640: ;
    return;
}

// [0x4d1410..0x4d1454] // Keys: DYInsDescriptionAlpha, DYInsDescriptionScale
__attribute__((constructor)) static void DYins_Constructor_135_0x4d1410(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4d1428;
    return;

label_0x4d1428: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsDescriptionAlpha", __global_block_0x4d1518);
    DKSettingsRegisterItemBlock(@"DYInsDescriptionScale", __global_block_0x4d1454);
    return;
}

// [0x4d1b8c..0x4d1bd0] // Keys: DYInsLongPressCopyDescription, DYInsLongPressCopyNickname
__attribute__((constructor)) static void DYins_Constructor_136_0x4d1b8c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4d1ba4;
    return;

label_0x4d1ba4: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsLongPressCopyNickname", __global_block_0x4d1bec);
    DKSettingsRegisterItemBlock(@"DYInsLongPressCopyDescription", __global_block_0x4d1bd0);
    return;
}

// [0x4d1c08..0x4d1d24] // Refs: AWEListenFeedOptimizedInteractionViewController, AWEListenFeedPlayControlView, UIView, UIViewController
__attribute__((constructor)) static void DYins_Constructor_137_0x4d1c08(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d1d1c;
    g_data_0x8912d8 = DYCallSDK(NSClassFromString, @"AWEListenFeedPlayControlView");
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWEListenFeedOptimizedInteractionViewController"), @selector(isSubclassOfClass:), r2);
    if (!r3) goto label_0x4d1d1c;
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYMsg(g_data_0x8912d8, @selector(isSubclassOfClass:), r4);
    if (!r5) goto label_0x4d1d1c;
    r6 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWEListenFeedOptimizedInteractionViewController"), @selector(handleDoubleTap:), "v@", arg3);
    if (!r6) goto label_0x4d1d1c;
    r7 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWEListenFeedOptimizedInteractionViewController"), @selector(model), "@", arg3);
    if (!r7) goto label_0x4d1d1c;
    r8 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWEListenFeedOptimizedInteractionViewController"), @selector(controlView), "@", arg3);
    if (!r8) goto label_0x4d1d1c;
    r9 = hook_or_fn_0x4ce29c(g_data_0x8912d8, @selector(delegate), "@", arg3);
    if (!r9) goto label_0x4d1d1c;
    r10 = hook_or_fn_0x4ce29c(g_data_0x8912d8, @selector(commentButtonClicked:), "v@", arg3);
    if (!r10) goto label_0x4d1d1c;
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedOptimizedInteractionViewController"), @selector(commentButtonClicked:), "v@", arg3);
    DYins_GatedHookMethod("DKListenFeedDoubleTapComment", DYCallSDK(objc_getClass, "AWEListenFeedOptimizedInteractionViewController"), @selector(handleDoubleTap:), &hook_or_fn_0x4d1d24);
    return;

label_0x4d1d1c: ;
    return;
}

// [0x4d1f44..0x4d20d8] // Refs: AWERelatedVideoDetailVideoInteractView, AWERelatedVideoDetailVideoViewController, AWERelatedVideoVideoPlayerViewController, UIView
__attribute__((constructor)) static void DYins_Constructor_138_0x4d1f44(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d20d0;
    g_data_0x8912f0 = DYCallSDK(NSClassFromString, @"AWERelatedVideoDetailVideoViewController");
    g_data_0x8912f8 = DYCallSDK(NSClassFromString, @"AWERelatedVideoDetailVideoInteractView");
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYMsg(g_data_0x8912f0, @selector(isSubclassOfClass:), r2);
    if (!r3) goto label_0x4d20d0;
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYMsg(g_data_0x8912f8, @selector(isSubclassOfClass:), r4);
    if (!r5) goto label_0x4d20d0;
    r6 = hook_or_fn_0x4ce29c(g_data_0x8912f0, @selector(awemeModel), "@", arg3);
    if (!r6) goto label_0x4d20d0;
    r7 = hook_or_fn_0x4ce29c(g_data_0x8912f8, @selector(awemeModel), "@", arg3);
    if (!r7) goto label_0x4d20d0;
    r8 = hook_or_fn_0x4ce29c(g_data_0x8912f8, @selector(commentActionBlock), "@", arg3);
    if (!r8) goto label_0x4d20d0;
    r9 = hook_or_fn_0x4ce29c(g_data_0x8912f8, @selector(onCommentButtonClicked), "v", arg3);
    if (!r9) goto label_0x4d20d0;
    r10 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"AWERelatedVideoVideoPlayerViewController"), @selector(isSubclassOfClass:), r10);
    if (!r11) goto label_0x4d2080;
    r12 = hook_or_fn_0x4ce29c(DYCallSDK(NSClassFromString, @"AWERelatedVideoVideoPlayerViewController"), @selector(handleDoubleTap:), "v@", arg3);
    if (!r12) goto label_0x4d2080;
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWERelatedVideoVideoPlayerViewController"), @selector(handleDoubleTap:), "v@", arg3);
    DYins_GatedHookMethod("DKRelatedVideoDoubleTapComment", DYCallSDK(objc_getClass, "AWERelatedVideoVideoPlayerViewController"), @selector(handleDoubleTap:), &hook_or_fn_0x4d20d8, 0x891300);

label_0x4d2080: ;
    r14 = hook_or_fn_0x4ce29c(g_data_0x8912f8, @selector(handleVideoDoubleTapped), "v");
    if (!r14) goto label_0x4d20d0;
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWERelatedVideoDetailVideoInteractView"), @selector(handleVideoDoubleTapped), "v");
    DYins_GatedHookMethod("DKRelatedVideoDoubleTapComment", DYCallSDK(objc_getClass, "AWERelatedVideoDetailVideoInteractView"), @selector(handleVideoDoubleTapped), &hook_or_fn_0x4d2148);
    return;

label_0x4d20d0: ;
    return;
}

// [0x4d26e8..0x4d27b4] // Refs: AWEListenFeedPlayControlView, AWEListenFeedSideLabelProgressViewV2, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_139_0x4d26e8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d27ac;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891320 = r2;
    r3 = hook_or_fn_0x02b0e4(g_data_0x891320, arg1, arg2, arg3);
    if (!r3) goto label_0x4d27ac;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedPlayControlView"), arg1, arg2, arg3);
    g_data_0x891328 = r4;
    DYins_GatedHookMethod("DKListenGlassControl", DYCallSDK(objc_getClass, "AWEListenFeedPlayControlView"), @selector(layoutSubviews), &hook_or_fn_0x4d27b4, 0x891330);
    DYins_GatedHookMethod("DKListenGlassControl", DYCallSDK(objc_getClass, "AWEListenFeedPlayControlView"), @selector(updateTextSpeedButton:), &hook_or_fn_0x4d27e4, 0x891338);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), DYCallSDK(objc_getClass, "AWEListenFeedPlayControlView"), @selector(updateTextSpeedButton:), &hook_or_fn_0x4d27e4);
    g_data_0x891340 = r5;
    DYins_GatedHookMethod("DKListenGlassControl", DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), @selector(updateCurrentTime:totalTime:), &hook_or_fn_0x4d281c);
    return;

label_0x4d27ac: ;
    return;
}

// [0x4d3dc4..0x4d40ac] // Keys: DYInsChatUnreadTipGlass | Refs: AWEIMAnchorBubbleView, AWEIMAnchorNavigationComponent, AWEIMAssetListCollectionViewCell, AWEIMBottomNewMessageTipsImageView
__attribute__((constructor)) static void DYins_Constructor_140_0x4d3dc4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d40a4;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891350 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891358 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891360 = r4;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891368 = r5;
    r6 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891370 = r6;
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891378 = r7;
    r8 = DKSettingsRegisterItemBlock(@"DYInsChatUnreadTipGlass", __global_block_0x4d5190, arg2, arg3);
    r9 = hook_or_fn_0x02b0e4(r8, __global_block_0x4d5190, arg2, arg3);
    if (!r9) goto label_0x4d40a4;
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMInputActionBarEntryItemCollectionViewCell"), __global_block_0x4d5190, arg2, arg3);
    g_data_0x891380 = r10;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMInputActionBarEntryItemCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4d40ac, 0x891388);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMInputActionBarEntryItemCollectionViewCell"), @selector(setHighlighted:), &hook_or_fn_0x4d40d4, 0x891390);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMInputActionBarEntryItemCollectionViewCell"), @selector(refreshStyle), &hook_or_fn_0x4d40fc, 0x891398);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMInputActionBarEntryItemCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4d4124, 0x8913a0);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMQuickPhotoPickerView"), DYCallSDK(objc_getClass, "AWEIMInputActionBarEntryItemCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4d4124);
    g_data_0x8913a8 = r11;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMQuickPhotoPickerView"), @selector(layoutSubviews), &hook_or_fn_0x4d414c, 0x8913b0);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMQuickPhotoPickerView"), @selector(refreshBackgroundColorWhileHasBackground:), &hook_or_fn_0x4d4174, 0x8913b8);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMQuickPhotoPickerView"), @selector(didMoveToWindow), &hook_or_fn_0x4d419c, 0x8913c0);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMAssetListCollectionViewCell"), DYCallSDK(objc_getClass, "AWEIMQuickPhotoPickerView"), @selector(didMoveToWindow), &hook_or_fn_0x4d419c);
    g_data_0x8913c8 = r12;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAssetListCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4d41c4, 0x8913d0);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAssetListCollectionViewCell"), @selector(prepareForReuse), &hook_or_fn_0x4d4234, 0x8913d8);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAssetListCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4d42a0, 0x8913e0);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMPhotoAddMoreCollectionViewCell"), DYCallSDK(objc_getClass, "AWEIMAssetListCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4d42a0);
    g_data_0x8913e8 = r13;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMPhotoAddMoreCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4d42cc, 0x8913f0);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMPhotoAddMoreCollectionViewCell"), @selector(addBlurView), &hook_or_fn_0x4d42f4, 0x8913f8);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMPhotoAddMoreCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4d431c, 0x891400);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), DYCallSDK(objc_getClass, "AWEIMPhotoAddMoreCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4d431c);
    g_data_0x891408 = r14;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), @selector(layoutSubviews), &hook_or_fn_0x4d4344, 0x891410);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), @selector(didMoveToWindow), &hook_or_fn_0x4d436c, 0x891418);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), @selector(setBackgroundColor:), &hook_or_fn_0x4d4394, 0x891420);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMAnchorNavigationComponent"), DYCallSDK(objc_getClass, "AWEIMBottomNewMessageTipsImageView"), @selector(setBackgroundColor:), &hook_or_fn_0x4d4394);
    g_data_0x891428 = r15;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAnchorNavigationComponent"), @selector(containerRightPadding), &hook_or_fn_0x4d43bc, 0x891430);
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMAnchorBubbleView"), DYCallSDK(objc_getClass, "AWEIMAnchorNavigationComponent"), @selector(containerRightPadding), &hook_or_fn_0x4d43bc);
    g_data_0x891438 = r16;
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAnchorBubbleView"), @selector(layoutSubviews), &hook_or_fn_0x4d4498, 0x891440);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAnchorBubbleView"), @selector(didMoveToWindow), &hook_or_fn_0x4d44c0, 0x891448);
    DYins_GatedHookMethod("DKChatFloatingGlass", DYCallSDK(objc_getClass, "AWEIMAnchorBubbleView"), @selector(setFillColor:), &hook_or_fn_0x4d44e8);
    return;

label_0x4d40a4: ;
    return;
}

// [0x4d54cc..0x4d556c] // Refs: AWEListenFeedFilterListViewController, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_141_0x4d54cc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d5564;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891458 = r2;
    r3 = hook_or_fn_0x02b0e4(g_data_0x891458, arg1, arg2, arg3);
    if (!r3) goto label_0x4d5564;
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedFilterListViewController"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKListenGlassFilterList", DYCallSDK(objc_getClass, "AWEListenFeedFilterListViewController"), @selector(customLayoutCollectionView:), &hook_or_fn_0x4d556c, 0x891468);
    DYins_GatedHookMethod("DKListenGlassFilterList", DYCallSDK(objc_getClass, "AWEListenFeedFilterListViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d56e8);
    return;

label_0x4d5564: ;
    return;
}

// [0x4d5dd0..0x4d5f04] // Keys: DYInsListenFeedGlass | Refs: AWEListenFeedContentFilterContainerView, AWEListenFeedViewController, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_142_0x4d5dd0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d5efc;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891478 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891480 = r3;
    r4 = DKSettingsRegisterItemBlock(@"DYInsListenFeedGlass", __global_block_0x4d6494, arg2, arg3);
    r5 = hook_or_fn_0x02b0e4(r4, __global_block_0x4d6494, arg2, arg3);
    if (!r5) goto label_0x4d5efc;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedViewController"), __global_block_0x4d6494, arg2, arg3);
    g_data_0x891488 = r6;
    DYins_GatedHookMethod("DKListenGlassPage", DYCallSDK(objc_getClass, "AWEListenFeedViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d5f04, 0x891490);
    DYins_GatedHookMethod("DKListenGlassPage", DYCallSDK(objc_getClass, "AWEListenFeedViewController"), @selector(prepareFilterViewShow:), &hook_or_fn_0x4d5f34, 0x891498);
    DYins_GatedHookMethod("DKListenGlassPage", DYCallSDK(objc_getClass, "AWEListenFeedViewController"), @selector(realShowFilterView:), &hook_or_fn_0x4d5fa0, 0x8914a0);
    DYins_GatedHookMethod("DKListenGlassPage", DYCallSDK(objc_getClass, "AWEListenFeedViewController"), @selector(finishFilterViewShow:), &hook_or_fn_0x4d6020, 0x8914a8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedContentFilterContainerView"), DYCallSDK(objc_getClass, "AWEListenFeedViewController"), @selector(finishFilterViewShow:), &hook_or_fn_0x4d6020);
    g_data_0x8914b0 = r7;
    DYins_GatedHookMethod("DKListenGlassPage", DYCallSDK(objc_getClass, "AWEListenFeedContentFilterContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4d6064, 0x8914b8);
    DYins_GatedHookMethod("DKListenGlassPage", DYCallSDK(objc_getClass, "AWEListenFeedContentFilterContainerView"), @selector(updateByModelArray:context:), &hook_or_fn_0x4d6098);
    return;

label_0x4d5efc: ;
    return;
}

// [0x4d67a8..0x4d68a0] // Refs: AWEListenFeedExtendCoverCollectionViewCell, AWEListenFeedPlayerElement, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_143_0x4d67a8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d6898;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8914c8 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8914d0 = r3;
    r4 = hook_or_fn_0x02b0e4(g_data_0x8914d0, arg1, arg2, arg3);
    if (!r4) goto label_0x4d6898;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedPlayerElement"), arg1, arg2, arg3);
    g_data_0x8914d8 = r5;
    DYins_GatedHookMethod("DKListenGlassPlayer", DYCallSDK(objc_getClass, "AWEListenFeedPlayerElement"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d68a0, 0x8914e0);
    DYins_GatedHookMethod("DKListenGlassPlayer", DYCallSDK(objc_getClass, "AWEListenFeedPlayerElement"), @selector(showContentFilterView:), &hook_or_fn_0x4d68d0, 0x8914e8);
    DYins_GatedHookMethod("DKListenGlassPlayer", DYCallSDK(objc_getClass, "AWEListenFeedPlayerElement"), @selector(isContentFilterShowing), &hook_or_fn_0x4d6908, 0x8914f0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedExtendCoverCollectionViewCell"), DYCallSDK(objc_getClass, "AWEListenFeedPlayerElement"), @selector(isContentFilterShowing), &hook_or_fn_0x4d6908);
    g_data_0x8914f8 = r6;
    DYins_GatedHookMethod("DKListenGlassPlayer", DYCallSDK(objc_getClass, "AWEListenFeedExtendCoverCollectionViewCell"), @selector(layoutSubviews), &hook_or_fn_0x4d6940);
    return;

label_0x4d6898: ;
    return;
}

// [0x4d6e64..0x4d6ec8] // Refs: AWEListenFeedValueAdjustPopupView
__attribute__((constructor)) static void DYins_Constructor_144_0x4d6e64(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d6ec0;
    r2 = hook_or_fn_0x02b0e4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4d6ec0;
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListenFeedValueAdjustPopupView"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKListenGlassPopup", DYCallSDK(objc_getClass, "AWEListenFeedValueAdjustPopupView"), @selector(layoutSubviews), &hook_or_fn_0x4d6ec8);
    return;

label_0x4d6ec0: ;
    return;
}

// [0x4d75a0..0x4d77f4] // Keys: DYInsFeedMenuGlass | Refs: AWEDanmakuSettingsPanelConfig, AWEDanmakuSettingsPanelView, AWEDanmakuSettingsPanelViewController, AWELongPressPanelSettingCell
__attribute__((constructor)) static void DYins_Constructor_145_0x4d75a0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4d77ec;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891518 = r2;
    r3 = DKSettingsRegisterItemBlock(@"DYInsFeedMenuGlass", __global_block_0x4d9930, arg2, arg3);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), __global_block_0x4d9930, arg2, arg3);
    g_data_0x891520 = r4;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewWillAppear:), &hook_or_fn_0x4d77f4, 0x891528);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4d781c, 0x891530);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d7844, 0x891538);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), DYCallSDK(objc_getClass, "AWEVideoLongPressPanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d7844);
    g_data_0x891540 = r5;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewWillAppear:), &hook_or_fn_0x4d786c, 0x891548);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4d7894, 0x891550);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d78bc, 0x891558);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelViewController"), DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d78bc);
    g_data_0x891560 = r6;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelViewController"), @selector(viewWillAppear:), &hook_or_fn_0x4d78e4, 0x891568);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d790c, 0x891570);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelView"), DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4d790c);
    g_data_0x891578 = r7;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelView"), @selector(initWithDanmakuScene:config:delegate:), &hook_or_fn_0x4d7934, 0x891580);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelView"), @selector(setSectionCornerRadiusAndLines:forRowAtIndexPath:), &hook_or_fn_0x4d799c, 0x891588);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelConfig"), DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelView"), @selector(setSectionCornerRadiusAndLines:forRowAtIndexPath:), &hook_or_fn_0x4d799c);
    g_data_0x891590 = r8;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelConfig"), @selector(themeColorType), &hook_or_fn_0x4d7a08, 0x891598);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), DYCallSDK(objc_getClass, "AWEDanmakuSettingsPanelConfig"), @selector(themeColorType), &hook_or_fn_0x4d7a08);
    g_data_0x8915a0 = r9;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), @selector(sectionBackgroundColorForHighlighted:), &hook_or_fn_0x4d7a70, 0x8915a8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIVisualEffectView"), DYCallSDK(objc_getClass, "AWELongPressPanelSettingCell"), @selector(sectionBackgroundColorForHighlighted:), &hook_or_fn_0x4d7a70);
    g_data_0x8915b0 = r10;
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "UIVisualEffectView"), @selector(setEffect:), &hook_or_fn_0x4d7b10, 0x8915b8);
    r11 = DYMsg(objc_getClass("UIView"), @selector(instancesRespondToSelector:), @selector(awe_preferDarkTheme));
    if (!r11) goto label_0x4d77ec;
    r12 = DYMsg(objc_getClass("UIView"), @selector(instancesRespondToSelector:), @selector(awe_cancelPreferredTheme));
    if (!r12) goto label_0x4d77ec;
    r13 = DYMsg(objc_getClass("UIView"), @selector(instancesRespondToSelector:), @selector(awe_hasPreferredTheme));
    if (!r13) goto label_0x4d77ec;
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIView"), DYCallSDK(objc_getClass, "UIVisualEffectView"), @selector(awe_hasPreferredTheme), &hook_or_fn_0x4d7b10);
    DYins_GatedHookMethod("DKFeedMenuGlass", DYCallSDK(objc_getClass, "UIView"), @selector(awe_preferDarkTheme), &hook_or_fn_0x4d7bc0);
    return;

label_0x4d77ec: ;
    return;
}

// [0x4da1cc..0x4da320] // Keys: DYInsMediaSaveChatSticker | Refs: AWEIMCustomMenuComponent, AWEIMCustomMenuComponentContext
__attribute__((constructor)) static void DYins_Constructor_146_0x4da1cc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v1, v2, v3, v4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4da1f0;
    return;

label_0x4da1f0: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveChatSticker", __global_block_0x4dabdc);
    r3 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMCustomMenuComponent"), @selector(p_showMenuWithContext:), "v@");
    if (!r3) goto label_0x4da290;
    r4 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMCustomMenuComponentContext"), @selector(setMenuItemList:), "v@");
    if (!r4) goto label_0x4da290;
    r5 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMCustomMenuComponentContext"), @selector(cell), "@");
    if (!r5) goto label_0x4da290;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMCustomMenuComponent"), @selector(cell), "@");
    goto label_0x4da308;

label_0x4da290: ;
    r7 = hook_or_fn_0x4e50c4(DYCallSDK(objc_getClass, "AWEIMCustomMenuComponent"), @selector(msg_showMenuForBubbleFrameInScreen:tapLocationInScreen:menuItemList:menuPanelOptions:moreEmoticon:onCell:extra:), "v{{@QB@@");
    if (!r7) goto label_0x4da30c;
    r8 = hook_or_fn_0x4e50c4(DYCallSDK(objc_getClass, "AWEIMCustomMenuComponent"), @selector(msg_showMenuForBubbleFrameInScreen:highLocationInScreen:lowLocationInScreen:tryHighLocationFirst:menuItemList:menuPanelOptions:onCell:extra:), "v{{{B@Q@@");
    if (!r8) goto label_0x4da30c;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMCustomMenuComponent"), @selector(msg_showMenuForBubbleFrameInScreen:highLocationInScreen:lowLocationInScreen:tryHighLocationFirst:menuItemList:menuPanelOptions:onCell:extra:), "v{{{B@Q@@");
    DYins_GatedHookMethod("DKChatStickerSave", DYCallSDK(objc_getClass, "AWEIMCustomMenuComponent"), @selector(msg_showMenuForBubbleFrameInScreen:tapLocationInScreen:menuItemList:menuPanelOptions:moreEmoticon:onCell:extra:), &hook_or_fn_0x4da3a4, 0x8915f8);

label_0x4da308: ;
    DYins_GatedHookMethod(v0, v1, v2, v3, v4);

label_0x4da30c: ;
    hook_or_fn_0x4e4338();
    return;
}

// [0x4dabf8..0x4dae30] // Keys: DYInsCommentImageNoWatermark, DYInsCommentLivePhotoNoWatermark, DYInsMediaSaveComment | Refs: AWECommentImageModel, AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement, AWECommentMediaDownloadConfigLivePhoto
__attribute__((constructor)) static void DYins_Constructor_147_0x4dabf8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4dac1c;
    return;

label_0x4dac1c: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveComment", __global_block_0x4dbb7c);
    r3 = DKSettingsRegisterItemBlock(@"DYInsCommentImageNoWatermark", __global_block_0x4dbb68);
    r4 = DKSettingsRegisterItemBlock(@"DYInsCommentLivePhotoNoWatermark", __global_block_0x4dbb54);
    r5 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement"), @selector(elementShouldShow), "B");
    if (!r5) goto label_0x4dacec;
    r6 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement"), @selector(elementTapped), "v");
    if (!r6) goto label_0x4dacec;
    r7 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement"), @selector(commentPageContext), "@");
    if (!r7) goto label_0x4dacec;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement"), @selector(commentPageContext), "@");
    DYins_GatedHookMethod("DKCommentMediaSave", DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement"), @selector(elementShouldShow), &hook_or_fn_0x4dae30, 0x891610);
    DYins_GatedHookMethod("DKCommentMediaSave", DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSaveImageElement"), @selector(elementTapped), &hook_or_fn_0x4daee8, 0x891608);

label_0x4dacec: ;
    r9 = hook_or_fn_0x4e4338();
    r10 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentImageModel"), @selector(downloadUrl), "@");
    if (!r10) goto label_0x4dad5c;
    r11 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentImageModel"), @selector(originUrl), "@");
    if (!r11) goto label_0x4dad5c;
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentImageModel"), @selector(originUrl), "@");
    DYins_GatedHookMethod("DKCommentMediaSave", DYCallSDK(objc_getClass, "AWECommentImageModel"), @selector(downloadUrl), &hook_or_fn_0x4db8b8, 0x891620);

label_0x4dad5c: ;
    r13 = hook_or_fn_0x4e4338();
    r14 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentMediaDownloadConfigLivePhoto"), @selector(needClientWaterMark), "B");
    if (!r14) goto label_0x4dae1c;
    r15 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentMediaDownloadConfigLivePhoto"), @selector(needClientEndWaterMark), "B");
    if (!r15) goto label_0x4dae1c;
    r16 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentMediaDownloadConfigLivePhoto"), @selector(watermarkConfig), "@");
    if (!r16) goto label_0x4dae1c;
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentMediaDownloadConfigLivePhoto"), @selector(watermarkConfig), "@");
    DYins_GatedHookMethod("DKCommentMediaSave", DYCallSDK(objc_getClass, "AWECommentMediaDownloadConfigLivePhoto"), @selector(needClientWaterMark), &hook_or_fn_0x4db928, 0x891638);
    DYins_GatedHookMethod("DKCommentMediaSave", DYCallSDK(objc_getClass, "AWECommentMediaDownloadConfigLivePhoto"), @selector(needClientEndWaterMark), &hook_or_fn_0x4db968, 0x891640);
    DYins_GatedHookMethod("DKCommentMediaSave", DYCallSDK(objc_getClass, "AWECommentMediaDownloadConfigLivePhoto"), @selector(watermarkConfig), &hook_or_fn_0x4db9a0, 0x891630);

label_0x4dae1c: ;
    hook_or_fn_0x4e4338(v30);
    return;
}

// [0x4ddd44..0x4dde70] // Keys: DYInsMediaSaveCommentSticker | Refs: AWECommentPanelListSwiftImpl.CommentNewCell, UIMenuController
__attribute__((constructor)) static void DYins_Constructor_148_0x4ddd44(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4dde58;
    r2 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveCommentSticker", __global_block_0x4de258, arg2, arg3);
    r3 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentNewCell"), @selector(canPerformAction:withSender:), "B:@", arg3);
    if (!r3) goto label_0x4dde50;
    r4 = DYMsg(objc_getClass("UIMenuController"), @selector(class));
    r5 = hook_or_fn_0x4e50c4(r4, @selector(setMenuItems:), "v@", arg3);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentNewCell"), @selector(setMenuItems:), "v@", arg3);
    DYins_GatedHookMethod("DKCommentStickerSave", DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentNewCell"), @selector(canPerformAction:withSender:), &hook_or_fn_0x4dde70, 0x891650);
    DYins_GatedAddMethod("DKCommentStickerSave", DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentNewCell"), @selector(dk_saveCommentSticker:), &hook_or_fn_0x4dde98, &local_0x8);
    if (!r5) goto label_0x4dde50;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIMenuController"), DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentNewCell"), @selector(dk_saveCommentSticker:), &hook_or_fn_0x4dde98);
    DYins_GatedHookMethod("DKCommentStickerSave", DYCallSDK(objc_getClass, "UIMenuController"), @selector(setMenuItems:), &hook_or_fn_0x4de0fc, 0x891660);

label_0x4dde50: ;
    r8 = hook_or_fn_0x4e4338();
    r9 = hook_or_fn_0x4e4338(r8);
    if (stack_chk_guard != v8) goto label_0x4dde6c;
    return;

label_0x4dde6c: ;

label_0x4dde58: ;
    return;
}

// [0x4de328..0x4de480] // Refs: AWEIMEmoticonPreviewV2
__attribute__((constructor)) static void DYins_Constructor_149_0x4de328(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4de468;
    r2 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMEmoticonPreviewV2"), @selector(p_setupOptionButtonsIfNeededWithModel:), "v@", arg3);
    if (!r2) goto label_0x4de464;
    r3 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMEmoticonPreviewV2"), @selector(resetButtonsAndColor), "v", arg3);
    if (!r3) goto label_0x4de464;
    r4 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMEmoticonPreviewV2"), @selector(didTapDeleteFromCustom:), "v@", arg3);
    if (!r4) goto label_0x4de464;
    r5 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMEmoticonPreviewV2"), @selector(container), "@", arg3);
    if (!r5) goto label_0x4de464;
    r6 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMEmoticonPreviewV2"), @selector(model), "@", arg3);
    if (!r6) goto label_0x4de464;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPreviewV2"), @selector(model), "@", arg3);
    DYins_GatedHookMethod("DKEmoticonPreviewSave", DYCallSDK(objc_getClass, "AWEIMEmoticonPreviewV2"), @selector(p_setupOptionButtonsIfNeededWithModel:), &hook_or_fn_0x4de480, 0x891678);
    DYins_GatedHookMethod("DKEmoticonPreviewSave", DYCallSDK(objc_getClass, "AWEIMEmoticonPreviewV2"), @selector(resetButtonsAndColor), &hook_or_fn_0x4de4b4, 0x891680);
    DYins_GatedHookMethod("DKEmoticonPreviewSave", DYCallSDK(objc_getClass, "AWEIMEmoticonPreviewV2"), @selector(didTapDeleteFromCustom:), &hook_or_fn_0x4de4e4, 0x891670);
    DYins_GatedAddMethod("DKEmoticonPreviewSave", DYCallSDK(objc_getClass, "AWEIMEmoticonPreviewV2"), @selector(dk_previewSave:), &hook_or_fn_0x4de518, &local_0x8);

label_0x4de464: ;
    r8 = hook_or_fn_0x4e4338();
    if (stack_chk_guard != v8) goto label_0x4de47c;
    return;

label_0x4de47c: ;

label_0x4de468: ;
    return;
}

// [0x4df314..0x4df46c] // Keys: DYInsFeedMenuHidePage, DYInsMediaSaveAllImages, DYInsMediaSaveCover, DYInsMediaSaveCurrentImage | Refs: AWELongPressPanelBaseViewModel, AWELongPressPanelTableViewController, AWEModernLongPressPanelTableViewController
__attribute__((constructor)) static void DYins_Constructor_150_0x4df314(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4df334;
    return;

label_0x4df334: ;
    r2 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveVideo", __global_block_0x4e0bf8);
    r3 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveCurrentImage", __global_block_0x4e0bdc);
    r4 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveAllImages", __global_block_0x4e0bc8);
    r5 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveCover", __global_block_0x4e0bb4);
    r6 = DKSettingsRegisterItemBlock(@"DYInsFeedMenuHidePage", __global_block_0x4e0980);
    r7 = DKSettingsRegisterItemBlock(@"DYInsMediaSaveMusic", __global_block_0x4e096c);
    r8 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWELongPressPanelTableViewController"), @selector(dataArray), "@");
    if (!r8) goto label_0x4df408;
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelBaseViewModel")) goto label_0x4df408;
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELongPressPanelTableViewController"), @selector(dataArray), "@");
    DYins_GatedHookMethod("DKFeedLongPressSave", DYCallSDK(objc_getClass, "AWELongPressPanelTableViewController"), @selector(dataArray), &hook_or_fn_0x4df46c, 0x891690);

label_0x4df408: ;
    r10 = hook_or_fn_0x4e4338();
    r11 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEModernLongPressPanelTableViewController"), @selector(dataArray), "@");
    if (!r11) goto label_0x4df45c;
    r12 = DYMsg(DYCallSDK(NSClassFromString, @"AWEModernLongPressPanelTableViewController"), @selector(isSubclassOfClass:), NSClassFromString(@"AWELongPressPanelTableViewController"));
    if ((r12 & 1)) goto label_0x4df45c;
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(dataArray), DYCallSDK(NSClassFromString, @"AWELongPressPanelTableViewController"));
    DYins_GatedHookMethod("DKFeedLongPressSave", DYCallSDK(objc_getClass, "AWEModernLongPressPanelTableViewController"), @selector(dataArray), &hook_or_fn_0x4df4cc, 0x8916a0);

label_0x4df45c: ;
    hook_or_fn_0x4e4338();
    return;
}

// [0x4eb658..0x4eb75c] // Refs: AWEIMSimilarEmojiDisplayView
__attribute__((constructor)) static void DYins_Constructor_151_0x4eb658(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4eb744;
    r2 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMSimilarEmojiDisplayView"), @selector(renderWithDisplayModel:context:), "v@@", arg3);
    if (!r2) goto label_0x4eb740;
    r3 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMSimilarEmojiDisplayView"), @selector(p_configButtonsWithButtonViewModels:), "v@", arg3);
    if (!r3) goto label_0x4eb740;
    r4 = hook_or_fn_0x4e50c4(DYCallSDK(NSClassFromString, @"AWEIMSimilarEmojiDisplayView"), @selector(buttonStackView), "@", arg3);
    if (!r4) goto label_0x4eb740;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSimilarEmojiDisplayView"), @selector(buttonStackView), "@", arg3);
    DYins_GatedHookMethod("DKStickerSheetSave", DYCallSDK(objc_getClass, "AWEIMSimilarEmojiDisplayView"), @selector(renderWithDisplayModel:context:), &hook_or_fn_0x4eb75c, 0x8916c8);
    DYins_GatedHookMethod("DKStickerSheetSave", DYCallSDK(objc_getClass, "AWEIMSimilarEmojiDisplayView"), @selector(p_configButtonsWithButtonViewModels:), &hook_or_fn_0x4eb7a8, 0x8916c0);
    DYins_GatedAddMethod("DKStickerSheetSave", DYCallSDK(objc_getClass, "AWEIMSimilarEmojiDisplayView"), @selector(dk_saveSticker:), &hook_or_fn_0x4eb7ec, &local_0x8);

label_0x4eb740: ;
    r6 = hook_or_fn_0x4e4338();
    if (stack_chk_guard != v8) goto label_0x4eb758;
    return;

label_0x4eb758: ;

label_0x4eb744: ;
    return;
}

// [0x4ec3f0..0x4ec534] // Refs: AWEIMChatListCommonCell, AWEIMSkylightCommonCell, AWEIMSkylightDataComponent, AWEIMSkylightListView
__attribute__((constructor)) static void DYins_Constructor_152_0x4ec3f0(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ec410;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkylightViewComponent"), arg1, arg2, arg3);
    g_data_0x8916f8 = r2;
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "AWEIMSkylightViewComponent"), @selector(applySnapshot:animatingDifferences:completion:), &hook_or_fn_0x4ec534, 0x891700);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkylightDataComponent"), DYCallSDK(objc_getClass, "AWEIMSkylightViewComponent"), @selector(applySnapshot:animatingDifferences:completion:), &hook_or_fn_0x4ec534);
    g_data_0x891708 = r3;
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "AWEIMSkylightDataComponent"), @selector(shouldHidden), &hook_or_fn_0x4ec684, 0x891710);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkylightListView"), DYCallSDK(objc_getClass, "AWEIMSkylightDataComponent"), @selector(shouldHidden), &hook_or_fn_0x4ec684);
    g_data_0x891718 = r4;
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "AWEIMSkylightListView"), @selector(viewWillAppear), &hook_or_fn_0x4ec6b0, 0x891720);
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "AWEIMSkylightListView"), @selector(performShouldHiddenDelegate), &hook_or_fn_0x4ec6dc, 0x891728);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMSkylightCommonCell"), DYCallSDK(objc_getClass, "AWEIMSkylightListView"), @selector(performShouldHiddenDelegate), &hook_or_fn_0x4ec6dc);
    g_data_0x891730 = r5;
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "AWEIMSkylightCommonCell"), @selector(renderWithViewModel:), &hook_or_fn_0x4ec710, 0x891738);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMChatListCommonCell"), DYCallSDK(objc_getClass, "AWEIMSkylightCommonCell"), @selector(renderWithViewModel:), &hook_or_fn_0x4ec710);
    g_data_0x891740 = r6;
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "AWEIMChatListCommonCell"), @selector(renderWithHolder:), &hook_or_fn_0x4ec77c, 0x891748);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMOfficialChatDataSource"), DYCallSDK(objc_getClass, "AWEIMChatListCommonCell"), @selector(renderWithHolder:), &hook_or_fn_0x4ec77c);
    g_data_0x891750 = r7;
    DYins_GatedHookMethod("DKMessageCleanList", DYCallSDK(objc_getClass, "IESIMOfficialChatDataSource"), @selector(p_canShowOfficialChat:), &hook_or_fn_0x4ec85c);
    return;

label_0x4ec410: ;
    return;
}

// [0x4ecc84..0x4ecf70] // Refs: NSArray
__attribute__((constructor)) static void DYins_Constructor_153_0x4ecc84(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x100, local_0x118, local_0x130, local_0x148, local_0x40, local_0x8, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4ecf58;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd8), 3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 3);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x148, 3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x130, 3);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x118, 3);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x100, 3);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 7);
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r10) goto label_0x4ecf50;

label_0x4ecec0: ;
    if ((*DYVal(v8)) == g_data_0x7d94a8) goto label_0x4eced0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r14 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 2);
    r15 = DKSettingsRegisterItemBlock(r12, &local_0x8, 2);
    if ((0 + 1) < r10) goto label_0x4ecec4;
    r16 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r16) goto label_0x4ecec0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ecf6c;
    return;

label_0x4ecf6c: ;

label_0x4ecec4: ;
label_0x4eced0: ;
label_0x4ecf50: ;
label_0x4ecf58: ;
    return;
}

// [0x4ecfdc..0x4ed148] // Refs: AWEIMMessageTabNavBarResourceSlotComponent, AWEIMMessageTabNavBarResourceSlotComponentV2, AWEIMMessageTabNaviBarComponent, AWEIMMessageTabPlusButtonComponent
__attribute__((constructor)) static void DYins_Constructor_154_0x4ecfdc(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ecffc;
    return;

label_0x4ecffc: ;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabNaviBarComponent"));
    g_data_0x891790 = r2;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabNaviBarComponent"), @selector(p_resolveButtonComponent), &hook_or_fn_0x4ed148, 0x891798);
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabNaviBarComponent"), @selector(p_getCustomNaviButtonViewFromProvider:), &hook_or_fn_0x4ed254, 0x8917a0);
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabNaviBarComponent"), @selector(p_layoutNaviButtons), &hook_or_fn_0x4ed310, 0x8917a8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabSideBarButtonComponent"), DYCallSDK(objc_getClass, "AWEIMMessageTabNaviBarComponent"), @selector(p_layoutNaviButtons), &hook_or_fn_0x4ed310);
    g_data_0x8917b0 = r3;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabSideBarButtonComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed3d4, 0x8917b8);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponentV2"), DYCallSDK(objc_getClass, "AWEIMMessageTabSideBarButtonComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed3d4);
    g_data_0x8917c0 = r4;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponentV2"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed400, 0x8917c8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponent"), DYCallSDK(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponentV2"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed400);
    g_data_0x8917d0 = r5;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed42c, 0x8917d8);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabSearchComponent"), DYCallSDK(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed42c);
    g_data_0x8917e0 = r6;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabSearchComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed458, 0x8917e8);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabPlusButtonComponent"), DYCallSDK(objc_getClass, "AWEIMMessageTabSearchComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed458);
    g_data_0x8917f0 = r7;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabPlusButtonComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed484, 0x8917f8);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMMessageTabSideBarView"), DYCallSDK(objc_getClass, "AWEIMMessageTabPlusButtonComponent"), @selector(canShowInNaviBar), &hook_or_fn_0x4ed484);
    g_data_0x891800 = r8;
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabSideBarView"), @selector(layoutSubviews), &hook_or_fn_0x4ed4b0, 0x891808);
    DYins_GatedHookMethod("DKMessageCleanTopBar", DYCallSDK(objc_getClass, "AWEIMMessageTabSideBarView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4ed56c);
    return;
}

// [0x4ed838..0x4ed9a4] // Keys: DYInsNoteDetailGlass | Refs: AWEKnowledgeRichContentImpl.FullPageFeedCommentInputView, AWEUGCKMPImpl.FullPageFeedKMPBottomBarView, AWEUGCKMPImpl.FullPageFeedKMPTopBarView, DanceUI.CGDrawingView
__attribute__((constructor)) static void DYins_Constructor_155_0x4ed838(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4ed99c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891840 = r2;
    r3 = DKSettingsRegisterItemBlock(@"DYInsNoteDetailGlass", __global_block_0x4ef0e0, arg2, arg3);
    g_data_0x891848 = DYCallSDK(objc_getClass, "AWEUGCKMPImpl.FullPageFeedKMPTopBarView");
    g_data_0x891850 = DYCallSDK(objc_getClass, "AWEUGCKMPImpl.FullPageFeedKMPBottomBarView");
    g_data_0x891858 = DYCallSDK(objc_getClass, "DanceUI._InheritedView");
    g_data_0x891860 = DYCallSDK(objc_getClass, "DanceUI.CGDrawingView");
    g_data_0x891868 = DYCallSDK(objc_getClass, "DanceUI._UIShapeHitTestingView");
    g_data_0x891870 = DYCallSDK(objc_getClass, "DanceUI._UIGraphicsView");
    g_data_0x891878 = DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedCommentInputView");
    r4 = hook_or_fn_0x02b0e4(DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedCommentInputView"), __global_block_0x4ef0e0, arg2, arg3);
    if (!r4) goto label_0x4ed99c;
    if (!0x891848) goto label_0x4ed99c;
    if (g_data_0x88ce10) goto label_0x4ed93c;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88ce10 = r5;

label_0x4ed93c: ;
    r6 = DYMsg(__global_block_0x4eda14, @selector(copy));
    r7 = DYMsg(g_data_0x88ce10, @selector(addObject:), r6);
    if (!g_data_0x891850) goto label_0x4ed99c;
    r8 = DYCallSDK(class_getSuperclass, g_data_0x891850, r6);
    DYins_GatedHookMethod("DKNoteDetailGlass", g_data_0x891850, @selector(hitTest:withEvent:), &hook_or_fn_0x4ed9a4);
    return;

label_0x4ed99c: ;
    return;
}

// [0x4ef254..0x4ef40c] // Keys: DYInsChatPlayEntryMode, DYInsChatRemoveEmojiSuggestions, DYInsChatRemovePlusPhotos | Refs: AWEIMInputActionBarInteractor, AWEIMQuickSelectPhotoInteractor, IESIMInputLayoutComponent, IESIMInputLeftComponentPolicy
__attribute__((constructor)) static void DYins_Constructor_156_0x4ef254(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ef274;
    return;

label_0x4ef274: ;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891890 = r2;
    r3 = DKSettingsRegisterItemBlock(@"DYInsChatRemoveEmojiSuggestions", __global_block_0x4efb04);
    r4 = DKSettingsRegisterItemBlock(@"DYInsChatRemovePlusPhotos", __global_block_0x4efae8);
    r5 = DKSettingsRegisterItemBlock(@"DYInsChatPlayEntryMode", __global_block_0x4efa9c);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputLeftComponentPolicy"), __global_block_0x4efa9c);
    g_data_0x891898 = r6;
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "IESIMInputLeftComponentPolicy"), @selector(leftButtonsForShow), &hook_or_fn_0x4ef40c, 0x8918a0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputRightComponentPolicy"), DYCallSDK(objc_getClass, "IESIMInputLeftComponentPolicy"), @selector(leftButtonsForShow), &hook_or_fn_0x4ef40c);
    g_data_0x8918a8 = r7;
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "IESIMInputRightComponentPolicy"), @selector(rightButtonsForShow), &hook_or_fn_0x4ef454, 0x8918b0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), DYCallSDK(objc_getClass, "IESIMInputRightComponentPolicy"), @selector(rightButtonsForShow), &hook_or_fn_0x4ef454);
    g_data_0x8918b8 = r8;
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), @selector(p_layoutInputViewsAfterAdjustButtons), &hook_or_fn_0x4ef49c, 0x8918c0);
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), @selector(pp_layoutSubviewsWithAnimated:context:), &hook_or_fn_0x4ef4d0, 0x8918c8);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMQuickSelectPhotoInteractor"), DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), @selector(pp_layoutSubviewsWithAnimated:context:), &hook_or_fn_0x4ef4d0);
    g_data_0x8918d0 = r9;
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "AWEIMQuickSelectPhotoInteractor"), @selector(canShowBarWhenInputTypeChangedTo:), &hook_or_fn_0x4ef504, 0x8918d8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMInputActionBarInteractor"), DYCallSDK(objc_getClass, "AWEIMQuickSelectPhotoInteractor"), @selector(canShowBarWhenInputTypeChangedTo:), &hook_or_fn_0x4ef504);
    g_data_0x8918e0 = r10;
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "AWEIMInputActionBarInteractor"), @selector(p_layoutActionBarShowAnimated:), &hook_or_fn_0x4ef560, 0x8918e8);
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "AWEIMInputActionBarInteractor"), @selector(p_shouldShowActionBarAfterTypeResolved), &hook_or_fn_0x4ef5bc, 0x8918f0);
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "AWEIMInputActionBarInteractor"), @selector(p_shouldShowInputActionBarWithInputType:), &hook_or_fn_0x4ef604, 0x8918f8);
    DYins_GatedHookMethod("DKChatInputClean", DYCallSDK(objc_getClass, "AWEIMInputActionBarInteractor"), @selector(canShowBarWhenInputTypeChangedTo:), &hook_or_fn_0x4ef650);
    return;
}

// [0x4f043c..0x4f06c8] // Refs: AWEKnowledgeRichContentImpl.FullPageFeedRelationButton, AWEKnowledgeRichContentImpl.FullPageFeedTopBarView, AWETabListInnerViewHolder, AWETabListTabContainerScrollView
__attribute__((constructor)) static void DYins_Constructor_157_0x4f043c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f06c0;
    r2 = hook_or_fn_0x02b0e4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f06c0;
    g_data_0x891910 = DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedTopBarView");
    if (!DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedTopBarView")) goto label_0x4f06c0;
    g_data_0x891918 = DYCallSDK(objc_getClass, "_TtCC27AWEKnowledgeRichContentImpl22FullPageFeedTopBarView19AuthorContainerView");
    g_data_0x891920 = DYCallSDK(objc_getClass, "_TtCC27AWEKnowledgeRichContentImpl22FullPageFeedTopBarView22RecommendContainerView");
    g_data_0x891928 = DYCallSDK(objc_getClass, "IESSegmentedControl");
    g_data_0x891930 = DYCallSDK(objc_getClass, "IESSegmentedItemCell");
    g_data_0x891938 = DYCallSDK(objc_getClass, "IESSegmentedIndicator");
    r3 = DYCallSDK(class_getInstanceMethod, DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedRelationButton"), @selector(setRelationItem:), arg2, arg3);
    if (!r3) goto label_0x4f04f8;
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedRelationButton"), @selector(relationItem), arg2, arg3);
    if (!r4) goto label_0x4f04f8;
    g_data_0x891940 = DYCallSDK(objc_getClass, "AWEKnowledgeRichContentImpl.FullPageFeedRelationButton");

label_0x4f04f8: ;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891908 = r5;
    r6 = DYCallSDK(class_getSuperclass, g_data_0x891910);
    g_data_0x891948 = r6;
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891910, @selector(didMoveToWindow), &hook_or_fn_0x4f06c8, 0x891950);
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891910, @selector(layoutSubviews), &hook_or_fn_0x4f0734, 0x891958);
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891910, @selector(animatedChange:), &hook_or_fn_0x4f081c, 0x891960);
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891910, @selector(hitTest:withEvent:), &hook_or_fn_0x4f08c4, 0x891968);
    if (!DYCallSDK(objc_getClass, "AWETabListTabContainerScrollView")) goto label_0x4f0638;
    r7 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r8 = DYCallSDK(class_getInstanceMethod, r7, @selector(_visibleBounds), @selector(hitTest:withEvent:), &hook_or_fn_0x4f08c4);
    if (!r8) goto label_0x4f0638;
    r9 = DYCallSDK(class_getInstanceMethod, DYCallSDK(objc_getClass, "AWETabListInnerViewHolder"), @selector(setTabSelectedScrollView:), @selector(hitTest:withEvent:), &hook_or_fn_0x4f08c4);
    if (!r9) goto label_0x4f0638;
    g_data_0x8919b0 = DYCallSDK(objc_getClass, "AWETabListTabContainerScrollView");
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UICollectionView"), @selector(setTabSelectedScrollView:), @selector(hitTest:withEvent:), &hook_or_fn_0x4f08c4);
    g_data_0x8919b8 = r10;
    DYins_GatedHookMethod("DKNoteSegmentedOverflow", DYCallSDK(objc_getClass, "UICollectionView"), @selector(_visibleBounds), &hook_or_fn_0x4f3ac4, 0x8919c0);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWETabListInnerViewHolder"), DYCallSDK(objc_getClass, "UICollectionView"), @selector(_visibleBounds), &hook_or_fn_0x4f3ac4);
    g_data_0x8919c8 = r11;
    DYins_GatedHookMethod("DKNoteSegmentedOverflow", DYCallSDK(objc_getClass, "AWETabListInnerViewHolder"), @selector(setTabSelectedScrollView:), &hook_or_fn_0x4f3b70, 0x8919d0);

label_0x4f0638: ;
    if (!g_data_0x891918) goto label_0x4f0668;
    r12 = DYCallSDK(class_getSuperclass, g_data_0x891918);
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891918, @selector(layoutSubviews), &hook_or_fn_0x4f0934, 0x891970);

label_0x4f0668: ;
    if (!g_data_0x891940) goto label_0x4f06c0;
    r13 = DYCallSDK(class_getSuperclass, g_data_0x891940);
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891940, @selector(setRelationItem:), &hook_or_fn_0x4f09f0, 0x891988);
    DYins_GatedHookMethod("DKNoteNativeTopBarGlass", g_data_0x891940, @selector(pointInside:withEvent:), &hook_or_fn_0x4f0aa0);
    return;

label_0x4f06c0: ;
    return;
}

// [0x4f3c14..0x4f3db8] // Keys: DYInsInnerNotiCorner, DYInsInnerNotiGlass | Refs: AWEInnerNotificationContainerView, AWEInnerPushCommonView, NSHashTable, UILabel
__attribute__((constructor)) static void DYins_Constructor_158_0x4f3c14(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f3db0;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8919d8 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8919e0 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8919e8 = r4;
    r5 = DKSettingsRegisterItemBlock(@"DYInsInnerNotiGlass", __global_block_0x4f6468, arg2, arg3);
    r6 = DKSettingsRegisterItemBlock(@"DYInsInnerNotiCorner", __global_block_0x4f6230, arg2, arg3);
    r7 = hook_or_fn_0x02b0e4(r6, __global_block_0x4f6230, arg2, arg3);
    if (!r7) goto label_0x4f3db0;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), __global_block_0x4f6230, arg2, arg3);
    g_data_0x891a00 = r8;
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), @selector(renderModel:context:), &hook_or_fn_0x4f3db8, 0x891a08);
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4f3df4, 0x891a10);
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), @selector(viewDidDisappear:reason:), &hook_or_fn_0x4f3e30, 0x891a18);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEInnerPushCommonView"), DYCallSDK(objc_getClass, "AWEInnerNotificationContainerView"), @selector(viewDidDisappear:reason:), &hook_or_fn_0x4f3e30);
    g_data_0x891a20 = r9;
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "AWEInnerPushCommonView"), @selector(updateViewWithRequest:notificationContent:viewModel:), &hook_or_fn_0x4f3e7c, 0x891a28);
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "AWEInnerPushCommonView"), @selector(layoutSubviews), &hook_or_fn_0x4f3f48, 0x891a30);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UILabel"), DYCallSDK(objc_getClass, "AWEInnerPushCommonView"), @selector(layoutSubviews), &hook_or_fn_0x4f3f48);
    g_data_0x891a38 = r10;
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "UILabel"), @selector(setText:), &hook_or_fn_0x4f3f84, 0x891a40);
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "UILabel"), @selector(setAttributedText:), &hook_or_fn_0x4f3fec, 0x891a48);
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "UILabel"), @selector(setTextColor:), &hook_or_fn_0x4f4070, 0x891a50);
    DYins_GatedHookMethod("DKInnerNotificationGlass", DYCallSDK(objc_getClass, "UILabel"), @selector(setHidden:), &hook_or_fn_0x4f409c);
    return;

label_0x4f3db0: ;
    return;
}

// [0x4f6628..0x4f675c] // Keys: DYInsTipsGlass | Refs: AFDSnackBar, AFDSnackBarCustomView, AWEPlayInteractionSnackBar, NSHashTable
__attribute__((constructor)) static void DYins_Constructor_159_0x4f6628(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f6754;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891a80 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891a88 = r3;
    r4 = DKSettingsRegisterItemBlock(@"DYInsTipsGlass", __global_block_0x4f73d0, arg2, arg3);
    r5 = hook_or_fn_0x02b0e4(r4, __global_block_0x4f73d0, arg2, arg3);
    if (!r5) goto label_0x4f6754;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDSnackBar"), __global_block_0x4f73d0, arg2, arg3);
    g_data_0x891a90 = r6;
    DYins_GatedHookMethod("DKTipsGlass", DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(showWithBodyView:), &hook_or_fn_0x4f675c, 0x891a98);
    DYins_GatedHookMethod("DKTipsGlass", DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x4f6794, 0x891aa0);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDSnackBarCustomView"), DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x4f6794);
    g_data_0x891aa8 = r7;
    DYins_GatedHookMethod("DKTipsGlass", DYCallSDK(objc_getClass, "AFDSnackBarCustomView"), @selector(layoutSubviews), &hook_or_fn_0x4f67cc, 0x891ab0);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), DYCallSDK(objc_getClass, "AFDSnackBarCustomView"), @selector(layoutSubviews), &hook_or_fn_0x4f67cc);
    g_data_0x891ab8 = r8;
    DYins_GatedHookMethod("DKTipsGlass", DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(showOnView:bottomOffset:), &hook_or_fn_0x4f6824, 0x891ac0);
    DYins_GatedHookMethod("DKTipsGlass", DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(didMoveToWindow), &hook_or_fn_0x4f685c, 0x891ac8);
    DYins_GatedHookMethod("DKTipsGlass", DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x4f68ac);
    return;

label_0x4f6754: ;
    return;
}

// [0x4f742c..0x4f7504] // Keys: DYInsDetailHideBottomComment, DYInsDetailReturnMode, DYInsDetailSearchMode
__attribute__((constructor)) static void DYins_Constructor_160_0x4f742c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x58, local_0x8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f74f0;
    r2 = hook_or_fn_0x4f7504(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f7458;
    r3 = hook_or_fn_0x4f754c(r2, arg1, arg2, arg3);
    r4 = DKSettingsRegisterItemBlock(@"DYInsDetailReturnMode", &local_0x58, arg2, arg3);
    r5 = DKSettingsRegisterItemBlock(@"DYInsDetailSearchMode", &local_0x30, arg2, arg3);
    r6 = DKSettingsRegisterItemBlock(@"DYInsDetailHideBottomComment", &local_0x8, arg2, arg3);

label_0x4f74f0: ;
    return;

label_0x4f7458: ;
    return;
}

// [0x4fa1b8..0x4fa20c] // Refs: AWEPlayInteractionViewController
__attribute__((constructor)) static void DYins_Constructor_161_0x4fa1b8(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4fa1d4;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), arg1, arg2, arg3);
    DYins_GatedHookMethod("DKPlaybackCatalogHooks", DYCallSDK(objc_getClass, "AWEPlayInteractionViewController"), @selector(setIsDisplaying:), &hook_or_fn_0x4fa20c);
    return;

label_0x4fa1d4: ;
    return;
}

// [0x4fa36c..0x4fa3d8]
__attribute__((constructor)) static void DYins_Constructor_162_0x4fa36c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4fa388;
    return;

label_0x4fa388: ;
    r2 = hook_or_fn_0x4f813c(0);
    r3 = hook_or_fn_0x4fa3d8(0, r2);
    r4 = hook_or_fn_0x4f813c(1, r2);
    r5 = hook_or_fn_0x4fa3d8(1, r4);
    return;
}

// [0x4fb050..0x4fb1a0] // Refs: AFDRecommendToFriendEntranceLabel, AWEFeedRelationView, AWELandscapeFeedEntryView, AWEPlayInteractionGeneralTagView
__attribute__((constructor)) static void DYins_Constructor_163_0x4fb050(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4fb070;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), arg1, arg2, arg3);
    g_data_0x891bc8 = r2;
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(setHidden:), &hook_or_fn_0x4fb1a0, 0x891bd0);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionGeneralTagView"), DYCallSDK(objc_getClass, "AFDRecommendToFriendEntranceLabel"), @selector(setHidden:), &hook_or_fn_0x4fb1a0);
    g_data_0x891bd8 = r3;
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWEPlayInteractionGeneralTagView"), @selector(setHidden:), &hook_or_fn_0x4fb1d4, 0x891be0);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEFeedRelationView"), DYCallSDK(objc_getClass, "AWEPlayInteractionGeneralTagView"), @selector(setHidden:), &hook_or_fn_0x4fb1d4);
    g_data_0x891be8 = r4;
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWEFeedRelationView"), @selector(setHidden:), &hook_or_fn_0x4fb208, 0x891bf0);
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWEFeedRelationView"), @selector(layoutSubviews), &hook_or_fn_0x4fb23c, 0x891bf8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEVideoTagsPriorityManager"), DYCallSDK(objc_getClass, "AWEFeedRelationView"), @selector(layoutSubviews), &hook_or_fn_0x4fb23c);
    g_data_0x891c00 = r5;
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWEVideoTagsPriorityManager"), @selector(updateWithData:context:), &hook_or_fn_0x4fb2cc, 0x891c08);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELandscapeFeedEntryView"), DYCallSDK(objc_getClass, "AWEVideoTagsPriorityManager"), @selector(updateWithData:context:), &hook_or_fn_0x4fb2cc);
    g_data_0x891c10 = r6;
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWELandscapeFeedEntryView"), @selector(setHidden:), &hook_or_fn_0x4fb300, 0x891c18);
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWELandscapeFeedEntryView"), @selector(didMoveToWindow), &hook_or_fn_0x4fb380, 0x891c20);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionLandscapeFeedController"), DYCallSDK(objc_getClass, "AWELandscapeFeedEntryView"), @selector(didMoveToWindow), &hook_or_fn_0x4fb380);
    g_data_0x891c28 = r7;
    DYins_GatedHookMethod("DKPlaybackClean", DYCallSDK(objc_getClass, "AWEPlayInteractionLandscapeFeedController"), @selector(enableShowEntryView), &hook_or_fn_0x4fb400);
    return;

label_0x4fb070: ;
    return;
}

// [0x4fbd48..0x4fc05c] // Keys: DYInsChatInputGlass | Refs: AWEIMChatPanelCollectionViewCell, AWEIMEmoticonPanelBoxView, AWEIMEmoticonPanelContainerView, AWEIMEmoticonThemesCollectionView
__attribute__((constructor)) static void DYins_Constructor_164_0x4fbd48(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4fc054;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891c38 = r2;
    r3 = DKSettingsRegisterItemBlock(@"DYInsChatInputGlass", __global_block_0x4fc864, arg2, arg3);
    r4 = hook_or_fn_0x02b0e4(r3, __global_block_0x4fc864, arg2, arg3);
    if (!r4) goto label_0x4fc054;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputViewController"), __global_block_0x4fc864, arg2, arg3);
    g_data_0x891c40 = r5;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewWillAppear:), &hook_or_fn_0x4fc05c, 0x891c48);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x4fc0b4, 0x891c50);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewDidAppear:), &hook_or_fn_0x4fc0f0, 0x891c58);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewWillDisappear:), &hook_or_fn_0x4fc14c, 0x891c60);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x4fc204, 0x891c68);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMGrowingTextView"), DYCallSDK(objc_getClass, "IESIMInputViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x4fc204);
    g_data_0x891c70 = r6;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMGrowingTextView"), @selector(setContentInsetPurely:), &hook_or_fn_0x4fc254, 0x891c78);
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), DYCallSDK(objc_getClass, "IESIMGrowingTextView"), @selector(setContentInsetPurely:), &hook_or_fn_0x4fc254);
    g_data_0x891c80 = r7;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), @selector(refreshBackgroundWithBackGroundImage:), &hook_or_fn_0x4fc2a4, 0x891c88);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), @selector(inputVCFoldedFrame:), &hook_or_fn_0x4fc2cc, 0x891c90);
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputAudioComponent"), DYCallSDK(objc_getClass, "IESIMInputLayoutComponent"), @selector(inputVCFoldedFrame:), &hook_or_fn_0x4fc2cc);
    g_data_0x891c98 = r8;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputAudioComponent"), @selector(refreshBackgroundWithBackGroundImage:), &hook_or_fn_0x4fc370, 0x891ca0);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMOptimizeAudioInputTouchView"), DYCallSDK(objc_getClass, "IESIMInputAudioComponent"), @selector(refreshBackgroundWithBackGroundImage:), &hook_or_fn_0x4fc370);
    g_data_0x891ca8 = r9;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMOptimizeAudioInputTouchView"), @selector(refreshColor), &hook_or_fn_0x4fc3b4, 0x891cb0);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), DYCallSDK(objc_getClass, "AWEIMOptimizeAudioInputTouchView"), @selector(refreshColor), &hook_or_fn_0x4fc3b4);
    g_data_0x891cb8 = r10;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4fc3f0, 0x891cc0);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(refreshBackgroundColorWhileHasBackground:), &hook_or_fn_0x4fc42c, 0x891cc8);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMPlusPanelView"), DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(refreshBackgroundColorWhileHasBackground:), &hook_or_fn_0x4fc42c);
    g_data_0x891cd0 = r11;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMPlusPanelView"), @selector(updatePanelVisible:), &hook_or_fn_0x4fc468, 0x891cd8);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESIMInputPlusComponent"), DYCallSDK(objc_getClass, "AWEIMPlusPanelView"), @selector(updatePanelVisible:), &hook_or_fn_0x4fc468);
    g_data_0x891ce0 = r12;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "IESIMInputPlusComponent"), @selector(refreshBackgroundWithBackGroundImage:), &hook_or_fn_0x4fc4a4, 0x891ce8);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), DYCallSDK(objc_getClass, "IESIMInputPlusComponent"), @selector(refreshBackgroundWithBackGroundImage:), &hook_or_fn_0x4fc4a4);
    g_data_0x891cf0 = r13;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(iesim_themeReload:), &hook_or_fn_0x4fc4e8, 0x891cf8);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(iesim_themeReload:), &hook_or_fn_0x4fc4e8);
    g_data_0x891d00 = r14;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), @selector(configWithModel:), &hook_or_fn_0x4fc524, 0x891d08);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), @selector(__configCellBackgroundColorWithColor:), &hook_or_fn_0x4fc54c, 0x891d10);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), @selector(addBlurView), &hook_or_fn_0x4fc574, 0x891d18);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), @selector(prepareForReuse), &hook_or_fn_0x4fc59c, 0x891d20);
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4fc5c4, 0x891d28);
    r15 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonThemesCollectionView"), DYCallSDK(objc_getClass, "AWEIMChatPanelCollectionViewCell"), @selector(didMoveToWindow), &hook_or_fn_0x4fc5c4);
    g_data_0x891d30 = r15;
    DYins_GatedHookMethod("DKChatInputGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonThemesCollectionView"), @selector(layoutSubviews), &hook_or_fn_0x4fc5ec);
    return;

label_0x4fc054: ;
    return;
}

// [0x4fdeb4..0x4fe3a4] // Keys: DYInsPlaybackDanmakuMode, DYInsPlaybackFriendRecommendMode, DYInsPlaybackOtherUserRecommendMode | Refs: NSArray
__attribute__((constructor)) static void DYins_Constructor_165_0x4fdeb4(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x120, local_0x138, local_0x150, local_0x168, local_0x180, local_0x198, local_0x1b0, local_0x1c8, local_0x1e0, local_0x1f8, local_0x210, local_0x228;
    DYVal local_0x240, local_0x28, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4fe38c;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x240, 3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x228, 3);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x210, 3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1f8, 3);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1e0, 3);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1c8, 3);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b0, 3);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x198, 3);
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x180, 3);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x168, 3);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x150, 3);
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x138, 3);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x120, 3);
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 14);
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r17) goto label_0x4fe384;

label_0x4fe2d8: ;
    if ((*DYVal(v8)) == g_data_0x7dac08) goto label_0x4fe2e8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x4fe2e8: ;
    r19 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r21 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r22 = DKSettingsRegisterItemBlock(r19, &local_0x28, 2);
    if ((0 + 1) < r17) goto label_0x4fe2dc;
    r23 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r23) goto label_0x4fe2d8;
    if (stack_chk_guard != v8) goto label_0x4fe3a0;
    return;

label_0x4fe3a0: ;

label_0x4fe2dc: ;
label_0x4fe384: ;
label_0x4fe38c: ;
    return;
}

// [0x4fe818..0x4fe940] // Refs: AWEProfileHeaderHomeShortcutCell, AWEProfileHeaderSectionProviderManager, AWEProfileHeaderSocialStatisticCollectionViewCellV2, AWEProfileHeaderViewModel
__attribute__((constructor)) static void DYins_Constructor_166_0x4fe818(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4fe83c;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderSectionProviderManager"), arg1, arg2, arg3);
    g_data_0x891d78 = r2;
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEProfileHeaderSectionProviderManager"), @selector(sectionViewModelArray), &hook_or_fn_0x4fe940, 0x891d80);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderViewModel"), DYCallSDK(objc_getClass, "AWEProfileHeaderSectionProviderManager"), @selector(sectionViewModelArray), &hook_or_fn_0x4fe940);
    g_data_0x891d88 = r3;
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEProfileHeaderViewModel"), @selector(reloadSections), &hook_or_fn_0x4fecd4, 0x891d90);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), DYCallSDK(objc_getClass, "AWEProfileHeaderViewModel"), @selector(reloadSections), &hook_or_fn_0x4fecd4);
    g_data_0x891d98 = r4;
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(layoutSubviews), &hook_or_fn_0x4fed58, 0x891da0);
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(hitTest:withEvent:), &hook_or_fn_0x4fedac, 0x891da8);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(hitTest:withEvent:), &hook_or_fn_0x4fedac);
    g_data_0x891db0 = r5;
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), @selector(layoutSubviews), &hook_or_fn_0x4fee00, 0x891db8);
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), @selector(hitTest:withEvent:), &hook_or_fn_0x4fee80, 0x891dc0);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserProfileUGCHeaderContributionGuideBannerSectionCell"), DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutCell"), @selector(hitTest:withEvent:), &hook_or_fn_0x4fee80);
    g_data_0x891dc8 = r6;
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEUserProfileUGCHeaderContributionGuideBannerSectionCell"), @selector(layoutSubviews), &hook_or_fn_0x4feed4, 0x891dd0);
    DYins_GatedHookMethod("DKProfileCleanHeader", DYCallSDK(objc_getClass, "AWEUserProfileUGCHeaderContributionGuideBannerSectionCell"), @selector(hitTest:withEvent:), &hook_or_fn_0x4fef54);
    return;

label_0x4fe83c: ;
    return;
}

// [0x4ff230..0x4ff364] // Refs: AWEProfileAvatarSectionControllerV2, AWEProfileAvatarStoryPublishController, AWEProfileHeaderGenericOperationComponent, AWEProfileHeaderNameAreaSectionCell_New
__attribute__((constructor)) static void DYins_Constructor_167_0x4ff230(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ff250;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), arg1, arg2, arg3);
    g_data_0x891e28 = r2;
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), @selector(canShow), &hook_or_fn_0x4ff364, 0x891e30);
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), @selector(p_shouldAddHollowMasks), &hook_or_fn_0x4ff3a8, 0x891e38);
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), @selector(updateUIWithContainerView:anchorView:), &hook_or_fn_0x4ff3e8, 0x891e40);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileAvatarSectionControllerV2"), DYCallSDK(objc_getClass, "AWEProfileAvatarStoryPublishController"), @selector(updateUIWithContainerView:anchorView:), &hook_or_fn_0x4ff3e8);
    g_data_0x891e48 = r3;
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileAvatarSectionControllerV2"), @selector(configCell:index:model:), &hook_or_fn_0x4ff420, 0x891e50);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), DYCallSDK(objc_getClass, "AWEProfileAvatarSectionControllerV2"), @selector(configCell:index:model:), &hook_or_fn_0x4ff420);
    g_data_0x891e58 = r4;
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), @selector(layoutSubviews), &hook_or_fn_0x4ff494, 0x891e60);
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4ff4c8, 0x891e68);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderGenericOperationComponent"), DYCallSDK(objc_getClass, "AWEProfileHeaderNameLabelContainerView"), @selector(hitTest:withEvent:), &hook_or_fn_0x4ff4c8);
    g_data_0x891e70 = r5;
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileHeaderGenericOperationComponent"), @selector(buildVirtualView:), &hook_or_fn_0x4ff5b0, 0x891e78);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileHeaderNameAreaSectionCell_New"), DYCallSDK(objc_getClass, "AWEProfileHeaderGenericOperationComponent"), @selector(buildVirtualView:), &hook_or_fn_0x4ff5b0);
    g_data_0x891e80 = r6;
    DYins_GatedHookMethod("DKProfileCleanNameArea", DYCallSDK(objc_getClass, "AWEProfileHeaderNameAreaSectionCell_New"), @selector(layoutSubviews), &hook_or_fn_0x4ff650);
    return;

label_0x4ff250: ;
    return;
}

// [0x4fff38..0x5005bc] // Keys: DYInsProfileAvatarPlusMode, DYInsProfileCapsuleMode, DYInsProfileEditMode, DYInsProfileGuideBannerMode | Refs: NSArray, NSString
__attribute__((constructor)) static void DYins_Constructor_168_0x4fff38(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x118, local_0x18, local_0x198, local_0x1b0, local_0x1c8, local_0x1e0, local_0x1f8, local_0x210, local_0x238, local_0x2b8, local_0x2d0, local_0x2e8;
    DYVal local_0x300, local_0x318, local_0x330, local_0x348, local_0x360, local_0x50, local_0x98, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYins_IsSupersededByNewerLoadedInstance(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x5005a4;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x360, 3);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x348, 3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x330, 3);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x318, 3);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x300, 3);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2e8, 3);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2d0, 3);
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2b8, 3);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 10);
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x238, 16);
    if (!r13) goto label_0x500304;

label_0x500250: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x500260;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x500260: ;
    r15 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r17 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r18 = DKSettingsRegisterItemBlock(r15, &local_0x98, 2);
    if ((0 + 1) < r13) goto label_0x500254;
    r19 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x238, 16);
    if (r19) goto label_0x500250;

label_0x500304: ;
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1f8, 3);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1e0, 3);
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1c8, 3);
    r23 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b0, 3);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x198, 3);
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x210, 5);
    r26 = DKSettingsRegisterItemBlock(@"DYInsProfileRemoveServiceArea", __global_block_0x5007e4, &local_0x210, 5);
    r27 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x118, 16);
    if (!r27) goto label_0x500594;

label_0x5004c8: ;
    if ((*DYVal(v8)) == g_data_0x75e028) goto label_0x5004d8;
    r28 = DYCallSDK(objc_enumerationMutation, r25);
    r29 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r30 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r31 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 2);
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"移除个人主页的「%@」分页，其余分页随之重排。全部分页都移除时保持原样。");
    r33 = DKSettingsRegisterItemBlock(r29, &local_0x18, @"移除个人主页的「%@」分页，其余分页随之重排。全部分页都移除时保持原样。");
    if ((0 + 1) < r27) goto label_0x5004cc;
    r34 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x118, 16);
    if (r34) goto label_0x5004c8;

label_0x500594: ;
    if (stack_chk_guard != v8) goto label_0x5005b8;
    return;

label_0x5005b8: ;

label_0x500254: ;
label_0x5004cc: ;
label_0x5004d8: ;
label_0x5005a4: ;
    return;
}

// [0x500864..0x5008ec] // Refs: AWEUIOrchestrationHomeComponent, AWEUserProfileTabHelper
__attribute__((constructor)) static void DYins_Constructor_169_0x500864(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x500884;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserProfileTabHelper"), arg1, arg2, arg3);
    g_data_0x891ea0 = r2;
    DYins_GatedHookMethod("DKProfileCleanTabs", DYCallSDK(objc_getClass, "AWEUserProfileTabHelper"), @selector(tabArray), &hook_or_fn_0x5008ec, 0x891ea8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUIOrchestrationHomeComponent"), DYCallSDK(objc_getClass, "AWEUserProfileTabHelper"), @selector(tabArray), &hook_or_fn_0x5008ec);
    g_data_0x891eb0 = r3;
    DYins_GatedHookMethod("DKProfileCleanTabs", DYCallSDK(objc_getClass, "AWEUIOrchestrationHomeComponent"), @selector(viewDidAppear), &hook_or_fn_0x500be0);
    return;

label_0x500884: ;
    return;
}

// [0x500f0c..0x50104c] // Refs: AWEProfileNavMoreFuncItemController, AWEProfileNavSearchItemController, AWEProfileNavVisitorItemController, AWEProfileNaviAddFriendItemController
__attribute__((constructor)) static void DYins_Constructor_170_0x500f0c(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x500f30;
    return;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), arg1, arg2, arg3);
    g_data_0x891ed0 = r2;
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), @selector(canShow), &hook_or_fn_0x50104c, 0x891ed8);
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), @selector(navigationItemView), &hook_or_fn_0x501078, 0x891ee0);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavVisitorItemController"), DYCallSDK(objc_getClass, "AWEProfileNaviAddFriendItemController"), @selector(navigationItemView), &hook_or_fn_0x501078);
    g_data_0x891ee8 = r3;
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavVisitorItemController"), @selector(canShow), &hook_or_fn_0x5010c4, 0x891ef0);
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavVisitorItemController"), @selector(navigationItemView), &hook_or_fn_0x5010f0, 0x891ef8);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), DYCallSDK(objc_getClass, "AWEProfileNavVisitorItemController"), @selector(navigationItemView), &hook_or_fn_0x5010f0);
    g_data_0x891f00 = r4;
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), @selector(canShow), &hook_or_fn_0x50113c, 0x891f08);
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), @selector(navigationItemView), &hook_or_fn_0x501168, 0x891f10);
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), DYCallSDK(objc_getClass, "AWEProfileNavSearchItemController"), @selector(navigationItemView), &hook_or_fn_0x501168);
    g_data_0x891f18 = r5;
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), @selector(canShow), &hook_or_fn_0x5011b4, 0x891f20);
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), @selector(navigationItemView), &hook_or_fn_0x5011e0, 0x891f28);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), DYCallSDK(objc_getClass, "AWEProfileNavMoreFuncItemController"), @selector(navigationItemView), &hook_or_fn_0x5011e0);
    g_data_0x891f30 = r6;
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), @selector(layoutSubviews), &hook_or_fn_0x50122c, 0x891f38);
    DYins_GatedHookMethod("DKProfileCleanTopBar", DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), @selector(hitTest:withEvent:), &hook_or_fn_0x5012cc);
    return;

label_0x500f30: ;
    return;
}

// [0x501760..0x501790] // Keys: DYInsHideProfileUGCGuide
__attribute__((constructor)) static void DYins_Constructor_171_0x501760(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x501778;
    return;

label_0x501778: ;
    DKSettingsRegisterItemBlock(@"DYInsHideProfileUGCGuide", __global_block_0x50189c);
    return;
}

// [0x501790..0x501824] // Refs: AWEUserProfileUGCContributionGuideEmptyCollectionViewCell
__attribute__((constructor)) static void DYins_Constructor_172_0x501790(void) {
    DYVal arg0, arg1, arg2, arg3;
    DYVal r1, r2, r3, r4;
    r1 = DYins_IsSupersededByNewerLoadedInstance(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x5017b0;
    return;

label_0x5017b0: ;
    r2 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEUserProfileUGCContributionGuideEmptyCollectionViewCell"));
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEUserProfileUGCContributionGuideEmptyCollectionViewCell"));
    g_data_0x891f58 = r3;
    r4 = DYCallSDK(class_getSuperclass, r2);
    g_data_0x891f60 = r4;
    DYins_GatedHookMethod("DKProfileCleaner", r2, @selector(viewHeight), &hook_or_fn_0x501824, 0x891f68);
    DYins_GatedHookMethod("DKProfileCleaner", DYCallSDK(objc_getClass, "AWEUserProfileUGCContributionGuideEmptyCollectionViewCell"), @selector(configWithUserModel:context:), &hook_or_fn_0x50185c);
    return;
}
