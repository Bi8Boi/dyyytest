// ============================================================================
//  DIInsTabSlot.mm
//  Subsystem : DIIns / NavigationAndBars
//  Hierarchy : DIInsTabSlot : NSObject
//  Layout    : Binary Class @ 0x888b30 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 159 helper/hook funcs
//  Pref Keys : DYIns, DYInsCommentCornerRadius, DYInsDYskinProfileEnabled, DYInsDYskinUserDetailEnabled, DYInsDuoDockAutoCollapse, DYInsDuoDockIconStyle, DYInsDuoDockLiveAdjust, DYInsDuoDockOffsetX (+66 more)
//  Class Refs: DAITheme, DIInsFauxLiquidGlassView, NSArray, NSCalendar, NSCharacterSet, NSDate, NSDictionary, NSFileManager (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x45a14c..0x45a238] // GlobalBlock struct @ 0x74d0a8 | Keys: DYInsDYskinUserDetailEnabled, DYInsStyleOtherProfileUI | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x45a14c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal w8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsStyleOtherProfileUI");
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinUserDetailEnabled");
    if (!(r3 & 1)) goto label_0x45a19c;
    goto label_0x45a1c0;

label_0x45a19c: ;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(userDetailStyle));

label_0x45a1c0: ;
    if (w8 != 1) goto label_0x45a21c;
    r6 = hook_or_fn_0x4c3bac(@"他人主页 Ins 风格", @"DySkin 他人主页装扮", &local_0x28, &local_0x0);
    goto label_0x45a22c;
    r7 = hook_or_fn_0x45686c(r1, @"DySkin 他人主页装扮", &local_0x28, &local_0x0);
    r8 = hook_or_fn_0x4b5278(r7, @"DySkin 他人主页装扮", &local_0x28, &local_0x0);
    r9 = hook_or_fn_0x37222c(@"他人主页 Ins 风格", NSConcreteStackBlock, &local_0x28, &local_0x0);
    return r1;

label_0x45a21c: ;
label_0x45a22c: ;
    return (DYVal)DYVal();
}

// [0x45a238..0x45a290] // Keys: DYInsDYskinUserDetailEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x45a238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinUserDetailEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setUserDetailStyle:), 0);
    r5 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsDYskinUserDetailEnabled");
    r6 = hook_or_fn_0x4b5278(r5, arg1, 0, @"DYInsDYskinUserDetailEnabled");
    return hook_or_fn_0x37222c(@"他人主页 Ins 风格", 1, 0, @"DYInsDYskinUserDetailEnabled");
}

// [0x45a290..0x45a2bc] // Keys: DYInsStyleOtherProfileUI
DYVal hook_or_fn_0x45a290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleOtherProfileUI");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x45686c(r2, arg1, 0, @"DYInsStyleOtherProfileUI");
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsStyleOtherProfileUI");
}

// [0x45a2bc..0x45a310] // GlobalBlock struct @ 0x74d048 | Keys: DYInsStyleProfileUI
DYVal __global_block_invoke_0x45a2bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleProfileUI", @"个人主页 Ins 风格", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45a310, 0, arg3);
    return r1;
}

// [0x45a310..0x45a3c8] // GlobalBlock struct @ 0x74d068 | Keys: DYInsDYskinProfileEnabled, DYInsStyleProfileUI | Refs: NSUserDefaults
DYVal __global_block_invoke_0x45a310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsStyleProfileUI");
    if (!r2) goto label_0x45a3ac;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinProfileEnabled");
    if (!r3) goto label_0x45a3ac;
    r4 = hook_or_fn_0x4c3bac(@"个人主页 Ins 风格", @"DySkin 我的主页装扮", &local_0x28, &local_0x0);
    goto label_0x45a3bc;
    r5 = hook_or_fn_0x45686c(r1, @"DySkin 我的主页装扮", &local_0x28, &local_0x0);
    r6 = hook_or_fn_0x4b5278(r5, @"DySkin 我的主页装扮", &local_0x28, &local_0x0);
    r7 = hook_or_fn_0x37222c(@"个人主页 Ins 风格", NSConcreteStackBlock, &local_0x28, &local_0x0);
    return r1;

label_0x45a3ac: ;
label_0x45a3bc: ;
    return (DYVal)DYVal();
}

// [0x45a3c8..0x45a420] // Keys: DYInsDYskinProfileEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x45a3c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinProfileEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setProfileGlassEnabled:), 0);
    r5 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsDYskinProfileEnabled");
    r6 = hook_or_fn_0x4b5278(r5, arg1, 0, @"DYInsDYskinProfileEnabled");
    return hook_or_fn_0x37222c(@"个人主页 Ins 风格", 1, 0, @"DYInsDYskinProfileEnabled");
}

// [0x45a420..0x45a44c] // Keys: DYInsStyleProfileUI
DYVal hook_or_fn_0x45a420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleProfileUI");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x45686c(r2, arg1, 0, @"DYInsStyleProfileUI");
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsStyleProfileUI");
}

// [0x45a44c..0x45a4c8] // GlobalBlock struct @ 0x74d008 | Keys: DYInsStyleHomeFeed
DYVal __global_block_invoke_0x45a44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleHomeFeed", @"开启仿 Ins 首页", 0, arg3);
    r2 = hook_or_fn_0x4c3048(r1, @"说明", @"Ins 首页暂不考虑适配抖音原生控件", arg3);
    r3 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45a4c8, @"Ins 首页暂不考虑适配抖音原生控件", arg3);
    r4 = hook_or_fn_0x4c31dc(r3, __global_block_0x45a4c8, @"Ins 首页暂不考虑适配抖音原生控件", arg3);
    return r1;
}

// [0x45a4c8..0x45a55c] // GlobalBlock struct @ 0x74d028 | Keys: DYInsStyleHomeFeed, DYInsStyleTabBar | Refs: NSUserDefaults
DYVal __global_block_invoke_0x45a4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsStyleHomeFeed");
    if (!r2) goto label_0x45a54c;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsStyleTabBar");
    if (!(r4 & 1)) goto label_0x45a520;
    goto label_0x45a54c;

label_0x45a520: ;
    r5 = hook_or_fn_0x45a55c();
    if ((r5 & 1)) goto label_0x45a550;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(setBool:forKey:), 1, @"DYInsStyleTabBar");

label_0x45a550: ;
    r8 = hook_or_fn_0x45686c();
    return hook_or_fn_0x4b5278(r8);

label_0x45a54c: ;
    return (DYVal)DYVal();
}

// [0x45a55c..0x45a5ac] // Keys: DYInsTabBarGlassStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45a55c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTabBarGlassStyle");
    if (!r2) goto label_0x45a59c;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarGlassStyle");
    return (r3 == 3);

label_0x45a59c: ;
    return (DYVal)DYVal();
}

// [0x45a5ac..0x45a5f0] // GlobalBlock struct @ 0x74cfc8 | Keys: DYInsTabBarBlurPercent
DYVal __global_block_invoke_0x45a5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45a5f0(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4c420c(@"DYInsTabBarBlurPercent", ((r1 != 0) ? DYVal(@"仿液态底栏模糊度" ) : DYVal(@"仿液态统一模糊度")), 0, 15);
}

// [0x45a5f0..0x45a61c] // Refs: UIGlassEffect
DYVal hook_or_fn_0x45a5f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x45a610;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);

label_0x45a610: ;
    return v0;
}

// [0x45a61c..0x45a620] // GlobalBlock struct @ 0x74cfe8
DYVal __global_block_invoke_0x45a61c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45a620(arg0, arg1, arg2, arg3);
}

// [0x45a620..0x45a64c] // Refs: NSThread
DYVal hook_or_fn_0x45a620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x45a638;
    return __global_block_invoke_0x45a64c(r1, arg1, arg2, arg3);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x45a64c, arg2, arg3);

label_0x45a638: ;
    return (DYVal)DYVal();
}

// [0x45a64c..0x45a780] // GlobalBlock struct @ 0x74cad8
DYVal __global_block_invoke_0x45a64c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v5, v8;
    r1 = hook_or_fn_0x45a780(v30, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x890500, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x45a764;

label_0x45a694: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x45a6a4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x45a6a4: ;
    r5 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf0c);
    if (!r5) goto label_0x45a74c;
    r6 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf0d);
    r7 = DYMsg(r6, @selector(boolValue));
    if (!r7) goto label_0x45a704;
    r8 = hook_or_fn_0x45a5f0(r6, 0x88bf0d);
    if (!r8) goto label_0x45a704;
    r9 = hook_or_fn_0x45a7c4(r8, 0x88bf0d);

label_0x45a704: ;
    r10 = hook_or_fn_0x457224(v8[0]);
    r11 = DYMsg(r5, @selector(clearMode));
    r12 = DYMsg(r5, @selector(glassRadius));
    r13 = DYMsg(r5, @selector(configureDark:clearStyle:cornerRadius:highlight:), r10, r11, r9, v5);
    r14 = DYMsg(r5, @selector(clearMode));
    r15 = hook_or_fn_0x45a7dc(v8[0], r10, r14, r7);
    if ((0 + 1) < r3) goto label_0x45a698;
    r16 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r16) goto label_0x45a694;
    r17 = hook_or_fn_0x4684d8(r2, r10, &local_0x10, &local_0x50);
    if (stack_chk_guard != v8) goto label_0x45a77c;
    return r17;

label_0x45a77c: ;

label_0x45a698: ;
label_0x45a74c: ;
label_0x45a764: ;
    return (DYVal)DYVal();
}

// [0x45a780..0x45a7c4] // Keys: DYInsFauxGlassStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45a780(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsFauxGlassStyle");
    return (r2 == 1);
}

// [0x45a7c4..0x45a7dc]
DYVal hook_or_fn_0x45a7c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45ae60(arg0, arg1, arg2, arg3);
    return (r1 == 2);
}

// [0x45a7dc..0x45a9bc] // Refs: UIBlurEffect, UIColor
DYVal hook_or_fn_0x45a7dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x38, local_0x8;
    DYVal v0, v2, v3, v30, v5;
    double d8 = 0.0;
    r1 = hook_or_fn_0x45a9bc(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45aa1c(r1, arg1, arg2, arg3);
    if (d8 <= 0.005) goto label_0x45a864;
    if (!arg1) goto label_0x45a8b4;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v30, v5);
    goto label_0x45a8e0;
    r4 = DYMsg(arg0, @selector(setEffect:), 0);
    if (!16) goto label_0x45a984;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, arg3, v30, v5);
    goto label_0x45a9a8;

label_0x45a8b4: ;
    r6 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r7 = DYMsg(arg0, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(arg0, @selector(effect));
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, r6);
    r11 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 11);
    r12 = DYMsg(arg0, @selector(setEffect:), r11);
    r13 = hook_or_fn_0x45aaa0(arg0, arg2, arg3);
    *&local_0x38 = /* weak */ arg0;
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg3);
    goto label_0x45a9b0;

label_0x45a984: ;
    r15 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r16 = DYMsg(arg0, @selector(setBackgroundColor:), r15);
    return arg0;

label_0x45a864: ;
label_0x45a8e0: ;
label_0x45a9a8: ;
label_0x45a9b0: ;
    return (DYVal)DYVal();
}

// [0x45a9bc..0x45aa1c]
DYVal hook_or_fn_0x45a9bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x45aa10;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bcc8, arg2, arg3);
    if (!r1) goto label_0x45aa0c;
    r2 = DYMsg(r1, @selector(stopAnimation:), 1);
    r3 = DYMsg(r1, @selector(finishAnimationAtPosition:), 2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bcc8, 0, 1);

label_0x45aa10: ;
    return arg0;

label_0x45aa0c: ;
    return (DYVal)DYVal();
}

// [0x45aa1c..0x45aaa0] // Keys: DYInsTabBarBlurPercent | Refs: NSUserDefaults
DYVal hook_or_fn_0x45aa1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTabBarBlurPercent");
    if (!r2) goto label_0x45aa74;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarBlurPercent");
    goto label_0x45aa78;

label_0x45aa74: ;
    return r1;

label_0x45aa78: ;
    return (DYVal)DYVal();
}

// [0x45aaa0..0x45ae0c] // Refs: NSArray, NSNumber, NSString, UIVisualEffectView
DYVal hook_or_fn_0x45aaa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8, w1;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x45adec;
    if ((arg2 & 1)) goto label_0x45aaec;
    r3 = hook_or_fn_0x45a5f0(r2, r1, arg2, v30);
    if ((r3 & 1)) goto label_0x45adec;

label_0x45aaec: ;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0x100), 16);
    if (!r5) goto label_0x45ade8;

label_0x45ab8c: ;

label_0x45ab90: ;
    if ((*DYVal(v8)) == (*DYVal(r5))) goto label_0x45aba0;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x45aba0: ;
    r7 = DYMsg(arg0, @selector(contentView));
    if (((v8[0] == r7) & 1)) goto label_0x45ad98;
    r8 = DYMsg(v8[0], @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r9, @selector(containsString:), @"BackdropView");
    if (!r10) goto label_0x45ad64;
    r11 = DYMsg(v8[0], @selector(layer));
    r12 = DYMsg(r11, @selector(valueForKey:), @"filters");
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"filters");
    if (!(r14 & 1)) goto label_0x45ad84;
    r15 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r15) goto label_0x45ad80;

label_0x45ac70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x45ac80;
    r16 = DYCallSDK(objc_enumerationMutation, r12);

label_0x45ac80: ;
    r17 = DYMsg(v8[0], @selector(valueForKey:), @"name");

label_0x45ac9c: ;
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x45acf4;
    r20 = DYMsg(r17, @selector(isEqualToString:), @"gaussianBlur");
    if (!r20) goto label_0x45acf4;
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r22 = DYMsg(v8[0], @selector(setValue:forKey:), r21, @"inputRadius");
    if ((0 + 1) < r15) goto label_0x45ac74;
    goto label_0x45ad1c;
    if (r18 != 1) goto label_0x45adb8;
    r23 = DYCallSDK(objc_begin_catch, r17, r18, r21, @"inputRadius");
    r24 = DYCallSDK(objc_end_catch, r23, r18, r21, @"inputRadius");
    goto label_0x45ac9c;
    r25 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r25) goto label_0x45ac70;
    if (!(1 & 1)) goto label_0x45ad84;
    r26 = DYMsg(v8[0], @selector(layer));
    r27 = DYMsg(r26, @selector(setFilters:), r12);
    goto label_0x45ad8c;

label_0x45ad64: ;
    r28 = DYMsg(r9, @selector(containsString:), @"VisualEffectSubview");
    if (r28) goto label_0x45ad8c;
    goto label_0x45ad94;

label_0x45ad88: ;

label_0x45ad8c: ;
    r29 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r5) goto label_0x45ab90;
    goto label_0x45add4;
    goto label_0x45adb8;
    goto label_0x45adb8;
    goto label_0x45adb8;
    goto label_0x45adb8;

label_0x45adb8: ;
    if (w1 != 1) goto label_0x45ae08;
    r30 = DYCallSDK(objc_begin_catch);
    r31 = DYCallSDK(objc_end_catch, r30);
    if (!(0 & 1)) goto label_0x45ad88;
    goto label_0x45ad8c;
    r32 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0x100), 16);
    if (r32) goto label_0x45ab8c;
    if (stack_chk_guard != r32) goto label_0x45ae04;
    return arg0;

label_0x45ae04: ;

label_0x45ae08: ;
    r33 = __Unwind_Resume();

label_0x45ac74: ;
label_0x45acf4: ;
label_0x45ad1c: ;
label_0x45ad80: ;
label_0x45ad84: ;
label_0x45ad94: ;
label_0x45ad98: ;
label_0x45add4: ;
label_0x45ade8: ;
label_0x45adec: ;
    return (DYVal)DYVal();
}

// [0x45ae0c..0x45ae60]
DYVal hook_or_fn_0x45ae0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x45ae54;
    r1 = DYMsg(*(arg0 + 0x20), @selector(effect));
    if (!r1) goto label_0x45ae54;
    r2 = hook_or_fn_0x45aa1c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x45aaa0(*(arg0 + 0x20), arg0[0x28], arg0[0x29], arg3);

label_0x45ae54: ;
    return *(arg0 + 0x20);
}

// [0x45ae60..0x45aef4] // Keys: DYInsTabBarForceFauxGlass, DYInsTabBarGlassStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ae60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTabBarGlassStyle");
    if (!r2) goto label_0x45aeb8;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarGlassStyle");
    if (r3 == 3) goto label_0x45aee4;
    r4 = hook_or_fn_0x45a5f0(r3, arg1, @"DYInsTabBarGlassStyle", arg3);
    if (!r4) goto label_0x45aeb8;
    goto label_0x45aee4;

label_0x45aeb8: ;
    r5 = hook_or_fn_0x45a5f0();
    if (!(r5 & 1)) goto label_0x45aed4;
    r6 = DYMsg(r1, @selector(boolForKey:), @"DYInsTabBarForceFauxGlass");
    goto label_0x45aee4;

label_0x45aed4: ;
    r7 = hook_or_fn_0x45a780();
    return ((r7 == 0) ? 1 : (1 + 1));

label_0x45aee4: ;
    return (DYVal)DYVal();
}

// [0x45aef4..0x45af4c] // GlobalBlock struct @ 0x74cf88 | Keys: DYInsFauxGlassStyle
DYVal __global_block_invoke_0x45aef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsFauxGlassStyle", @"低系统仿液态样式", @[@"仿液态清透版", @"仿液态高光版"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45af4c, @[@"仿液态清透版", @"仿液态高光版"], arg3);
    return r1;
}

// [0x45af4c..0x45af50] // GlobalBlock struct @ 0x74cfa8
DYVal __global_block_invoke_0x45af4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45a620(arg0, arg1, arg2, arg3);
}

// [0x45af50..0x45af74] // GlobalBlock struct @ 0x74cf28 | Keys: DYInsTabBarOrder
DYVal __global_block_invoke_0x45af50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsTabBarOrder", @"Ins 底栏排序", @"长按排序", __global_block_0x45af74);
}

// [0x45af74..0x45afac] // GlobalBlock struct @ 0x74cf48 | Keys: DYInsTabBarOrder
DYVal __global_block_invoke_0x45af74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4abb8c(arg2, @"Ins 底栏排序", @"DYInsTabBarOrder", @[@"home", @"friends", @"message", @"search", @"me"]);
}

// [0x45afac..0x45afb0] // GlobalBlock struct @ 0x74cf68
DYVal __global_block_invoke_0x45afac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
}

// [0x45afb0..0x45afd4] // GlobalBlock struct @ 0x74cec8 | Keys: DYInsDuoDockOrder
DYVal __global_block_invoke_0x45afb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDuoDockOrder", @"Duo 侧边栏排序", @"长按排序", __global_block_0x45afd4);
}

// [0x45afd4..0x45b00c] // GlobalBlock struct @ 0x74cee8 | Keys: DYInsDuoDockOrder
DYVal __global_block_invoke_0x45afd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4abb8c(arg2, @"Duo 侧边栏排序", @"DYInsDuoDockOrder", @[@"home", @"friends", @"publish", @"message", @"me"]);
}

// [0x45b00c..0x45b010] // GlobalBlock struct @ 0x74cf08
DYVal __global_block_invoke_0x45b00c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x45b010..0x45b034] // GlobalBlock struct @ 0x74ce88 | Keys: DYInsDuoDockLiveAdjust
DYVal __global_block_invoke_0x45b010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDuoDockLiveAdjust", @"Duo 侧边栏实时调节（左右/缩放/XY）", @"展开微调", __global_block_0x45b034);
}

// [0x45b034..0x45b074] // GlobalBlock struct @ 0x74cea8
DYVal __global_block_invoke_0x45b034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg2;
}

// [0x45b074..0x45b0d8] // GlobalBlock struct @ 0x74ce48 | Keys: DYInsDuoExtraSearchBtn
DYVal __global_block_invoke_0x45b074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsDuoExtraSearchBtn", @"侧栏独立搜索按钮", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b0d8, 0, arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x45b0d8, 0, arg3);
    return r1;
}

// [0x45b0d8..0x45b0dc] // GlobalBlock struct @ 0x74ce68
DYVal __global_block_invoke_0x45b0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x45b0dc..0x45b134] // GlobalBlock struct @ 0x74ce08 | Keys: DYInsDuoExtraBtnPosition
DYVal __global_block_invoke_0x45b0dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDuoExtraBtnPosition", @"侧边栏独立按钮位置", @[@"侧边栏下方", @"侧边栏上方"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b134, @[@"侧边栏下方", @"侧边栏上方"], arg3);
    return r1;
}

// [0x45b134..0x45b138] // GlobalBlock struct @ 0x74ce28
DYVal __global_block_invoke_0x45b134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x45b138..0x45b190] // GlobalBlock struct @ 0x74cdc8 | Keys: DYInsDuoExtraBtnAction
DYVal __global_block_invoke_0x45b138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDuoExtraBtnAction", @"侧边栏独立按钮", @[@"搜索", @"打开插件设置", @"DYins 工具箱", @"隐藏此按钮"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b190, @[@"搜索", @"打开插件设置", @"DYins 工具箱", @"隐藏此按钮"], arg3);
    return r1;
}

// [0x45b190..0x45b1a4] // GlobalBlock struct @ 0x74cde8
DYVal __global_block_invoke_0x45b190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x45b1a4..0x45b1fc] // GlobalBlock struct @ 0x74cd88 | Keys: DYInsDuoDockSide
DYVal __global_block_invoke_0x45b1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDuoDockSide", @"Duo 侧边栏停靠方向", @[@"右侧", @"左侧", @"陀螺仪（正向）", @"陀螺仪（反向）"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b1fc, @[@"右侧", @"左侧", @"陀螺仪（正向）", @"陀螺仪（反向）"], arg3);
    return r1;
}

// [0x45b1fc..0x45b200] // GlobalBlock struct @ 0x74cda8
DYVal __global_block_invoke_0x45b1fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x45b200..0x45b258] // GlobalBlock struct @ 0x74cd48 | Keys: DYInsDuoDockIconStyle
DYVal __global_block_invoke_0x45b200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDuoDockIconStyle", @"Duo 侧边栏图标风格", @[@"Ins 风格", @"圆润实心风", @"极简线框风"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b258, @[@"Ins 风格", @"圆润实心风", @"极简线框风"], arg3);
    return r1;
}

// [0x45b258..0x45b25c] // GlobalBlock struct @ 0x74cd68
DYVal __global_block_invoke_0x45b258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x45b25c..0x45b354] // GlobalBlock struct @ 0x74cd28 | Keys: DYInsTabBarGlassStyle, DYInsTabBarUnifiedMode | Refs: NSUserDefaults
DYVal __global_block_invoke_0x45b25c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = hook_or_fn_0x45b354(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45b290;
    goto label_0x45b2d4;

label_0x45b290: ;
    r3 = hook_or_fn_0x45a55c();
    if (!(r3 & 1)) goto label_0x45b2a0;
    goto label_0x45b2d4;

label_0x45b2a0: ;
    r4 = hook_or_fn_0x45b3a4();
    if (!r4) goto label_0x45b2c8;
    r5 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarGlassStyle");
    if ((r5 - 1) > 3) goto label_0x45b2d0;
    goto label_0x45b2d4;

label_0x45b2c8: ;
    goto label_0x45b2d4;

label_0x45b2d0: ;

label_0x45b2d4: ;
    r6 = DYMsg(r1, @selector(setInteger:forKey:), v2, @"DYInsTabBarUnifiedMode");
    r7 = hook_or_fn_0x4c37e0(@"DYInsTabBarUnifiedMode", @"悬浮液态玻璃", @[@"关闭", @"ins底栏液态", @"ins清透底栏", @"ins仿液态清透底栏", @"ins仿液态高光底栏", @"Duo 样式侧边栏", @"普通液态玻璃"], @"DYInsTabBarUnifiedMode");
    r8 = DKSettingsAttachOnChangeBlock(r7, &local_0x8, @[@"关闭", @"ins底栏液态", @"ins清透底栏", @"ins仿液态清透底栏", @"ins仿液态高光底栏", @"Duo 样式侧边栏", @"普通液态玻璃"], @"DYInsTabBarUnifiedMode");
    r9 = hook_or_fn_0x4c31dc(r8, &local_0x8, @[@"关闭", @"ins底栏液态", @"ins清透底栏", @"ins仿液态清透底栏", @"ins仿液态高光底栏", @"Duo 样式侧边栏", @"普通液态玻璃"], @"DYInsTabBarUnifiedMode");
    return r7;
}

// [0x45b354..0x45b3a4] // Keys: DYInsTabBarGlassStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45b354(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTabBarGlassStyle");
    if (!r2) goto label_0x45b394;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarGlassStyle");
    return (r3 == 5);

label_0x45b394: ;
    return (DYVal)DYVal();
}

// [0x45b3a4..0x45b470] // Keys: DYInsStyleTabBar, DYInsTabBarUnifiedMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x45b3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x45a55c(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45b40c;
    r2 = hook_or_fn_0x45b354(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x45b40c;
    r3 = hook_or_fn_0x3812a4(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x45b40c;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(objectForKey:), @"DYInsStyleTabBar");
    if (!r5) goto label_0x45b41c;
    r6 = DYMsg(r4, @selector(boolForKey:), @"DYInsStyleTabBar");
    goto label_0x45b45c;

label_0x45b40c: ;

label_0x45b410: ;
    return 0;

label_0x45b41c: ;
    r7 = DYMsg(r4, @selector(objectForKey:), @"DYInsTabBarUnifiedMode");
    if (!r7) goto label_0x45b450;
    r8 = DYMsg(r4, @selector(integerForKey:), @"DYInsTabBarUnifiedMode");
    if (!r8) goto label_0x45b468;

label_0x45b450: ;
    r9 = hook_or_fn_0x4509e8(@"DYInsStyleTabBar");

label_0x45b45c: ;
    goto label_0x45b410;

label_0x45b468: ;
    goto label_0x45b460;

label_0x45b460: ;
    return (DYVal)DYVal();
}

// [0x45b470..0x45b59c] // Keys: DYInsStyleTabBar, DYInsTabBarGlassStyle, DYInsTabBarUnifiedMode | Refs: NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x45b470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2, v3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarUnifiedMode");
    if (r2 > 6) goto label_0x45b4d8;
    return ((0x45b4cc + (DYVal(0x5c23ce)[r2] << 2)))(arg0[0x20], arg1, @"DYInsTabBarUnifiedMode", arg3);
    goto label_0x45b510;
    r3 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 1, @"DYInsStyleTabBar");
    goto label_0x45b530;
    r4 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 1, @"DYInsStyleTabBar");
    goto label_0x45b530;

label_0x45b510: ;
    r5 = DYMsg(v0, @selector(setBool:forKey:), v2, v3);
    goto label_0x45b530;
    r6 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleTabBar");

label_0x45b530: ;
    r7 = DYMsg(v0, @selector(setInteger:forKey:), v2, v3);
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(setHomeDockEnabled:), 0);
    if ((0 & 1)) goto label_0x45b55c;
    r10 = DYMsg(r8, @selector(setFloatingTabBarEnabled:), 0);
    r11 = DYMsg(arg0[0x20], @selector(synchronize));
    r12 = hook_or_fn_0x45a620(r11, 0);
    r13 = hook_or_fn_0x4684d8(r12, 0);
    r14 = hook_or_fn_0x3e3b2c(r13, 0);
    r15 = hook_or_fn_0x487404(r14, 0);
    return hook_or_fn_0x4b5278(r15, 0);
    r16 = DYMsg(r15, @selector(setBool:forKey:), 0, @"DYInsStyleTabBar");
    r17 = DYMsg(arg0[0x20], @selector(setInteger:forKey:), 5, @"DYInsTabBarGlassStyle");
    r18 = hook_or_fn_0x05115c(r17, 5, @"DYInsTabBarGlassStyle");
    goto label_0x45b538;

label_0x45b4d8: ;
label_0x45b538: ;
label_0x45b55c: ;
    return (DYVal)DYVal();
}

// [0x45b59c..0x45b5d0] // GlobalBlock struct @ 0x74cce8 | Keys: DYInsTabBarIdleShrinkSize
DYVal __global_block_invoke_0x45b59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsTabBarIdleShrinkSize", @"底栏收缩后大小", 0, 36);
}

// [0x45b5d0..0x45b5d4] // GlobalBlock struct @ 0x74cd08
DYVal __global_block_invoke_0x45b5d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
}

// [0x45b5d4..0x45b62c] // GlobalBlock struct @ 0x74cca8 | Keys: DYInsTabBarIdleShrinkMode
DYVal __global_block_invoke_0x45b5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsTabBarIdleShrinkMode", @"底栏收缩后显示为", @[@"当前页图标", @"我的头像", @"首页图标", @"Reels 图标", @"私信图标", @"搜索图标", @"我的图标"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b62c, @[@"当前页图标", @"我的头像", @"首页图标", @"Reels 图标", @"私信图标", @"搜索图标", @"我的图标"], arg3);
    return r1;
}

// [0x45b62c..0x45b630] // GlobalBlock struct @ 0x74ccc8
DYVal __global_block_invoke_0x45b62c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
}

// [0x45b630..0x45b688] // GlobalBlock struct @ 0x74cc68 | Keys: DYInsTabBarIdleShrinkPos
DYVal __global_block_invoke_0x45b630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsTabBarIdleShrinkPos", @"底栏收缩停靠位置", @[@"中间", @"左侧", @"右侧"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b688, @[@"中间", @"左侧", @"右侧"], arg3);
    return r1;
}

// [0x45b688..0x45b68c] // GlobalBlock struct @ 0x74cc88
DYVal __global_block_invoke_0x45b688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
}

// [0x45b68c..0x45b6c0] // GlobalBlock struct @ 0x74cc28 | Keys: DYInsTabBarIdleShrinkSec
DYVal __global_block_invoke_0x45b68c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsTabBarIdleShrinkSec", @"底栏无操作自动收缩", 0, 0);
}

// [0x45b6c0..0x45b6d4] // GlobalBlock struct @ 0x74cc48
DYVal __global_block_invoke_0x45b6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x45b6d4..0x45b6e8] // GlobalBlock struct @ 0x74cc08 | Keys: DYInsStyleTabBarScrollShrink
DYVal __global_block_invoke_0x45b6d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleTabBarScrollShrink", @"底栏滚动自动收缩", arg2, arg3);
}

// [0x45b6e8..0x45b6fc] // GlobalBlock struct @ 0x74cbe8 | Keys: DYInsStyleTabBarHaptic
DYVal __global_block_invoke_0x45b6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleTabBarHaptic", @"底栏触觉震动反馈", arg2, arg3);
}

// [0x45b6fc..0x45b744] // GlobalBlock struct @ 0x74cbc8 | Keys: DYInsStyleTabBar
DYVal __global_block_invoke_0x45b6fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x459150(@"DYInsStyleTabBar", @"悬浮液态玻璃底栏", arg2, arg3);
    r2 = hook_or_fn_0x4c31dc(r1, @"悬浮液态玻璃底栏", arg2, arg3);
    return r1;
}

// [0x45b744..0x45b758] // GlobalBlock struct @ 0x74cba8 | Keys: DYInsStyleBottomBlur
DYVal __global_block_invoke_0x45b744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleBottomBlur", @"全屏底部模糊", arg2, arg3);
}

// [0x45b758..0x45b7bc] // GlobalBlock struct @ 0x74cb68 | Keys: DYInsStyleEnabled
DYVal __global_block_invoke_0x45b758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleEnabled", @"启用 Instagram 样式", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45b7bc, 0, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, __global_block_0x45b7bc, 0, arg3);
    return r1;
}

// [0x45b7bc..0x45b7c0] // GlobalBlock struct @ 0x74cb88
DYVal __global_block_invoke_0x45b7bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x45b7c0..0x45b848] // GlobalBlock struct @ 0x74ddf8 | Refs: NSDictionary, NSMutableDictionary
DYVal __global_block_invoke_0x45b7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x45b848(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithContentsOfFile:), r1);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, r1, arg3);
    if (!(r4 & 1)) goto label_0x45b810;
    r5 = DYMsg(r2, @selector(mutableCopy));
    goto label_0x45b824;

label_0x45b810: ;
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x890558 = r6;
    return r2;

label_0x45b824: ;
    return (DYVal)DYVal();
}

// [0x45b848..0x45b894]
DYVal hook_or_fn_0x45b848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890570 != -1) goto label_0x45b87c;

label_0x45b864: ;
    return g_data_0x890568;

label_0x45b87c: ;
    r1 = DYCallSDK(dispatch_once, 0x890570, __global_block_0x45b894);
    goto label_0x45b864;
    return (DYVal)DYVal();
}

// [0x45b894..0x45b944] // GlobalBlock struct @ 0x74de18 | Refs: NSFileManager
DYVal __global_block_invoke_0x45b894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 14, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYins");
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    r6 = DYMsg(r3, @selector(stringByAppendingPathComponent:), @"prefs_mirror.plist");
    g_data_0x890568 = r6;
    return r2;
}

// [0x45b944..0x45b95c] // GlobalBlock struct @ 0x74dd88
DYVal __global_block_invoke_0x45b944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45b95c(0, arg1, arg2, arg3);
    return hook_or_fn_0x45a620(r1, arg1, arg2, arg3);
}

// [0x45b95c..0x45b9f4] // Refs: NSThread
DYVal hook_or_fn_0x45b95c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v0, v8, v9;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x45b9cc;
    r2 = hook_or_fn_0x457224(0, arg1, arg2, arg3);
    if ((arg0 & 1)) goto label_0x45b994;
    if (g_data_0x88ad40 == r2) goto label_0x45b9ec;

label_0x45b994: ;
    *(v9 + 0xd40) = v8;
    if ((g_data_0x88bcca & 1)) goto label_0x45b9ec;
    g_data_0x88bcca = 1;
    r3 = DYCallSDK(dispatch_time, 0, 0x2faf080);
    return DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x45b9fc);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, __global_block_0x45b9fc);

label_0x45b9ec: ;
    return v0;

label_0x45b9cc: ;
    return (DYVal)DYVal();
}

// [0x45b9f4..0x45b9fc]
DYVal hook_or_fn_0x45b9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45b95c(arg0[0x20], arg1, arg2, arg3);
}

// [0x45b9fc..0x45ba44] // GlobalBlock struct @ 0x74dda8 | Keys: DYInsThemeDidChangeNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x45b9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    g_data_0x88bcca = 0;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsThemeDidChangeNotification", 0);
    r3 = hook_or_fn_0x45686c(r1, arg1, @"DYInsThemeDidChangeNotification", 0);
    return hook_or_fn_0x45a620(r3, arg1, @"DYInsThemeDidChangeNotification", 0);
}

// [0x45ba44..0x45ba84] // GlobalBlock struct @ 0x74cb48 | Refs: UIWindow
DYVal __global_block_invoke_0x45ba44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIWindow"), arg1, arg2, arg3);
    return hook_or_fn_0x458398(DYCallSDK(objc_getClass, "UIWindow"), @selector(traitCollectionDidChange:), &hook_or_fn_0x45ba84, 0x890520);
}

// [0x45ba84..0x45baec] // Refs: NSThread
DYVal hook_or_fn_0x45ba84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x890528)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg2) goto label_0x45bae0;
    if (!r1) goto label_0x45bae0;
    r2 = DYMsg(arg0, @selector(traitCollection));
    r3 = DYMsg(r2, @selector(userInterfaceStyle));
    r4 = DYMsg(arg2, @selector(userInterfaceStyle));
    if (r3 == r4) goto label_0x45bae0;
    r5 = hook_or_fn_0x45b95c(1, arg1, arg2, arg3);

label_0x45bae0: ;
    return arg2;
}

// [0x45baec..0x45bbe0] // Keys: DYIns, dai_ | Refs: NSString
DYVal hook_or_fn_0x45baec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45bbb8;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x45bbb8;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"DYIns");
    if ((r4 & 1)) goto label_0x45bbb0;
    r5 = DYMsg(arg0, @selector(hasPrefix:), @"DYK");
    if ((r5 & 1)) goto label_0x45bbb0;
    r6 = DYMsg(arg0, @selector(hasPrefix:), @"DK");
    if ((r6 & 1)) goto label_0x45bbb0;
    r7 = DYMsg(arg0, @selector(hasPrefix:), @"DAI");
    if ((r7 & 1)) goto label_0x45bbb0;
    r8 = DYMsg(arg0, @selector(hasPrefix:), @"dai_");
    if ((r8 & 1)) goto label_0x45bbb0;
    r9 = DYMsg(arg0, @selector(hasPrefix:), @"DIIns");
    if ((r9 & 1)) goto label_0x45bbb0;
    r10 = DYMsg(arg0, @selector(hasPrefix:), @"DIX");
    if ((r10 & 1)) goto label_0x45bbb0;
    r11 = DYMsg(arg0, @selector(hasPrefix:), @"DITg");
    if ((r11 & 1)) goto label_0x45bbb0;
    r12 = DYMsg(arg0, @selector(hasPrefix:), @"DITopDrop");
    if ((r12 & 1)) goto label_0x45bbb0;
    r13 = DYMsg(arg0, @selector(hasPrefix:), @"DIExtra");
    if (!(r13 & 1)) goto label_0x45bbcc;

label_0x45bbb0: ;
    goto label_0x45bbbc;

label_0x45bbb8: ;
    return 0;

label_0x45bbcc: ;
    r14 = DYMsg(arg0, @selector(hasPrefix:), @"DIProfile");
    goto label_0x45bbbc;

label_0x45bbbc: ;
    return (DYVal)DYVal();
}

// [0x45bbe0..0x45bcb0] // Keys: DYInsHomeSeenHistoryIDs
DYVal hook_or_fn_0x45bbe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if ((g_data_0x88bf0f & 1)) goto label_0x45bc98;
    r1 = hook_or_fn_0x45baec(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45bc98;
    r2 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsHomeSeenHistoryIDs");
    if ((r2 & 1)) goto label_0x45bc98;
    r3 = hook_or_fn_0x4584fc(r2, arg1, @"DYInsHomeSeenHistoryIDs", arg3);
    r4 = DYCallSDK(objc_sync_enter, r3, arg1, @"DYInsHomeSeenHistoryIDs", arg3);
    r5 = hook_or_fn_0x4584fc(r4, arg1, @"DYInsHomeSeenHistoryIDs", arg3);
    if (!arg1) goto label_0x45bc54;
    r6 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), arg1, arg0);
    goto label_0x45bc5c;
    r7 = DYMsg(r5, @selector(removeObjectForKey:), arg0);
    r8 = hook_or_fn_0x4584fc(r5, arg1, arg0, arg0);
    r9 = hook_or_fn_0x45b848(r8, arg1, arg0, arg0);
    r10 = DYMsg(r8, @selector(writeToFile:atomically:), r9, 1);
    r11 = DYCallSDK(objc_sync_exit, r3, arg1, r9, 1);
    return arg0;
    r12 = DYCallSDK(objc_sync_exit, r3, arg1, r9, 1);
    r13 = __Unwind_Resume(arg0, arg1, r9, 1);

label_0x45bc54: ;
label_0x45bc5c: ;
label_0x45bc98: ;
    return (DYVal)DYVal();
}

// [0x45bcb0..0x45bcb4] // GlobalBlock struct @ 0x74de38
DYVal __global_block_invoke_0x45bcb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYins_HookGate_FlushDeferredModules(arg0, arg1, arg2, arg3);
}

// [0x45bcb4..0x45bcdc] // Keys: DYInsStyleBottomBlur
DYVal hook_or_fn_0x45bcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45bcd4;
    return hook_or_fn_0x4509e8(@"DYInsStyleBottomBlur", arg1, arg2, arg3);

label_0x45bcd4: ;
    return v0;
}

// [0x45bcdc..0x45bd14]
DYVal hook_or_fn_0x45bcdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4577a4(arg0, arg1, arg2, arg3);
    if (r1 == 1) goto label_0x45bd00;
    if (r1 != 2) goto label_0x45bd0c;
    goto label_0x45bd04;

label_0x45bd00: ;

label_0x45bd04: ;
    return v0;

label_0x45bd0c: ;
    return hook_or_fn_0x4578bc();
}

// [0x45bd14..0x45bd90] // Keys: DYInsXStyleActionGlass | Refs: NSUserDefaults
DYVal hook_or_fn_0x45bd14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsXStyleActionGlass");
    if (!r2) goto label_0x45bd78;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsXStyleActionGlass");
    goto label_0x45bd7c;

label_0x45bd78: ;
    return 0;

label_0x45bd7c: ;
    return (DYVal)DYVal();
}

// [0x45bd90..0x45bdcc] // Keys: DYInsDuoDockIconStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45bd90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDuoDockIconStyle");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x45bdcc..0x45be08] // Keys: DYInsDuoDockSide | Refs: NSUserDefaults
DYVal hook_or_fn_0x45bdcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDuoDockSide");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x45be08..0x45be44] // Keys: DYInsXStyleAvatarStoryRing | Refs: NSUserDefaults
DYVal hook_or_fn_0x45be08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsXStyleAvatarStoryRing");
    return r2;
}

// [0x45be44..0x45bec4] // Keys: DYInsDuoDockScale | Refs: NSUserDefaults
DYVal hook_or_fn_0x45be44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDuoDockScale");
    if (!r2) goto label_0x45beb0;
    r3 = DYMsg(r1, @selector(doubleForKey:), @"DYInsDuoDockScale");
    goto label_0x45beb4;

label_0x45beb0: ;
    return r1;

label_0x45beb4: ;
    return (DYVal)DYVal();
}

// [0x45bec4..0x45bf40] // Keys: DYInsDuoDockOffsetX | Refs: NSUserDefaults
DYVal hook_or_fn_0x45bec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDuoDockOffsetX");
    if (!r2) goto label_0x45bf2c;
    r3 = DYMsg(r1, @selector(doubleForKey:), @"DYInsDuoDockOffsetX");
    goto label_0x45bf30;

label_0x45bf2c: ;
    return r1;

label_0x45bf30: ;
    return (DYVal)DYVal();
}

// [0x45bf40..0x45bfb4] // Keys: DYInsDuoDockOffsetY | Refs: NSUserDefaults
DYVal hook_or_fn_0x45bf40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDuoDockOffsetY");
    if (!r2) goto label_0x45bfa0;
    r3 = DYMsg(r1, @selector(doubleForKey:), @"DYInsDuoDockOffsetY");
    goto label_0x45bfa4;

label_0x45bfa0: ;
    return r1;

label_0x45bfa4: ;
    return (DYVal)DYVal();
}

// [0x45bfb4..0x45c014] // Keys: DYInsDuoExtraBtnAction | Refs: NSUserDefaults
DYVal hook_or_fn_0x45bfb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDuoExtraBtnAction");
    if (!r2) goto label_0x45c004;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsDuoExtraBtnAction");
    return ((r3 < 4) ? DYVal(r3 ) : DYVal(0));

label_0x45c004: ;
    return (DYVal)DYVal();
}

// [0x45c014..0x45c054] // Keys: DYInsDuoDockAutoCollapse | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDuoDockAutoCollapse");
    return ((@selector(iconOnlyMode) < 30) ? @selector(iconOnlyMode) : 30);
}

// [0x45c054..0x45c090] // Keys: DYInsXStyleMusicDiscPos | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsXStyleMusicDiscPos");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x45c090..0x45c1e4] // Refs: UIImageView
DYVal hook_or_fn_0x45c090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal w1;
    if (!arg0) goto label_0x45c1a0;
    r1 = DYMsg(arg0, @selector(valueForKey:), @"ownerImageView");
    r2 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"ownerImageView", arg3);
    if (!(r3 & 1)) goto label_0x45c10c;
    r4 = DYMsg(r1, @selector(image));
    if (!r4) goto label_0x45c10c;
    r5 = DYMsg(r1, @selector(image));
    goto label_0x45c190;

label_0x45c110: ;
    r6 = DYMsg(arg0, @selector(valueForKey:), @"musicButton");
    if (!r6) goto label_0x45c19c;
    r7 = DYMsg(r6, @selector(valueForKey:), @"ownerImageView");
    r8 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"ownerImageView");
    if (!(r9 & 1)) goto label_0x45c198;
    r10 = DYMsg(r7, @selector(image));
    if (!r10) goto label_0x45c198;
    r11 = DYMsg(r7, @selector(image));
    goto label_0x45c1a4;

label_0x45c1a0: ;
    return 0;
    goto label_0x45c1b8;

label_0x45c1b8: ;
    if (w1 != 1) goto label_0x45c1e0;
    r12 = DYCallSDK(objc_begin_catch);
    r13 = DYCallSDK(objc_end_catch, r12);
    goto label_0x45c1a0;
    if (w1 != 1) goto label_0x45c1e0;
    r14 = DYCallSDK(objc_begin_catch, r13);
    r15 = DYCallSDK(objc_end_catch, r14);
    goto label_0x45c110;

label_0x45c1e0: ;
    r16 = __Unwind_Resume();

label_0x45c10c: ;
label_0x45c190: ;
label_0x45c198: ;
label_0x45c19c: ;
label_0x45c1a4: ;
    return (DYVal)DYVal();
}

// [0x45c1e4..0x45c3d0]
DYVal hook_or_fn_0x45c1e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8, w1;
    if (!arg0) goto label_0x45c2dc;
    r1 = DYMsg(arg0, @selector(valueForKey:), @"music");
    if (!r1) goto label_0x45c2f8;
    r2 = DYMsg(@[@"coverHD", @"coverLarge", @"coverMedium", @"coverThumb", @"coverURL", @"avatarLarge", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r2) goto label_0x45c2f8;

label_0x45c244: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x45c254;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"coverHD", @"coverLarge", @"coverMedium", @"coverThumb", @"coverURL", @"avatarLarge", @"avatarMedium", @"avatarThumb"]);
    r4 = DYMsg(r1, @selector(valueForKey:), (*DYVal(v8))[0]);

label_0x45c26c: ;
    r5 = hook_or_fn_0x45c3d0(r4);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x45c290;

label_0x45c290: ;
    if (!(r6 == 0)) goto label_0x45c3ac;
    if ((0 + 1) < r2) goto label_0x45c248;
    goto label_0x45c2c8;
    if (w1 != 1) goto label_0x45c3cc;
    r7 = DYCallSDK(objc_begin_catch, r4);
    r8 = DYCallSDK(objc_end_catch, r7);
    goto label_0x45c26c;

label_0x45c2c8: ;
    r9 = DYMsg(@[@"coverHD", @"coverLarge", @"coverMedium", @"coverThumb", @"coverURL", @"avatarLarge", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r9) goto label_0x45c2f8;
    goto label_0x45c244;

label_0x45c2dc: ;
    goto label_0x45c3b0;
    if (w1 != 1) goto label_0x45c3cc;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);
    r12 = DYMsg(@[@"video.cover", @"author.avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r12) goto label_0x45c3a8;

label_0x45c31c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x45c32c;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"video.cover", @"author.avatarThumb"]);
    r14 = DYMsg(arg0, @selector(valueForKeyPath:), (*DYVal(v8))[0]);
    r15 = hook_or_fn_0x45c3d0(r14, (*DYVal(v8))[0]);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x45c364;

label_0x45c364: ;
    if (!(r16 == 0)) goto label_0x45c3ac;
    if ((0 + 1) < r12) goto label_0x45c320;
    goto label_0x45c39c;
    goto label_0x45c388;

label_0x45c388: ;
    if (w1 != 1) goto label_0x45c3cc;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x45c378;
    r19 = DYMsg(@[@"video.cover", @"author.avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r19) goto label_0x45c31c;

label_0x45c3a8: ;
    if (stack_chk_guard != v8) goto label_0x45c3c8;
    return 0;

label_0x45c3c8: ;

label_0x45c3cc: ;
    r20 = __Unwind_Resume();

label_0x45c248: ;
label_0x45c254: ;
label_0x45c2f8: ;
label_0x45c320: ;
label_0x45c32c: ;
label_0x45c378: ;
label_0x45c39c: ;
label_0x45c3ac: ;
label_0x45c3b0: ;
    return (DYVal)DYVal();
}

// [0x45c3d0..0x45c5d0] // Refs: NSArray, NSString
DYVal hook_or_fn_0x45c3d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8, w1;
    if (!arg0) goto label_0x45c59c;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45c434;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"http://");
    if ((r3 & 1)) goto label_0x45c42c;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"https://");
    if (!r4) goto label_0x45c5a4;

label_0x45c42c: ;
    goto label_0x45c5a8;
    r5 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"playerURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r5) goto label_0x45c59c;

label_0x45c468: ;

label_0x45c46c: ;
    if ((*DYVal(v8)) == (*DYVal(r5))) goto label_0x45c484;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"playerURLList"]);

label_0x45c484: ;
    r7 = DYMsg(arg0, @selector(valueForKey:), v8[0]);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, v8[0]);
    if (!(r9 & 1)) goto label_0x45c52c;
    r10 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r10) goto label_0x45c520;

label_0x45c4cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x45c4dc;
    r11 = DYCallSDK(objc_enumerationMutation, r7);
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r12);
    if (!(r13 & 1)) goto label_0x45c50c;
    r14 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"http://");
    if ((r14 & 1)) goto label_0x45c534;
    r15 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"https://");
    if (r15) goto label_0x45c534;
    if ((0 + 1) < r10) goto label_0x45c4d0;
    r16 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r16) goto label_0x45c4cc;

label_0x45c520: ;
    goto label_0x45c53c;
    goto label_0x45c54c;
    if (!0) goto label_0x45c5b0;

label_0x45c54c: ;
    if ((0 + 1) < r5) goto label_0x45c46c;
    goto label_0x45c580;
    goto label_0x45c56c;
    goto label_0x45c56c;
    goto label_0x45c56c;

label_0x45c56c: ;
    if (w1 != 1) goto label_0x45c5cc;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x45c54c;
    r19 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"playerURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r19) goto label_0x45c468;

label_0x45c59c: ;
    goto label_0x45c5b0;

label_0x45c5a4: ;
    if (stack_chk_guard != v8) goto label_0x45c5c8;
    return 0;

label_0x45c5c8: ;

label_0x45c5cc: ;
    r20 = __Unwind_Resume();

label_0x45c434: ;
label_0x45c4d0: ;
label_0x45c4dc: ;
label_0x45c50c: ;
label_0x45c52c: ;
label_0x45c534: ;
label_0x45c53c: ;
label_0x45c580: ;
label_0x45c5a8: ;
label_0x45c5b0: ;
    return (DYVal)DYVal();
}

// [0x45c5d0..0x45c600] // Keys: DYInsStyleTabBarHaptic
DYVal hook_or_fn_0x45c5d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45c5e8;
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x45c5f8;

label_0x45c5e8: ;
    return hook_or_fn_0x4509e8(@"DYInsStyleTabBarHaptic");

label_0x45c5f8: ;
    return v0;
}

// [0x45c600..0x45c628] // Keys: DYInsStyleTabBarScrollShrink
DYVal hook_or_fn_0x45c600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45c620;
    return hook_or_fn_0x4509e8(@"DYInsStyleTabBarScrollShrink", arg1, arg2, arg3);

label_0x45c620: ;
    return v0;
}

// [0x45c628..0x45c678] // Keys: DYInsTabBarIdleShrinkSec | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45c66c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(integerForKey:), @"DYInsTabBarIdleShrinkSec");
    goto label_0x45c670;

label_0x45c66c: ;

label_0x45c670: ;
    return v0;
}

// [0x45c678..0x45c6b4] // Keys: DYInsTabBarIdleShrinkPos | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarIdleShrinkPos");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x45c6b4..0x45c6f4] // Keys: DYInsTabBarIdleShrinkMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c6b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsTabBarIdleShrinkMode");
    return ((r2 < 7) ? DYVal(r2 ) : DYVal(0));
}

// [0x45c6f4..0x45c768] // Keys: DYInsTabBarIdleShrinkSize | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c6f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTabBarIdleShrinkSize");
    if (!r2) goto label_0x45c754;
    r3 = DYMsg(r1, @selector(doubleForKey:), @"DYInsTabBarIdleShrinkSize");
    goto label_0x45c758;
    return r1;

label_0x45c754: ;
label_0x45c758: ;
    return (DYVal)DYVal();
}

// [0x45c768..0x45c78c]
DYVal hook_or_fn_0x45c768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x45a5f0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45c784;
    r2 = hook_or_fn_0x45ae60(r1, arg1, arg2, arg3);

label_0x45c784: ;
    return v0;
}

// [0x45c78c..0x45c7b8]
DYVal hook_or_fn_0x45c78c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x45a5f0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45c7ac;
    r2 = hook_or_fn_0x45ae60(r1, arg1, arg2, arg3);
    goto label_0x45c7b0;

label_0x45c7ac: ;

label_0x45c7b0: ;
    return v0;
}

// [0x45c7b8..0x45c7f0] // Keys: DYInsStyleHomeFeed | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c7b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45c7e8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsStyleHomeFeed");

label_0x45c7e8: ;
    return v0;
}

// [0x45c7f0..0x45c82c] // Keys: DYInsStyleHomeTheme | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c7f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleHomeTheme");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x45c82c..0x45c8b4] // Keys: DYInsStyleStartupTab | Refs: NSUserDefaults
DYVal hook_or_fn_0x45c82c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleStartupTab");
    if (!r2) goto label_0x45c884;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleStartupTab");
    if (r3 <= 4) goto label_0x45c890;
    goto label_0x45c8a4;

label_0x45c884: ;
    r4 = hook_or_fn_0x45c7b8();
    goto label_0x45c8a4;

label_0x45c890: ;
    if (v0) goto label_0x45c8a4;
    r5 = hook_or_fn_0x45c7b8();
    if (r5) goto label_0x45c8a4;
    return 1;

label_0x45c8a4: ;
    return (DYVal)DYVal();
}

// [0x45c8b4..0x45cbb0] // Keys: DYInsStyleHomeTagColor, DYInsStyleHomeTagColorHex | Refs: NSCharacterSet, NSScanner, NSString, NSUserDefaults
DYVal hook_or_fn_0x45c8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0xc;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsStyleHomeTagColorHex");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleHomeTagColorHex", arg3);
    if (!(r4 & 1)) goto label_0x45c9d0;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(stringByReplacingOccurrencesOfString:withString:), @"#", @"");
    r8 = DYMsg(r7, @selector(length));
    if (r8 != 6) goto label_0x45c9d8;
    r9 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r7);
    r10 = DYMsg(r9, @selector(scanHexInt:), &local_0xc);
    if (!r10) goto label_0x45c9e0;
    r11 = DYMsg(r9, @selector(isAtEnd));
    if (!r11) goto label_0x45c9e0;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, @"", v4, v5);
    goto label_0x45c9e4;

label_0x45c9d0: ;
    goto label_0x45c9ec;

label_0x45c9d8: ;
    goto label_0x45c9e8;

label_0x45c9e0: ;
    if (!0) goto label_0x45ca04;
    goto label_0x45cba0;

label_0x45ca04: ;
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(integerForKey:), @"DYInsStyleHomeTagColor");
    if ((r14 - 1) > 4) goto label_0x45cad4;
    return ((0x45ca50 + (DYVal(0x5c23d5)[(r14 - 1)] << 2)))(objc_getClass("UIColor"), @"DYInsStyleHomeTagColor");
    if (!(0 & 1)) goto label_0x45cb40;
    goto label_0x45cae8;
    if (!(0 & 1)) goto label_0x45caf0;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"DYInsStyleHomeTagColor", v3);
    goto label_0x45cb9c;
    if (!(0 & 1)) goto label_0x45cb0c;
    goto label_0x45cab4;
    if (!(0 & 1)) goto label_0x45cb24;

label_0x45cab4: ;
    goto label_0x45cb8c;
    if (!(0 & 1)) goto label_0x45cb58;
    goto label_0x45cae8;

label_0x45cad4: ;
    if (!(0 & 1)) goto label_0x45cb74;

label_0x45cae8: ;
    goto label_0x45cb8c;

label_0x45caf0: ;
    goto label_0x45cb8c;

label_0x45cb0c: ;
    goto label_0x45cb8c;

label_0x45cb24: ;
    goto label_0x45cb8c;

label_0x45cb40: ;
    goto label_0x45cb8c;

label_0x45cb58: ;
    goto label_0x45cb8c;

label_0x45cb74: ;

label_0x45cb8c: ;
    r16 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x45cb9c: ;
    return v0;

label_0x45c9e4: ;
label_0x45c9e8: ;
label_0x45c9ec: ;
label_0x45cba0: ;
    return (DYVal)DYVal();
}

// [0x45cbb0..0x45cbd8] // Keys: DYInsStyleCommentUI
DYVal hook_or_fn_0x45cbb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45cbd0;
    return hook_or_fn_0x45cbd8(@"DYInsStyleCommentUI", arg1, arg2, arg3);

label_0x45cbd0: ;
    return v0;
}

// [0x45cbd8..0x45cc34] // Refs: NSUserDefaults
DYVal hook_or_fn_0x45cbd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x45cc20;
    r3 = DYMsg(r1, @selector(boolForKey:), arg0);
    return r3;

label_0x45cc20: ;
    return (DYVal)DYVal();
}

// [0x45cc34..0x45cc94] // Keys: DYInsCommentCornerRadius | Refs: NSUserDefaults
DYVal hook_or_fn_0x45cc34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45cc88;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(integerForKey:), @"DYInsCommentCornerRadius");

label_0x45cc88: ;
    return v0;
}

// [0x45cc94..0x45cce4] // Keys: DYInsProgressStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45cc94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45ccd8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(integerForKey:), @"DYInsProgressStyle");
    goto label_0x45ccdc;

label_0x45ccd8: ;

label_0x45ccdc: ;
    return v0;
}

// [0x45cce4..0x45cd30] // Keys: DYInsStyleFeedNoticeUnderAuthor | Refs: NSUserDefaults
DYVal hook_or_fn_0x45cce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45cd00;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x45cd28;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsStyleFeedNoticeUnderAuthor");

label_0x45cd28: ;
    return v0;

label_0x45cd00: ;
    return (DYVal)DYVal();
}

// [0x45cd30..0x45cd7c] // Keys: DYInsStyleFeedNoticeSimplify | Refs: NSUserDefaults
DYVal hook_or_fn_0x45cd30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45cd4c;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x45cd74;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsStyleFeedNoticeSimplify");

label_0x45cd74: ;
    return v0;

label_0x45cd4c: ;
    return (DYVal)DYVal();
}

// [0x45cd7c..0x45d250] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x45cd7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45ce1c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x45ce24;
    r6 = DYMsg(r4, @selector(containsString:), @"疑似");
    if (!r6) goto label_0x45ce2c;
    r7 = DYMsg(r4, @selector(containsString:), @"AI");
    if ((r7 & 1)) goto label_0x45ce10;
    r8 = DYMsg(r4, @selector(containsString:), @"ai");
    if ((r8 & 1)) goto label_0x45ce10;
    r9 = DYMsg(r4, @selector(containsString:), @"人工智能");
    if (!(r9 & 1)) goto label_0x45ce2c;

label_0x45ce10: ;
    goto label_0x45ce74;
    goto label_0x45ce78;
    goto label_0x45ce74;

label_0x45ce2c: ;
    r10 = DYMsg(r4, @selector(containsString:), @"AI");
    if ((r10 & 1)) goto label_0x45ce6c;
    r11 = DYMsg(r4, @selector(containsString:), @"ai");
    if ((r11 & 1)) goto label_0x45ce6c;
    r12 = DYMsg(r4, @selector(containsString:), @"人工智能");
    if ((r12 & 1)) goto label_0x45ce6c;
    r13 = DYMsg(r4, @selector(containsString:), @"深度合成");
    if (!(r13 & 1)) goto label_0x45ce90;

label_0x45ce6c: ;
    if (stack_chk_guard != v8) goto label_0x45cfec;
    return @"AI 内容";

label_0x45ce90: ;
    r14 = DYMsg(r4, @selector(containsString:), @"疑似");
    if (!r14) goto label_0x45cedc;
    r15 = DYMsg(r4, @selector(containsString:), @"虚构");
    if ((r15 & 1)) goto label_0x45ced0;
    r16 = DYMsg(r4, @selector(containsString:), @"演绎");
    if ((r16 & 1)) goto label_0x45ced0;
    r17 = DYMsg(r4, @selector(containsString:), @"摆拍");
    if (!(r17 & 1)) goto label_0x45cedc;

label_0x45ced0: ;
    goto label_0x45ce74;

label_0x45cedc: ;
    r18 = DYMsg(r4, @selector(containsString:), @"虚构");
    if ((r18 & 1)) goto label_0x45cf0c;
    r19 = DYMsg(r4, @selector(containsString:), @"演绎");
    if ((r19 & 1)) goto label_0x45cf0c;
    r20 = DYMsg(r4, @selector(containsString:), @"仅供娱乐");
    if (!(r20 & 1)) goto label_0x45cf18;

label_0x45cf0c: ;
    goto label_0x45ce74;

label_0x45cf18: ;
    r21 = DYMsg(r4, @selector(containsString:), @"待核实");
    if ((r21 & 1)) goto label_0x45ce74;
    r22 = DYMsg(r4, @selector(containsString:), @"存疑");
    if ((r22 & 1)) goto label_0x45ce74;
    r23 = DYMsg(r4, @selector(containsString:), @"辟谣");
    if ((r23 & 1)) goto label_0x45ce74;
    r24 = DYMsg(r4, @selector(containsString:), @"危险");
    if ((r24 & 1)) goto label_0x45cf6c;
    r25 = DYMsg(r4, @selector(containsString:), @"请勿模仿");
    if (!(r25 & 1)) goto label_0x45cf78;

label_0x45cf6c: ;
    goto label_0x45ce74;

label_0x45cf78: ;
    r26 = DYMsg(r4, @selector(containsString:), @"专业行为");
    if ((r26 & 1)) goto label_0x45cfa8;
    r27 = DYMsg(r4, @selector(containsString:), @"专业人员指导");
    if ((r27 & 1)) goto label_0x45cfa8;
    r28 = DYMsg(r4, @selector(containsString:), @"专业动作");
    if (!(r28 & 1)) goto label_0x45cfb4;

label_0x45cfa8: ;
    goto label_0x45ce74;

label_0x45cfb4: ;
    r29 = DYMsg(r4, @selector(containsString:), @"交通");
    if (!(r29 & 1)) goto label_0x45cfd0;
    goto label_0x45ce74;

label_0x45cfd0: ;
    r30 = DYMsg(r4, @selector(containsString:), @"投资");
    if (!(r30 & 1)) goto label_0x45cff0;
    goto label_0x45ce74;

label_0x45cfec: ;

label_0x45cff0: ;
    r31 = DYMsg(r4, @selector(containsString:), @"医疗");
    if ((r31 & 1)) goto label_0x45d020;
    r32 = DYMsg(r4, @selector(containsString:), @"就医");
    if ((r32 & 1)) goto label_0x45d020;
    r33 = DYMsg(r4, @selector(containsString:), @"诊疗");
    if (!(r33 & 1)) goto label_0x45d02c;

label_0x45d020: ;
    goto label_0x45ce74;

label_0x45d02c: ;
    r34 = DYMsg(r4, @selector(containsString:), @"未成年");
    if ((r34 & 1)) goto label_0x45d04c;
    r35 = DYMsg(r4, @selector(containsString:), @"家长陪同");
    if (!(r35 & 1)) goto label_0x45d058;

label_0x45d04c: ;
    goto label_0x45ce74;

label_0x45d058: ;
    r36 = DYMsg(r4, @selector(containsString:), @"不适");
    if ((r36 & 1)) goto label_0x45ce74;
    r37 = DYMsg(r4, @selector(containsString:), @"谨慎观看");
    if ((r37 & 1)) goto label_0x45ce74;
    r38 = DYMsg(r4, @selector(containsString:), @"个人观点");
    if ((r38 & 1)) goto label_0x45ce74;
    r39 = DYMsg(r4, @selector(containsString:), @"见解");
    if ((r39 & 1)) goto label_0x45ce74;
    r40 = DYMsg(r4, @selector(containsString:), @"转载");
    if ((r40 & 1)) goto label_0x45d0c0;
    r41 = DYMsg(r4, @selector(containsString:), @"取材网络");
    if (!(r41 & 1)) goto label_0x45d0cc;

label_0x45d0c0: ;
    goto label_0x45ce74;

label_0x45d0cc: ;
    r42 = DYMsg(r4, @selector(containsString:), @"营销");
    if ((r42 & 1)) goto label_0x45d0fc;
    r43 = DYMsg(r4, @selector(containsString:), @"推广");
    if ((r43 & 1)) goto label_0x45d0fc;
    r44 = DYMsg(r4, @selector(containsString:), @"广告");
    if (!(r44 & 1)) goto label_0x45d108;

label_0x45d0fc: ;
    goto label_0x45ce74;
    r45 = DYMsg(@[@"作者声明：", @"作者声明:", @"平台提示：", @"平台提示:", @"温馨提示：", @"温馨提示:", @"风险提示：", @"风险提示:", @"内容为", @"本内容"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r45) goto label_0x45d1a8;

label_0x45d128: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x45d138;
    r46 = DYCallSDK(objc_enumerationMutation, @[@"作者声明：", @"作者声明:", @"平台提示：", @"平台提示:", @"温馨提示：", @"温馨提示:", @"风险提示：", @"风险提示:", @"内容为", @"本内容"]);
    r47 = DYMsg(r4, @selector(hasPrefix:), (*DYVal(v8))[0]);
    if (r47) goto label_0x45d160;
    if ((0 + 1) < r45) goto label_0x45d12c;
    r48 = DYMsg(@[@"作者声明：", @"作者声明:", @"平台提示：", @"平台提示:", @"温馨提示：", @"温馨提示:", @"风险提示：", @"风险提示:", @"内容为", @"本内容"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r48) goto label_0x45d128;
    goto label_0x45d1a8;
    r49 = DYMsg((*DYVal(v8))[0], @selector(length));
    r50 = DYMsg(r4, @selector(substringFromIndex:), r49);
    r51 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r52 = DYMsg(r50, @selector(stringByTrimmingCharactersInSet:), r51);

label_0x45d1a8: ;
    r53 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"，。；,;");
    r54 = DYMsg(r52, @selector(rangeOfCharacterFromSet:), r53);
    if (r54 == 2) goto label_0x45d1f4;
    r55 = DYMsg(r52, @selector(substringToIndex:), r54);
    r56 = DYMsg(r55, @selector(length));
    if (r56 < 11) goto label_0x45d244;
    r57 = DYMsg(r55, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r58 = DYMsg(r55, @selector(substringWithRange:), r57);
    r59 = DYMsg(r58, @selector(stringByAppendingString:), @"…");
    goto label_0x45ce74;

label_0x45ce1c: ;
label_0x45ce24: ;
label_0x45ce74: ;
label_0x45ce78: ;
label_0x45d108: ;
label_0x45d12c: ;
label_0x45d138: ;
label_0x45d160: ;
label_0x45d1f4: ;
label_0x45d244: ;
    return (DYVal)DYVal();
}

// [0x45d250..0x45d294] // Keys: DYInsStyleFeedDateNextToFollow | Refs: NSUserDefaults
DYVal hook_or_fn_0x45d250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45d28c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsStyleFeedDateNextToFollow");

label_0x45d28c: ;
    return v0;
}

// [0x45d294..0x45d2d0] // Keys: DYInsStyleFeedDatePosition | Refs: NSUserDefaults
DYVal hook_or_fn_0x45d294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleFeedDatePosition");
    return (r2 == 1);
}

// [0x45d2d0..0x45d314] // Keys: DYInsStyleFeedShowIP | Refs: NSUserDefaults
DYVal hook_or_fn_0x45d2d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45d30c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsStyleFeedShowIP");

label_0x45d30c: ;
    return v0;
}

// [0x45d314..0x45e128] // Keys: DYInsStyleFeedDateMode | Refs: NSCalendar, NSCharacterSet, NSDate, NSString
DYVal hook_or_fn_0x45d314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127;
    DYVal v0, v2;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(hasPrefix:), @"IP属地：");
    if ((r3 & 1)) goto label_0x45d3ac;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"IP属地:");
    if (!r4) goto label_0x45d3c8;

label_0x45d3ac: ;
    r5 = DYMsg(r2, @selector(substringFromIndex:), 5);

label_0x45d3c8: ;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = hook_or_fn_0x02b5ac(arg2, r6);
    r9 = hook_or_fn_0x45e128(r8, r6);
    r10 = hook_or_fn_0x02b9b8(arg3, r6);
    r11 = DYMsg(r9, @selector(length));
    if (!r11) goto label_0x45d504;
    r12 = DYMsg(r9, @selector(componentsSeparatedByString:), @" ");
    r13 = DYMsg(r12, @selector(firstObject));
    r14 = DYMsg(r12, @selector(count));
    if (r14 < 2) goto label_0x45d540;
    r15 = DYMsg(r12, @selector(lastObject));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x45d53c;
    r17 = DYMsg(r12, @selector(lastObject));
    r18 = hook_or_fn_0x45e258(r17, @" ");
    r19 = hook_or_fn_0x45e258(((r13 == 0) ? DYVal(r9 ) : DYVal(r13)), @" ");
    r20 = DYMsg(r18, @selector(isEqualToString:), r19);
    if (!(r20 & 1)) goto label_0x45d54c;
    goto label_0x45d564;
    r21 = DYMsg(r7, @selector(length));
    if (!r21) goto label_0x45d520;
    goto label_0x45d578;
    r22 = DYMsg(r10, @selector(length));
    if (!r22) goto label_0x45d6c4;
    goto label_0x45d578;

label_0x45d540: ;
    goto label_0x45d574;

label_0x45d54c: ;
    r23 = DYMsg(r12, @selector(lastObject));

label_0x45d564: ;

label_0x45d578: ;
    r24 = hook_or_fn_0x454bc8();
    if (!r24) goto label_0x45d594;
    r25 = DYMsg(r9, @selector(length));
    if (!r25) goto label_0x45d5a4;
    goto label_0x45d5b8;
    r26 = DYMsg(r7, @selector(length));
    if (r26) goto label_0x45d5b8;
    r27 = DYMsg(((r13 == 0) ? DYVal(r9 ) : DYVal(r13)), @selector(length));
    r28 = hook_or_fn_0x45e128(((r27 == 0) ? ((@"" == 0) ? DYVal(@"" ) : DYVal(@"")) : ((r13 == 0) ? DYVal(r9 ) : DYVal(r13))));
    if (((arg0 > 0x174876e800) ? DYVal(1000 ) : DYVal(arg0)) < 0x3b9aca01) goto label_0x45d644;
    r29 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r30 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r31 = DYMsg(r30, @selector(timeIntervalSince1970));
    if (0.0 <= 60) goto label_0x45d650;
    goto label_0x45d744;

label_0x45d644: ;
    goto label_0x45d744;

label_0x45d650: ;
    if (d0 <= 3600) goto label_0x45d678;
    goto label_0x45d734;

label_0x45d678: ;
    if (d0 <= 86400) goto label_0x45d69c;
    goto label_0x45d734;

label_0x45d69c: ;
    if (d0 <= 604800) goto label_0x45d6d4;
    goto label_0x45d734;

label_0x45d6c4: ;
    goto label_0x45d578;

label_0x45d6d4: ;
    if (d0 <= 2.592e+06) goto label_0x45d700;
    goto label_0x45d734;

label_0x45d700: ;
    if (d0 <= 3.1536e+07) goto label_0x45d724;
    goto label_0x45d734;

label_0x45d724: ;

label_0x45d734: ;
    r32 = DYMsg(v0, @selector(stringWithFormat:), v2);

label_0x45d744: ;
    r33 = hook_or_fn_0x4574a4();
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x45da7c;
    if (!0) goto label_0x45dacc;
    r35 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r36 = DYMsg(r35, @selector(components:fromDate:), 252, 0);
    r37 = DYMsg(r36, @selector(year));
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%04ld");
    r39 = hook_or_fn_0x454b60(0xe911, r38, @"%04ld", 0);
    r40 = DYMsg(r33, @selector(stringByReplacingOccurrencesOfString:withString:), @"yyyy", r39);
    r41 = DYMsg(r36, @selector(year));
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r43 = hook_or_fn_0x454b60(0xe911, r42, @"%02ld", r39);
    r44 = DYMsg(r40, @selector(stringByReplacingOccurrencesOfString:withString:), @"yy", r43);
    r45 = DYMsg(r36, @selector(month));
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r47 = hook_or_fn_0x454b60(0xe912, r46, @"%02ld", r43);
    r48 = DYMsg(r44, @selector(stringByReplacingOccurrencesOfString:withString:), @"MM", r47);
    r49 = DYMsg(r36, @selector(day));
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r51 = hook_or_fn_0x454b60(0xe913, r50, @"%02ld", r47);
    r52 = DYMsg(r48, @selector(stringByReplacingOccurrencesOfString:withString:), @"dd", r51);
    r53 = DYMsg(r36, @selector(hour));
    r54 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r55 = hook_or_fn_0x454b60(0xe914, r54, @"%02ld", r51);
    r56 = DYMsg(r52, @selector(stringByReplacingOccurrencesOfString:withString:), @"HH", r55);
    r57 = DYMsg(r36, @selector(minute));
    r58 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r59 = hook_or_fn_0x454b60(0xe914, r58, @"%02ld", r55);
    r60 = DYMsg(r56, @selector(stringByReplacingOccurrencesOfString:withString:), @"mm", r59);
    r61 = DYMsg(r36, @selector(second));
    r62 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r63 = hook_or_fn_0x454b60(0xe914, r62, @"%02ld", r59);
    r64 = DYMsg(r60, @selector(stringByReplacingOccurrencesOfString:withString:), @"ss", r63);
    r65 = hook_or_fn_0x454b60(0xe915, ((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @"ss", r63);
    r66 = DYMsg(r64, @selector(stringByReplacingOccurrencesOfString:withString:), @"{rel}", r65);
    goto label_0x45daf0;

label_0x45da7c: ;
    r67 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r68 = DYMsg(r67, @selector(objectForKey:), @"DYInsStyleFeedDateMode");
    if (!r68) goto label_0x45dc58;
    r69 = DYMsg(r67, @selector(integerForKey:), @"DYInsStyleFeedDateMode");
    goto label_0x45dc5c;
    r70 = DYMsg(r33, @selector(stringByReplacingOccurrencesOfString:withString:), @"{rel}", @"");
    r71 = DYMsg(r70, @selector(containsString:), @"{ip}");
    if (!r71) goto label_0x45db30;
    r72 = DYMsg(r70, @selector(containsString:), @"{city}");
    if (!r72) goto label_0x45db30;
    r73 = DYMsg(((r69 < 7) ? DYVal(r69 ) : DYVal(2)), @selector(length));
    r74 = DYMsg(((r73 == 0) ? r28 : ((r69 < 7) ? DYVal(r69 ) : DYVal(2))), @selector(length));
    if (!r74) goto label_0x45db7c;
    r75 = hook_or_fn_0x454b60(0xe916, ((r73 == 0) ? r28 : ((r69 < 7) ? DYVal(r69 ) : DYVal(2))), @"{city}", @"");
    r76 = DYMsg(r70, @selector(stringByReplacingOccurrencesOfString:withString:), @"{ip}", r75);
    goto label_0x45db98;

label_0x45db7c: ;
    r77 = hook_or_fn_0x45e358(r75, @"{ip}");

label_0x45db98: ;
    r78 = DYMsg(@"", @selector(length));
    r79 = DYMsg(((r78 == 0) ? DYVal(@"" ) : DYVal(@"")), @selector(length));
    if (!r79) goto label_0x45dbf4;
    r80 = hook_or_fn_0x454b60(0xe917, ((r78 == 0) ? DYVal(@"" ) : DYVal(@"")));
    r81 = DYMsg(r77, @selector(stringByReplacingOccurrencesOfString:withString:), @"{city}", r80);
    goto label_0x45dc10;

label_0x45dbf4: ;
    r82 = hook_or_fn_0x45e358(r80, @"{city}");
    r83 = DYMsg(r33, @selector(containsString:), @"{weather}");
    if (!r83) goto label_0x45de64;
    r84 = hook_or_fn_0x454bd4(r28, @"{city}", @"{weather}");
    r85 = DYMsg(r84, @selector(length));
    if (!r85) goto label_0x45de3c;
    r86 = DYMsg(r82, @selector(stringByReplacingOccurrencesOfString:withString:), @"{weather}", r84);
    goto label_0x45de54;

label_0x45dc58: ;
    if (!r82) goto label_0x45e010;
    if (2 == 6) goto label_0x45e010;
    if (!2) goto label_0x45df1c;
    r87 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r88 = DYMsg(r87, @selector(components:fromDate:), 252, r82);
    r89 = DYMsg(r88, @selector(year));
    r90 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%04ld");
    r91 = hook_or_fn_0x454b60(0xe911, r90, @"%04ld", r82);
    r92 = DYMsg(r88, @selector(month));
    r93 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r94 = hook_or_fn_0x454b60(0xe912, r93, @"%02ld", r82);
    r95 = DYMsg(r88, @selector(day));
    r96 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r97 = hook_or_fn_0x454b60(0xe913, r96, @"%02ld", r82);
    r98 = DYMsg(r88, @selector(hour));
    r99 = DYMsg(r88, @selector(minute));
    r100 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld");
    r101 = hook_or_fn_0x454b60(0xe914, r100, @"%02ld:%02ld", r82);
    r102 = DYMsg(r88, @selector(hour));
    r103 = DYMsg(r88, @selector(minute));
    r104 = DYMsg(r88, @selector(second));
    r105 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld:%02ld");
    r106 = hook_or_fn_0x454b60(0xe914, r105, @"%02ld:%02ld:%02ld", r82);
    if ((2 - 1) > 4) goto label_0x45dfcc;
    return ((0x45de24 + (DYVal(0x5c23da)[(2 - 1)] << 2)))(r105, r105, @"%02ld:%02ld:%02ld", r82);
    goto label_0x45dfb8;

label_0x45de3c: ;
    r107 = hook_or_fn_0x45e358(r106, @"{weather}");
    r108 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @" ·");
    r109 = DYMsg(r107, @selector(stringByTrimmingCharactersInSet:), r108);
    r110 = DYMsg(r33, @selector(containsString:), @"{ip}");
    if ((r110 & 1)) goto label_0x45df10;
    r111 = DYMsg(r33, @selector(containsString:), @"{city}");
    if ((r111 & 1)) goto label_0x45df10;
    r112 = hook_or_fn_0x45d2d0(r111, @"{weather}", @"{city}");
    if (!r112) goto label_0x45df10;
    r113 = DYMsg(r28, @selector(length));
    if (!r113) goto label_0x45df10;
    r114 = hook_or_fn_0x454b60(0xe916, r28, @"{city}");
    r115 = DYMsg(r109, @selector(length));
    if (!r115) goto label_0x45e0c4;
    r116 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x45e0c8;

label_0x45df10: ;
    goto label_0x45e0e4;

label_0x45df1c: ;
    r117 = hook_or_fn_0x454b60(0xe915, r32);
    goto label_0x45e010;
    r118 = hook_or_fn_0x454b60(0xe915, r32);
    r119 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    goto label_0x45dfe8;
    goto label_0x45dfac;
    goto label_0x45dfe8;

label_0x45dfb8: ;
    r120 = DYMsg(v0, @selector(stringWithFormat:), v2);
    goto label_0x45dff0;

label_0x45dfcc: ;
    r121 = hook_or_fn_0x454b60(0xe915, r32);

label_0x45dfe8: ;

label_0x45e010: ;
    r122 = hook_or_fn_0x45d2d0();
    if (!r122) goto label_0x45e048;
    r123 = DYMsg(r28, @selector(length));
    if (!r123) goto label_0x45e058;
    r124 = hook_or_fn_0x454b60(0xe916, r28);
    goto label_0x45e060;

label_0x45e048: ;
    goto label_0x45e060;

label_0x45e058: ;

label_0x45e060: ;
    r125 = DYMsg(r121, @selector(length));
    if (!0) goto label_0x45e094;
    if (!r125) goto label_0x45e094;
    r126 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x45e0e4;
    r127 = DYMsg(r121, @selector(length));
    if (!r127) goto label_0x45e0a8;
    goto label_0x45e0e4;

label_0x45e0a8: ;
    if (!0) goto label_0x45e0b8;
    goto label_0x45e0e4;

label_0x45e0b8: ;
    goto label_0x45e0e4;

label_0x45e0c4: ;
    if (!r91) goto label_0x45e0d8;
    return @"";

label_0x45d504: ;
label_0x45d520: ;
label_0x45d53c: ;
label_0x45d574: ;
label_0x45d594: ;
label_0x45d5a4: ;
label_0x45d5b8: ;
label_0x45dacc: ;
label_0x45daf0: ;
label_0x45db30: ;
label_0x45dc10: ;
label_0x45dc5c: ;
label_0x45de54: ;
label_0x45de64: ;
label_0x45dfac: ;
label_0x45dff0: ;
label_0x45e094: ;
label_0x45e0c8: ;
label_0x45e0d8: ;
label_0x45e0e4: ;
    return (DYVal)DYVal();
}

// [0x45e128..0x45e258] // Refs: NSCharacterSet
DYVal hook_or_fn_0x45e128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(componentsSeparatedByString:), @" ");
    r4 = DYMsg(r3, @selector(count));
    if (r4 != 2) goto label_0x45e234;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 1);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x45e220;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"市辖区");
    if ((r8 & 1)) goto label_0x45e220;
    r9 = DYMsg(r6, @selector(isEqualToString:), @"县");
    if ((r9 & 1)) goto label_0x45e220;
    r10 = hook_or_fn_0x45e258(r5, v30, @"县", arg3);
    r11 = hook_or_fn_0x45e258(r6, v30, @"县", arg3);
    r12 = DYMsg(r10, @selector(isEqualToString:), r11);
    if (!r12) goto label_0x45e250;
    if ((1 & 1)) goto label_0x45e23c;
    return r2;

label_0x45e250: ;
    goto label_0x45e228;

label_0x45e220: ;
label_0x45e228: ;
label_0x45e234: ;
label_0x45e23c: ;
    return (DYVal)DYVal();
}

// [0x45e258..0x45e358] // Refs: NSCharacterSet
DYVal hook_or_fn_0x45e258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x45e308;

label_0x45e2c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x45e2d0;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"自治州", @"省", @"市"]);
    r5 = DYMsg(r2, @selector(length));
    r6 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (r5 <= r6) goto label_0x45e2f4;
    r7 = DYMsg(r2, @selector(hasSuffix:), (*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x45e314;
    if ((0 + 1) < r3) goto label_0x45e2c4;
    r8 = DYMsg(@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x45e2c0;
    goto label_0x45e338;
    r9 = DYMsg(r2, @selector(length));
    r10 = DYMsg((*DYVal(v8))[0], @selector(length));
    r11 = DYMsg(r2, @selector(substringToIndex:), (r9 - r10));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x45e354;
    return r11;

label_0x45e354: ;

label_0x45e2c4: ;
label_0x45e2d0: ;
label_0x45e2f4: ;
label_0x45e308: ;
label_0x45e314: ;
label_0x45e338: ;
    return (DYVal)DYVal();
}

// [0x45e358..0x45e488] // Refs: NSString
DYVal hook_or_fn_0x45e358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" · %@");
    r2 = DYMsg(arg0, @selector(stringByReplacingOccurrencesOfString:withString:), r1, @"");
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"·%@");
    r4 = DYMsg(r2, @selector(stringByReplacingOccurrencesOfString:withString:), r3, @"");
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · ");
    r6 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), r5, @"");
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@·");
    r8 = DYMsg(r6, @selector(stringByReplacingOccurrencesOfString:withString:), r7, @"");
    r9 = DYMsg(r8, @selector(stringByReplacingOccurrencesOfString:withString:), arg1, @"");
    return r9;
}

// [0x45e488..0x45e584]
DYVal hook_or_fn_0x45e488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    r1 = hook_or_fn_0x4572fc(arg2, arg1, arg2, v30);
    if ((r1 - 3) >= -2) goto label_0x45e4e0;
    if (r1 != 3) goto label_0x45e50c;
    r2 = hook_or_fn_0x457448(r1, arg1, arg2, v30);
    goto label_0x45e528;

label_0x45e4e0: ;
    r3 = hook_or_fn_0x457338();
    if (r1 != 2) goto label_0x45e51c;
    r4 = hook_or_fn_0x4573bc(r3);
    goto label_0x45e524;

label_0x45e50c: ;
    goto label_0x45e524;

label_0x45e51c: ;

label_0x45e524: ;
    r5 = hook_or_fn_0x455198(arg0, arg1, arg2, r1);
    if (!0) goto label_0x45e550;

label_0x45e550: ;
    if (r1 != 2) goto label_0x45e560;
    goto label_0x45e568;

label_0x45e560: ;
    if ((r1 - 3) < -2) goto label_0x45e56c;
    return r5;

label_0x45e528: ;
label_0x45e568: ;
label_0x45e56c: ;
    return (DYVal)DYVal();
}

// [0x45e584..0x45e5c0] // Keys: DYInsStyleFeedHideRecommendTag | Refs: NSUserDefaults
DYVal hook_or_fn_0x45e584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsStyleFeedHideRecommendTag");
    return r2;
}

// [0x45e5c0..0x45e618] // Keys: DYInsHideDanmakuInputBtn, DYInsPlaybackDanmakuMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x45e5c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsPlaybackDanmakuMode");
    if (!r2) goto label_0x45e5f8;
    goto label_0x45e608;

label_0x45e5f8: ;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsHideDanmakuInputBtn");
    return r3;

label_0x45e608: ;
    return (DYVal)DYVal();
}

// [0x45e618..0x45e65c] // Keys: DYInsStyleHomeDefaultSound | Refs: NSUserDefaults
DYVal hook_or_fn_0x45e618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleHomeDefaultSound");
    return (r2 == 1);
}

// [0x45e65c..0x45e698] // Keys: DYInsStyleRightBottomMusicMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x45e65c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleRightBottomMusicMode");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x45e698..0x45e720]
DYVal hook_or_fn_0x45e698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d1 = 0.0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x45e6b0;
    goto label_0x45e718;

label_0x45e6b0: ;
    r2 = hook_or_fn_0x44cce8();
    if (d1 >= 0.5) goto label_0x45e714;
    if (d1 >= 0.5) goto label_0x45e714;
    if ((1 + -1) >= 0.005) goto label_0x45e714;
    goto label_0x45e718;

label_0x45e714: ;

label_0x45e718: ;
    return v0;
}

// [0x45e720..0x45e7d8]
DYVal hook_or_fn_0x45e720(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!(*DYVal(0x8904e0))) goto label_0x45e760;
    r1 = DYMsg((*DYVal(0x8904e0)), @selector(superview));
    if (r1) goto label_0x45e790;
    if (!(*DYVal(0x8904e8))) goto label_0x45e798;
    r2 = DYMsg((*DYVal(0x8904e8)), @selector(superview));
    if (!r2) goto label_0x45e798;

label_0x45e790: ;
    goto label_0x45e7cc;
    if (!(*DYVal(0x8904f0))) goto label_0x45e7c4;
    r3 = DYMsg((*DYVal(0x8904f0)), @selector(superview));
    goto label_0x45e7c8;

label_0x45e7c4: ;

label_0x45e7cc: ;
    return 0;

label_0x45e760: ;
label_0x45e798: ;
label_0x45e7c8: ;
    return (DYVal)DYVal();
}

// [0x45e7d8..0x45e814] // Keys: DYInsStyleDoubleTapZoneEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x45e7d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleDoubleTapZoneEnabled");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x45e814..0x45e830]
DYVal hook_or_fn_0x45e814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    g_data_0x88bcc0 = d0;
    return r1;
}

// [0x45e830..0x45e85c]
DYVal hook_or_fn_0x45e830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    return ((d0 - 0) > 0.35);
}

// [0x45e85c..0x45e8d4]
DYVal hook_or_fn_0x45e85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x45e8c4;
    if (!g_data_0x8904f8) goto label_0x45e8c4;
    r2 = DYMsg(g_data_0x8904f8, @selector(objectForKeyedSubscript:), arg0);
    if (!r2) goto label_0x45e8bc;
    r3 = DYCallSDK(CACurrentMediaTime, r2, arg1, arg0, arg3);
    r4 = DYMsg(r2, @selector(doubleValue));
    goto label_0x45e8c0;

label_0x45e8bc: ;
    return 0;

label_0x45e8c0: ;
label_0x45e8c4: ;
    return (DYVal)DYVal();
}

// [0x45e8d4..0x45ebac] // Refs: DAITheme, NSUserDefaults, UIApplication, UIWindowScene
DYVal hook_or_fn_0x45e8d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x30, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x45ea8c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), arg0);
    if (!(r3 & 1)) goto label_0x45ea88;
    r4 = hook_or_fn_0x45e85c(arg0, arg1, arg0, v30);
    if (r4) goto label_0x45ea8c;
    if ((g_data_0x88bf0b & 1)) goto label_0x45ea90;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(connectedScenes));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x45eab0;

label_0x45e988: ;

label_0x45e990: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x45e9a0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x45e9a0: ;
    r9 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x45ea5c;
    r11 = DYMsg(v8[0], @selector(windows));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r12) goto label_0x45ea34;

label_0x45e9e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x45e9f0;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x45e9f0: ;
    r14 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r14) goto label_0x45ea1c;
    r15 = DYMsg(v8[0], @selector(rootViewController));
    if (r15) goto label_0x45ea40;
    if ((0 + 1) < r12) goto label_0x45e9e4;
    r16 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r16) goto label_0x45e9e0;
    goto label_0x45ea5c;

label_0x45ea40: ;
    r17 = DYMsg(v8[0], @selector(rootViewController));
    if (r17) goto label_0x45ea78;
    if ((0 + 1) < r7) goto label_0x45e990;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r18) goto label_0x45e988;

label_0x45ea78: ;
    goto label_0x45eab4;
    return ((0 + 1)[0x10])((0 + 1));
    if (stack_chk_guard != (0 + 1)[0x10]) goto label_0x45eba8;
    return (*DYVal(v8));

label_0x45eab0: ;
    r19 = DYMsg(0, @selector(presentedViewController));
    if (!r19) goto label_0x45eb08;
    r20 = DYMsg(0, @selector(presentedViewController));
    r21 = DYMsg(r20, @selector(isBeingDismissed));
    if ((r21 & 1)) goto label_0x45eb08;
    r22 = DYMsg(0, @selector(presentedViewController));
    goto label_0x45eab4;

label_0x45eb08: ;
    if (!r22) goto label_0x45eb9c;
    g_data_0x88bf0b = 1;
    r23 = DYMsg((0 + 1), @selector(length));
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), r22, @"checkmark.shield", ((r23 == 0) ? @"确认操作？" : (0 + 1)), 0, @"确认", @"取消", __global_block_0x45ec3c, &local_0x30);
    goto label_0x45eba0;
    return ((0 + 1)[0x10])((0 + 1), r22, @"checkmark.shield");
    goto label_0x45ea90;

label_0x45eba8: ;

label_0x45e9e4: ;
label_0x45ea1c: ;
label_0x45ea34: ;
label_0x45ea5c: ;
label_0x45ea88: ;
label_0x45ea8c: ;
label_0x45ea90: ;
label_0x45eab4: ;
label_0x45eb9c: ;
label_0x45eba0: ;
    return (DYVal)DYVal();
}

// [0x45ebac..0x45ec3c] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x45ebac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    g_data_0x88bf0b = 0;
    if (g_data_0x8904f8) goto label_0x45ebf4;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8904f8 = r1;

label_0x45ebf4: ;
    r2 = DYCallSDK(CACurrentMediaTime);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 0.35));
    r4 = DYMsg(g_data_0x8904f8, @selector(setObject:forKeyedSubscript:), r3, arg0[0x20]);
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], r3, arg0[0x20]);
}

// [0x45ec3c..0x45ec48] // GlobalBlock struct @ 0x74ca98
DYVal __global_block_invoke_0x45ec3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bf0b = 0;
    return arg0;
}

// [0x45ec48..0x45ec6c]
DYVal hook_or_fn_0x45ec48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x45ec64;
    return 1;

label_0x45ec64: ;
    return hook_or_fn_0x44d0c8();
}

// [0x45ec6c..0x45ecb0] // Keys: DYInsStyleTopBarHidePlus | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ec6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x4590c8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45eca8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsStyleTopBarHidePlus");

label_0x45eca8: ;
    return v0;
}

// [0x45ecb0..0x45ecec] // Keys: DYInsTopBarChannelGlass | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ecb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsTopBarChannelGlass");
    return r2;
}

// [0x45ecec..0x45ed28] // Keys: DYInsTopBarSideButtonsGlass | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ecec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsTopBarSideButtonsGlass");
    return r2;
}

// [0x45ed28..0x45ed64] // Keys: DYInsTopBarHideIndicator | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ed28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsTopBarHideIndicator");
    return r2;
}

// [0x45ed64..0x45ed8c] // Keys: DYInsStylePlaybackToggle
DYVal hook_or_fn_0x45ed64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45ed84;
    return hook_or_fn_0x4509e8(@"DYInsStylePlaybackToggle", arg1, arg2, arg3);

label_0x45ed84: ;
    return v0;
}

// [0x45ed8c..0x45edbc] // Keys: DYInsStyleHideNativeLikeFX
DYVal hook_or_fn_0x45ed8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45eda4;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x45edb4;

label_0x45eda4: ;
    return hook_or_fn_0x4509e8(@"DYInsStyleHideNativeLikeFX");

label_0x45edb4: ;
    return v0;
}

// [0x45edbc..0x45ede0]
DYVal hook_or_fn_0x45edbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x45edd8;
    return 1;

label_0x45edd8: ;
    return hook_or_fn_0x44d0c8();
}

// [0x45ede0..0x45ee1c] // Keys: DYInsStyleRepostTapAction | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ede0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleRepostTapAction");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x45ee1c..0x45ee4c] // Keys: DYInsStyleRepostCount
DYVal hook_or_fn_0x45ee1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45ee34;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x45ee44;

label_0x45ee34: ;
    return hook_or_fn_0x4509e8(@"DYInsStyleRepostCount");

label_0x45ee44: ;
    return v0;
}

// [0x45ee4c..0x45ee74] // Keys: DYInsStyleStoryRing
DYVal hook_or_fn_0x45ee4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45ee6c;
    return hook_or_fn_0x4509e8(@"DYInsStyleStoryRing", arg1, arg2, arg3);

label_0x45ee6c: ;
    return v0;
}

// [0x45ee74..0x45ee9c] // Keys: DYInsStyleProfileUI
DYVal hook_or_fn_0x45ee74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45ee94;
    return hook_or_fn_0x45cbd8(@"DYInsStyleProfileUI", arg1, arg2, arg3);

label_0x45ee94: ;
    return v0;
}

// [0x45ee9c..0x45eec4] // Keys: DYInsStyleOtherProfileUI
DYVal hook_or_fn_0x45ee9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45eebc;
    return hook_or_fn_0x45cbd8(@"DYInsStyleOtherProfileUI", arg1, arg2, arg3);

label_0x45eebc: ;
    return v0;
}

// [0x45eec4..0x45ef2c] // Keys: DYInsStyleProfileMoreMenuStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x45eec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleProfileMoreMenuStyle");
    if (!r2) goto label_0x45ef18;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleProfileMoreMenuStyle");
    if (r3 < 2) goto label_0x45ef1c;

label_0x45ef18: ;
    return 0;

label_0x45ef1c: ;
    return (DYVal)DYVal();
}

// [0x45ef2c..0x45ef98] // Keys: DYInsStyleProfileStatsCount | Refs: NSUserDefaults
DYVal hook_or_fn_0x45ef2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleProfileStatsCount");
    if (!r2) goto label_0x45ef84;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleProfileStatsCount");
    goto label_0x45ef88;

label_0x45ef84: ;
    return 3;

label_0x45ef88: ;
    return (DYVal)DYVal();
}

// [0x45ef98..0x45efc0] // Keys: DYInsStyleHideRightLike
DYVal hook_or_fn_0x45ef98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45efb8;
    return hook_or_fn_0x45cbd8(@"DYInsStyleHideRightLike", arg1, arg2, arg3);

label_0x45efb8: ;
    return v0;
}

// [0x45efc0..0x45efe8] // Keys: DYInsStyleHideRightComment
DYVal hook_or_fn_0x45efc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45efe0;
    return hook_or_fn_0x45cbd8(@"DYInsStyleHideRightComment", arg1, arg2, arg3);

label_0x45efe0: ;
    return v0;
}

// [0x45efe8..0x45f010] // Keys: DYInsStyleHideRightRepost
DYVal hook_or_fn_0x45efe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45f008;
    return hook_or_fn_0x45cbd8(@"DYInsStyleHideRightRepost", arg1, arg2, arg3);

label_0x45f008: ;
    return v0;
}

// [0x45f010..0x45f038] // Keys: DYInsStyleHideRightShare
DYVal hook_or_fn_0x45f010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45f030;
    return hook_or_fn_0x45cbd8(@"DYInsStyleHideRightShare", arg1, arg2, arg3);

label_0x45f030: ;
    return v0;
}

// [0x45f038..0x45f060] // Keys: DYInsStyleHideRightFavorite
DYVal hook_or_fn_0x45f038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45f058;
    return hook_or_fn_0x45cbd8(@"DYInsStyleHideRightFavorite", arg1, arg2, arg3);

label_0x45f058: ;
    return v0;
}

// [0x45f060..0x45f088] // Keys: DYInsStyleHideRightMore
DYVal hook_or_fn_0x45f060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45f080;
    return hook_or_fn_0x45cbd8(@"DYInsStyleHideRightMore", arg1, arg2, arg3);

label_0x45f080: ;
    return v0;
}

// [0x45f088..0x45f0b4]
DYVal hook_or_fn_0x45f088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45bcb4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x45f0a0;
    r2 = hook_or_fn_0x4509b4(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45f0ac;

label_0x45f0a0: ;
    return 1;

label_0x45f0ac: ;
    return hook_or_fn_0x44d0c8();
}

// [0x45f0b4..0x45f1dc] // Refs: UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x45f0b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3, v4, v5, w1;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x45f1a8;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45f1a8;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, 0);
    if (!r3) goto label_0x45f1a8;
    r4 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r1, 0, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, 0, arg3);
    if (!(r5 & 1)) goto label_0x45f118;
    r6 = DYMsg(r3, r4, arg1);

label_0x45f118: ;
    r7 = DYCallSDK(NSSelectorFromString, @"setTintColor:");
    r8 = DYCallSDK(objc_opt_respondsToSelector, r3, r7);
    if (!(r8 & 1)) goto label_0x45f1cc;
    if (!arg0) goto label_0x45f160;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x45f178;

label_0x45f160: ;
    r10 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x45f178: ;
    r11 = DYMsg(r3, r7, v0);
    goto label_0x45f1cc;
    goto label_0x45f198;
    goto label_0x45f198;
    goto label_0x45f198;

label_0x45f198: ;
    if (w1 != 1) goto label_0x45f1d8;
    r12 = DYCallSDK(objc_begin_catch);
    r13 = DYCallSDK(objc_end_catch, r12);

label_0x45f1a8: ;
    r14 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg0 != 0) ? DYVal(16 ) : DYVal(11)));

label_0x45f1cc: ;
    return r14;

label_0x45f1d8: ;
    r15 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x45f1dc..0x45f284] // Refs: UIBlurEffect, UIGlassEffect
DYVal hook_or_fn_0x45f1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x45f250;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45f250;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, 0);
    if (!r3) goto label_0x45f250;
    r4 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r1, 0, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, 0, arg3);
    if (!(r5 & 1)) goto label_0x45f274;
    r6 = DYMsg(r3, r4, arg1);
    goto label_0x45f274;
    goto label_0x45f240;

label_0x45f240: ;
    if (w1 != 1) goto label_0x45f280;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);

label_0x45f250: ;
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg0 != 0) ? DYVal(16 ) : DYVal(11)));

label_0x45f274: ;
    return r9;

label_0x45f280: ;
    r10 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x45f284..0x45f328] // Refs: UICornerConfiguration
DYVal hook_or_fn_0x45f284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w1;
    if (!arg0) goto label_0x45f304;
    r1 = DYCallSDK(NSSelectorFromString, @"capsuleConfiguration", arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"setCornerConfiguration:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"UICornerConfiguration")) goto label_0x45f304;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UICornerConfiguration"), r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x45f304;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r4 & 1)) goto label_0x45f304;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"UICornerConfiguration"), r1, arg2);
    if (!r5) goto label_0x45f300;
    r6 = DYMsg(arg0, r2, r5);

label_0x45f304: ;
    return arg0;
    if (w1 != 1) goto label_0x45f324;
    r7 = DYCallSDK(objc_begin_catch, arg0);
    r8 = DYCallSDK(objc_end_catch, r7);
    goto label_0x45f304;

label_0x45f324: ;
    r9 = __Unwind_Resume();

label_0x45f300: ;
    return (DYVal)DYVal();
}

// [0x45f328..0x45f3a8] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x45f328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45f39c;
    r3 = hook_or_fn_0x45a9bc(arg0, r1, arg2, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf0c, arg2, arg3);
    if (!r4) goto label_0x45f378;
    r5 = DYMsg(r4, @selector(removeFromSuperview));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf0c, 0, 1);

label_0x45f378: ;
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf0d, 0, 1);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf0e, 0, 1);
    r9 = DYMsg(g_data_0x890500, @selector(removeObject:), arg0);

label_0x45f39c: ;
    return arg0;
}

// [0x45f3a8..0x45f55c] // Refs: DIInsFauxLiquidGlassView, NSHashTable, NSNumber, UIVisualEffectView
DYVal hook_or_fn_0x45f3a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45f550;
    if ((arg3 & 1)) goto label_0x45f3f0;
    r3 = hook_or_fn_0x45a5f0(r2, r1, arg2, arg3);
    if (!r3) goto label_0x45f3f0;
    r4 = hook_or_fn_0x45f328(arg0, r1, arg2, arg3);
    goto label_0x45f550;

label_0x45f3f0: ;
    if (g_data_0x890500) goto label_0x45f41c;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x890500 = r5;

label_0x45f41c: ;
    r6 = hook_or_fn_0x458480();
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf0c);
    if (r7) goto label_0x45f460;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("DIInsFauxLiquidGlassView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r10 = DYMsg(r9, @selector(setAutoresizingMask:), 18);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf0c, r9, 1);

label_0x45f460: ;
    r12 = DYMsg(r9, @selector(superview));
    r13 = DYMsg(arg0, @selector(contentView));
    if (r12 == r13) goto label_0x45f4ac;
    r14 = DYMsg(arg0, @selector(contentView));
    r15 = DYMsg(r14, @selector(insertSubview:atIndex:), r9, 0);

label_0x45f4ac: ;
    r16 = DYMsg(arg0, @selector(contentView));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYMsg(r9, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r19 = DYMsg(r9, @selector(configureDark:clearStyle:cornerRadius:highlight:), arg1, arg2, v4, v5);
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg3);
    r21 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf0d, r20, 1);
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v4);
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf0e, r22, 1);
    r24 = hook_or_fn_0x45a7dc(arg0, arg1, arg2, arg3);
    r25 = DYMsg(g_data_0x890500, @selector(addObject:), arg0);

label_0x45f550: ;
    return arg0;
}

// [0x45f55c..0x45f5ac]
DYVal hook_or_fn_0x45f55c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45a780(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45f3a8(arg0, arg1, arg2, 0);
    return arg0;
}

// [0x45f5ac..0x45f670] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x45f5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x45f664;
    if ((arg1 & 1)) goto label_0x45f5e0;
    r3 = hook_or_fn_0x45a5f0(r2, r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x45f664;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf0c, arg2, arg3);
    if (!r4) goto label_0x45f660;
    r5 = DYMsg(arg0, @selector(contentView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (d8 < 0.0) goto label_0x45f624;
    r8 = DYMsg(r4, @selector(setGlassRadius:), arg2);

label_0x45f624: ;
    r9 = DYMsg(r4, @selector(syncLayerFrames));
    r10 = DYMsg(arg0, @selector(effect));
    if (!r10) goto label_0x45f660;
    r11 = hook_or_fn_0x45aa1c(r10);
    r12 = DYMsg(r4, @selector(clearMode));
    r13 = hook_or_fn_0x45aaa0(arg0, r12, arg1);

label_0x45f664: ;
    return arg0;

label_0x45f5e0: ;
label_0x45f660: ;
    return (DYVal)DYVal();
}

// [0x45f670..0x45f6c0]
DYVal hook_or_fn_0x45f670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf0d, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = hook_or_fn_0x45f5ac(arg0, r2, arg2, arg3);
    return arg0;
}

// [0x45f6c0..0x45f73c] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x45f6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf0d, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x45f72c;
    if ((r2 & 1)) goto label_0x45f710;
    r5 = hook_or_fn_0x45a5f0(r4, r3, arg2, arg3);
    if ((r5 & 1)) goto label_0x45f72c;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf0c, arg2, arg3);
    r7 = DYMsg(r6, @selector(setPressed:), arg1);
    return arg0;

label_0x45f710: ;
label_0x45f72c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsTabSlot

@implementation DIInsTabSlot

// [0x45f73c..0x45f740]
- (NSInteger)kind {
    return self->_kind;
}

// [0x45f740..0x45f744]
- (void)setKind:(NSInteger)kind {
    self->_kind = kind;
    return;
}

// [0x45f744..0x45f748]
- (id)iconTabID {
    return self->_iconTabID;
}

// [0x45f748..0x45f74c]
- (void)setIconTabID:(id)iconTabID {
    self->_iconTabID = iconTabID;
    return;
}

// [0x45f74c..0x45f750]
- (id)a11yLabel {
    return self->_a11yLabel;
}

// [0x45f750..0x45f754]
- (void)setA11yLabel:(id)a11yLabel {
    self->_a11yLabel = a11yLabel;
    return;
}

// [0x45f754..0x45f768]
- (id)douyinButton {
    return self->_douyinButton;
}

// [0x45f768..0x45f76c]
- (void)setDouyinButton:(id)douyinButton {
    self->_douyinButton = douyinButton;
    return;
}


@end
