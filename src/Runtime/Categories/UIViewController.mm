// ============================================================================
//  UIViewController.mm
//  Subsystem : Runtime / Categories (24 functions)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

// [0x190fc4..0x191044]
DYVal hook_or_fn_0x190fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x191014;
    if (g_data_0x88d458 != -1) goto label_0x19102c;

label_0x190ff0: ;
    r2 = DYMsg(g_data_0x88d450, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x19101c;

label_0x191014: ;
    return @"";

label_0x19102c: ;
    r3 = DYCallSDK(dispatch_once, 0x88d458, __global_block_0x191044);
    goto label_0x190ff0;

label_0x19101c: ;
    return (DYVal)DYVal();
}

// [0x191044..0x191238] // GlobalBlock struct @ 0x73f560 | Refs: NSDictionary
DYVal __global_block_invoke_0x191044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8, local_0xa8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa8, &local_0x8, 20);
    g_data_0x88d450 = r1;
    if (stack_chk_guard != g_data_0x88d450) goto label_0x191234;
    return g_data_0x88d450;

label_0x191234: ;
    return (DYVal)DYVal();
}

// [0x191238..0x19125c] // GlobalBlock struct @ 0x73f4e0 | Keys: DYInsChatSparkManage
DYVal __global_block_invoke_0x191238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsChatSparkManage", @"火花管理与恢复", @"查看 / 恢复", __global_block_0x19125c);
}

// [0x19125c..0x1912a8] // GlobalBlock struct @ 0x73f500 | Refs: DY778SparkController
DYVal __global_block_invoke_0x19125c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DY778SparkController"), @selector(new));
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(setAccount:), r2);
    if (!r1) goto label_0x191298;
    r4 = hook_or_fn_0x1912a8(arg2, r1, r2, arg3);
    return arg2;

label_0x191298: ;
    return (DYVal)DYVal();
}

// [0x1912a8..0x19161c] // Refs: DAITheme, NSArray, NSDictionary, UIAlertController
DYVal hook_or_fn_0x1912a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard, v3, v30;
    if (!arg1) goto label_0x1915bc;
    r1 = DYMsg(arg0, @selector(navigationController));
    if (!r1) goto label_0x1912fc;
    r2 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1914c0;
    if (!arg0) goto label_0x191318;
    goto label_0x19132c;

label_0x191318: ;
    r4 = hook_or_fn_0x19161c();
    if (!r4) goto label_0x1915b0;
    r5 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg1, r5);
    if ((r6 & 1)) goto label_0x191528;
    r7 = DYMsg(objc_getClass("UIAlertController"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg1, r7);
    if ((r8 & 1)) goto label_0x191528;
    r9 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), arg1);
    r10 = DYMsg(objc_getClass("UINavigationBarAppearance"), @selector(new));
    r11 = DYMsg(r10, @selector(configureWithOpaqueBackground));
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r13 = DYMsg(r10, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r15 = DYMsg(r10, @selector(setShadowColor:), r14);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r17 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r14, v3);
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r19 = DYMsg(r10, @selector(setTitleTextAttributes:), r18);
    r20 = DYMsg(r9, @selector(navigationBar));
    r21 = DYMsg(r20, @selector(setStandardAppearance:), r10);
    r22 = DYMsg(r9, @selector(navigationBar));
    r23 = DYMsg(r22, @selector(setScrollEdgeAppearance:), r10);
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r25 = DYMsg(r9, @selector(navigationBar));
    r26 = DYMsg(r25, @selector(setTintColor:), r24);
    r27 = DYMsg(arg1, @selector(navigationItem));
    r28 = DYMsg(r27, @selector(leftBarButtonItem));
    if (!r28) goto label_0x1914f0;
    goto label_0x191520;

label_0x1914c0: ;
    r29 = DYMsg(r27[0xf30], @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, arg1, r29);
    if ((r30 & 1)) goto label_0x191300;
    r31 = DYMsg(arg0, @selector(navigationController));
    r32 = DYMsg(r31, @selector(pushViewController:animated:), arg1, 1);
    goto label_0x1915b8;

label_0x1914f0: ;
    r33 = DYMsg(arg1, @selector(navigationItem));
    r34 = DYMsg(r33, @selector(rightBarButtonItem));
    if (!r34) goto label_0x1915d4;
    r35 = DYMsg(r30, @selector(setModalPresentationStyle:), 1);
    r36 = hook_or_fn_0x038560(r35, 15, 0, 0);
    if (!r36) goto label_0x1915a0;
    r37 = DYMsg(r30, @selector(sheetPresentationController));
    if (!r37) goto label_0x19159c;
    r38 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(largeDetent));
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r40 = DYMsg(r37, @selector(setDetents:), r39);
    r41 = DYMsg(r37, @selector(setPrefersGrabberVisible:), 1);
    r42 = DYMsg(r37, @selector(setPreferredCornerRadius:), 1);

label_0x1915a0: ;
    r43 = DYMsg(r31, @selector(presentViewController:animated:completion:), r30, 1, 0);

label_0x1915b8: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x191618;
    return arg0;

label_0x1915d4: ;
    r44 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"完成", 2, arg1, @selector(dyinsDismissModal));
    r45 = DYMsg(arg1, @selector(navigationItem));
    r46 = DYMsg(r45, @selector(setRightBarButtonItem:), r44);
    goto label_0x1914b4;

label_0x191618: ;

label_0x1912fc: ;
label_0x191300: ;
label_0x19132c: ;
label_0x1914b4: ;
label_0x191520: ;
label_0x191528: ;
label_0x19159c: ;
label_0x1915b0: ;
label_0x1915bc: ;
    return (DYVal)DYVal();
}

// [0x19161c..0x1916ec] // Refs: UINavigationController
DYVal hook_or_fn_0x19161c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x1916ec(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(rootViewController));

label_0x191650: ;
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x1916a0;
    r4 = DYMsg(r2, @selector(presentedViewController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if ((r5 & 1)) goto label_0x1916a0;
    r6 = DYMsg(r2, @selector(presentedViewController));
    goto label_0x191650;

label_0x1916a0: ;
    r7 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x1916dc;
    r9 = DYMsg(r6, @selector(topViewController));
    return ((r9 == 0) ? DYVal(r6 ) : DYVal(r9));

label_0x1916dc: ;
    return (DYVal)DYVal();
}

// [0x1916ec..0x1918b4] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x1916ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r3) goto label_0x191884;

label_0x19175c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19176c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x19176c: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x19185c;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r8) goto label_0x19184c;

label_0x1917b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1917c0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x1917c0: ;
    r10 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r10) goto label_0x1917e4;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x1917e4;
    r12 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d9) goto label_0x191838;

label_0x1917e4: ;
    if (0) goto label_0x19181c;
    r13 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x191818;
    r14 = DYMsg(v8[0], @selector(isHidden));
    if ((r14 & 1)) goto label_0x191818;
    r15 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d9) goto label_0x191818;
    goto label_0x19181c;

label_0x191818: ;
    if ((0 + 1) < r8) goto label_0x1917b4;
    r16 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r16) goto label_0x1917b0;
    goto label_0x191844;

label_0x191844: ;
    goto label_0x191850;

label_0x19184c: ;
    if (!1) goto label_0x191878;
    if ((0 + 1) < r3) goto label_0x191760;
    r17 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r17) goto label_0x19175c;
    goto label_0x191888;
    goto label_0x191894;

label_0x191884: ;
    if (stack_chk_guard != v8) goto label_0x1918b0;
    return 0;

label_0x1918b0: ;

label_0x191760: ;
label_0x1917b4: ;
label_0x19181c: ;
label_0x191838: ;
label_0x191850: ;
label_0x19185c: ;
label_0x191878: ;
label_0x191888: ;
label_0x191894: ;
    return (DYVal)DYVal();
}

// [0x1918b4..0x191908] // GlobalBlock struct @ 0x73f4a0 | Keys: DYInsChatSparkEnabled
DYVal __global_block_invoke_0x1918b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsChatSparkEnabled", @"聊天火花本地自定义", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x191908, 0, arg3);
    return r1;
}

// [0x191908..0x191938] // GlobalBlock struct @ 0x73f4c0 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x191908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    return r1;
}

// [0x191938..0x191ba0] // GlobalBlock struct @ 0x73f3e0 | Refs: NSMutableDictionary, NSUserDefaults
DYVal __global_block_invoke_0x191938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x140, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(@{@"accent": @"#0095F6", @"appearance": @"system", @"displayStats.enabled": @(0x0001ef), @"fans.enabled": @(0x0001ef), @"fans.levelAppearance": @(0x0001ee), @"fans.profileLevel": @(0x0001ef), @"fansCheckin.enabled": @(0x0001ef), @"lamp.autoRenew": @(0x0001ef), @"listClear.enabled": @(0x0001ef), @"liveAnalysis.appearance": @(0x0001ee), @"liveAnalysis.audienceDefault": @"contribution", @"liveAnalysis.audienceValues": @(0x0001f0), /* +124 more */}, @selector(mutableCopy));
    if (g_data_0x88e6e8 != -1) goto label_0x191b84;

label_0x191978: ;
    r2 = DYMsg(g_data_0x88e6e0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (!r2) goto label_0x191a10;

label_0x1919b0: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x1919c0;
    r3 = DYCallSDK(objc_enumerationMutation, g_data_0x88e6e0);

label_0x1919c0: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r5 = DYMsg(@"liveEntries.iconScale.", @selector(stringByAppendingString:), r4);
    r6 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), 0x801000, r5);
    if ((0 + 1) < r2) goto label_0x1919b4;
    r7 = DYMsg(g_data_0x88e6e0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (r7) goto label_0x1919b0;
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r9 = hook_or_fn_0x29c0a4(r8, &local_0x40, &local_0x140);
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r10) goto label_0x191a94;

label_0x191a4c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x191a5c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"key");
    r13 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, r12);
    if ((0 + 1) < r10) goto label_0x191a50;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r14) goto label_0x191a4c;
    r15 = DYMsg(r8, @selector(copy));
    r16 = DYMsg(r1, @selector(addEntriesFromDictionary:), r15);
    r17 = DYMsg(r1, @selector(copy));
    r18 = DYMsg(r17, @selector(count));
    r19 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), r18);
    r20 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (!r20) goto label_0x191b48;

label_0x191ae8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x191af8;
    r21 = DYCallSDK(objc_enumerationMutation, r17);
    r22 = DYMsg(r17, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r23 = hook_or_fn_0x190fc4((*DYVal(v8))[0], (*DYVal(v8))[0]);
    r24 = DYMsg(r19, @selector(setObject:forKeyedSubscript:), r22, r23);
    if ((0 + 1) < r20) goto label_0x191aec;
    r25 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (r25) goto label_0x191ae8;
    r26 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r27 = DYMsg(r26, @selector(registerDefaults:), r19);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x191b9c;
    return r17;

label_0x191b84: ;
    r28 = DYCallSDK(dispatch_once, 0x88e6e8, __global_block_0x2d0060);
    goto label_0x191978;

label_0x191b9c: ;

label_0x1919b4: ;
label_0x191a10: ;
label_0x191a50: ;
label_0x191a5c: ;
label_0x191a94: ;
label_0x191aec: ;
label_0x191af8: ;
label_0x191b48: ;
    return (DYVal)DYVal();
}

// [0x191ba4..0x191bfc] // Refs: NSUserDefaults
DYVal hook_or_fn_0x191ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = hook_or_fn_0x190fc4(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(doubleForKey:), r2);
    return r1;
}

// [0x191bfc..0x191c70] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x191bfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = hook_or_fn_0x190fc4(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(objectForKey:), r2);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r2, arg3);
    return ((cond != 0) ? DYVal(r3 ) : DYVal(@""));
}

// [0x191c70..0x191d20] // Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter, NSThread, NSUserDefaults
DYVal hook_or_fn_0x191c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x190fc4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!arg1) goto label_0x191cbc;
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg1, r1);
    goto label_0x191cc0;
    r4 = DYMsg(r3, @selector(removeObjectForKey:), r1);
    r5 = DYMsg(r2, @selector(synchronize));
    r6 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r6) goto label_0x191cfc;
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    goto label_0x191d0c;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x191d20, @"DYInsSparkPreferencesChangedNotification", 0);
    return arg1;

label_0x191cbc: ;
label_0x191cc0: ;
label_0x191cfc: ;
label_0x191d0c: ;
    return (DYVal)DYVal();
}

// [0x191d20..0x191d50] // GlobalBlock struct @ 0x73f400 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x191d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    return r1;
}

// [0x191d50..0x191df0] // Refs: NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x191d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x191db0;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    goto label_0x191de0;

label_0x191db0: ;
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x191ddc;
    r8 = DYMsg(arg0, @selector(stringValue));
    goto label_0x191de0;

label_0x191ddc: ;
    return 0;

label_0x191de0: ;
    return (DYVal)DYVal();
}

// [0x191df0..0x19213c] // Refs: r3
DYVal hook_or_fn_0x191df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x120, local_0x1a0, local_0x20, local_0x220, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v8, w1;
    r1 = DYMsg(@[@[@"AWEUserService", @"sharedService"], @[@"DYUserServiceImp", @"sharedInstance"], @[@"AWEAccountManager", @"sharedInstance"], @[@"IESLiveUserServiceImpl", @"sharedInstance"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r1) goto label_0x192108;

label_0x191e3c: ;

label_0x191e40: ;
    if ((*DYVal(v8)) == (*DYVal(r1))) goto label_0x191e58;
    r2 = DYCallSDK(objc_enumerationMutation, @[@[@"AWEUserService", @"sharedService"], @[@"DYUserServiceImp", @"sharedInstance"], @[@"AWEAccountManager", @"sharedInstance"], @[@"IESLiveUserServiceImpl", @"sharedInstance"]]);

label_0x191e58: ;
    r3 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r5 = DYCallSDK(NSSelectorFromString, r4, 1);
    if (!DYCallSDK(NSClassFromString, r3)) goto label_0x192094;
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, r3), r5, 1);
    if (!(r6 & 1)) goto label_0x192094;
    r7 = DYMsg(DYCallSDK(NSClassFromString, r3), r5, 1);
    if (!r7) goto label_0x192094;
    r8 = DYMsg(@[@"userID", @"uid", @"currentUserID"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (!r8) goto label_0x191f50;

label_0x191ed8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x191ee8;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"userID", @"uid", @"currentUserID"]);

label_0x191ee8: ;
    r10 = DYCallSDK(NSSelectorFromString, v8[0]);
    r11 = DYCallSDK(objc_opt_respondsToSelector, r7, r10);
    if (!(r11 & 1)) goto label_0x191f38;
    r12 = hook_or_fn_0x190d78(r7, v8[0]);
    r13 = hook_or_fn_0x191d50(r12, v8[0]);
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x191f34;
    r15 = DYMsg(r13, @selector(isEqualToString:), @"0");
    if (!(r15 & 1)) goto label_0x192118;
    if ((0 + 1) < r8) goto label_0x191edc;
    r16 = DYMsg(@[@"userID", @"uid", @"currentUserID"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (r16) goto label_0x191ed8;
    r17 = DYMsg(@[@"currentLoginUser", @"currentUser", @"currentAccountUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (!r17) goto label_0x192090;

label_0x191f70: ;

label_0x191f78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x191f90;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"currentAccountUser", @"user"]);

label_0x191f90: ;
    r19 = DYCallSDK(NSSelectorFromString, v8[0]);
    r20 = DYCallSDK(objc_opt_respondsToSelector, r7, r19);
    if (!(r20 & 1)) goto label_0x19206c;
    r21 = hook_or_fn_0x190d78(r7, v8[0]);
    if (!r21) goto label_0x19206c;
    r22 = DYMsg(@[@"userID", @"uid", @"idStr", @"id_p"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (!r22) goto label_0x192068;

label_0x191fe0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x191ff8;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"userID", @"uid", @"idStr", @"id_p"]);

label_0x191ff8: ;
    r24 = DYCallSDK(NSSelectorFromString, v8[0]);
    r25 = DYCallSDK(objc_opt_respondsToSelector, r21, r24);
    if (!(r25 & 1)) goto label_0x192048;
    r26 = hook_or_fn_0x190d78(r21, v8[0]);
    r27 = hook_or_fn_0x191d50(r26, v8[0]);
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x192044;
    r29 = DYMsg(r27, @selector(isEqualToString:), @"0");
    if (!(r29 & 1)) goto label_0x192114;
    if ((0 + 1) < r22) goto label_0x191fe4;
    r30 = DYMsg(@[@"userID", @"uid", @"idStr", @"id_p"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (r30) goto label_0x191fe0;

label_0x19206c: ;
    if ((0 + 1) < v0) goto label_0x191f78;
    r31 = DYMsg(@[@"currentLoginUser", @"currentUser", @"currentAccountUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (r31) goto label_0x191f70;

label_0x192094: ;
    if ((0 + 1) < r1) goto label_0x191e40;
    goto label_0x1920ec;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;
    goto label_0x1920d8;

label_0x1920d8: ;
    if (w1 != 1) goto label_0x192138;
    r32 = DYCallSDK(objc_begin_catch);
    r33 = DYCallSDK(objc_end_catch, r32);
    goto label_0x192094;
    r34 = DYMsg(@[@[@"AWEUserService", @"sharedService"], @[@"DYUserServiceImp", @"sharedInstance"], @[@"AWEAccountManager", @"sharedInstance"], @[@"IESLiveUserServiceImpl", @"sharedInstance"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r34) goto label_0x191e3c;

label_0x192108: ;
    goto label_0x19211c;
    if (stack_chk_guard != v8) goto label_0x192134;
    return @"";

label_0x192134: ;

label_0x192138: ;
    r35 = __Unwind_Resume();

label_0x191edc: ;
label_0x191f34: ;
label_0x191f38: ;
label_0x191f50: ;
label_0x191fe4: ;
label_0x192044: ;
label_0x192048: ;
label_0x192068: ;
label_0x192090: ;
label_0x1920ec: ;
label_0x192114: ;
label_0x192118: ;
label_0x19211c: ;
    return (DYVal)DYVal();
}

// [0x19213c..0x1921d4] // Refs: NSNumber
DYVal hook_or_fn_0x19213c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1921a8;
    if (g_data_0x88d448 != -1) goto label_0x1921b4;

label_0x192168: ;
    r2 = DYCallSDK(objc_sync_enter, g_data_0x88d438);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r4 = DYMsg(g_data_0x88d438, @selector(setObject:forKeyedSubscript:), r3, arg0);
    r5 = DYCallSDK(objc_sync_exit, g_data_0x88d438, r3, arg0);

label_0x1921a8: ;
    return arg0;

label_0x1921b4: ;
    r6 = DYCallSDK(dispatch_once, 0x88d448, __global_block_0x1921d4);
    goto label_0x192168;
    r7 = DYCallSDK(objc_sync_exit, g_data_0x88d438, __global_block_0x1921d4);
    r8 = __Unwind_Resume(r6, __global_block_0x1921d4);
    return (DYVal)DYVal();
}

// [0x1921d4..0x192208] // GlobalBlock struct @ 0x73f420 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x1921d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d438 = r1;
    return g_data_0x88d438;
}

// [0x192208..0x19226c] // Refs: UITraitCollection
DYVal hook_or_fn_0x192208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1916ec(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x192240;
    r2 = DYMsg(r1, @selector(traitCollection));
    goto label_0x192254;

label_0x192240: ;
    r3 = DYMsg(objc_getClass("UITraitCollection"), @selector(currentTraitCollection));
    r4 = DYMsg(r3, @selector(userInterfaceStyle));
    return r4;

label_0x192254: ;
    return (DYVal)DYVal();
}

// [0x19226c..0x192304] // Refs: UIImage
DYVal hook_or_fn_0x19226c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1922f0;
    r2 = DYMsg(arg0, @selector(isEqualToString:), @"dy778.redEnvelope");
    if (!r2) goto label_0x1922ac;

label_0x1922ac: ;
    r3 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"envelope.fill");
    if (r3) goto label_0x1922e8;
    r4 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"sparkles");
    goto label_0x1922f4;

label_0x1922f0: ;
    return 0;

label_0x1922e8: ;
label_0x1922f4: ;
    return (DYVal)DYVal();
}

// [0x192304..0x192488] // Refs: NSCharacterSet, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x192304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x192408;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), @"#", @"");
    r6 = DYMsg(r5, @selector(length));
    if (r6 == 6) goto label_0x192390;
    r7 = DYMsg(r5, @selector(length));
    if (r7 != 8) goto label_0x192414;

label_0x192390: ;
    r8 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r5);
    r9 = DYMsg(r8, @selector(scanHexLongLong:), &local_0x8);
    if (!(r9 & 1)) goto label_0x192414;
    r10 = DYMsg(r5, @selector(length));
    if (r10 != 6) goto label_0x192420;
    goto label_0x192460;
    goto label_0x192474;
    goto label_0x192470;

label_0x192420: ;

label_0x192460: ;
    r11 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r11;

label_0x192408: ;
label_0x192414: ;
label_0x192470: ;
label_0x192474: ;
    return (DYVal)DYVal();
}

// [0x192488..0x1924b0]
DYVal hook_or_fn_0x192488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1924b0(@"general", arg0, 0, 0);
}

// [0x1924b0..0x192580]
DYVal hook_or_fn_0x1924b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v6;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x192554;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    goto label_0x192564;

label_0x192554: ;
    if (!v6) goto label_0x192564;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, v6);
    return arg0;

label_0x192564: ;
    return (DYVal)DYVal();
}

// [0x192580..0x1926ac] // Refs: DKPromptContent
DYVal hook_or_fn_0x192580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v2;
    if (!arg0[0x38]) goto label_0x1925a4;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);
    if (!arg0[0x38]) goto label_0x1925b4;

label_0x1925a4: ;
    if (!arg0[0x20]) goto label_0x1925bc;
    goto label_0x1925cc;

label_0x1925b4: ;
    return v0;

label_0x1925bc: ;
    r1 = hook_or_fn_0x1916ec();
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    if (!(arg0[0x48] & 1)) goto label_0x1925e4;
    goto label_0x1925f4;

label_0x1925e4: ;

label_0x1925f4: ;
    r3 = DYMsg(r2, @selector(setTone:), v2);
    r4 = DYMsg(r2, @selector(setProgressMode:), v2);
    r5 = hook_or_fn_0x1926d4(arg0[0x28], arg0[0x49]);
    r6 = DYMsg(r2, @selector(setIcon:), r5);
    r7 = DYMsg(r2, @selector(setTitle:), arg0[0x30]);
    r8 = hook_or_fn_0x192808(arg0[0x28], arg0[0x49], arg0[0x30]);
    r9 = DYMsg(r1, @selector(windowScene));
    if (arg0[0x48] != 1) goto label_0x19267c;
    r10 = hook_or_fn_0x02dd28(r2, r9, r8);
    goto label_0x192688;

label_0x19267c: ;
    r11 = hook_or_fn_0x02e570();
    if (!arg0[0x40]) goto label_0x192698;
    return (arg0[0x40][0x10])(arg0[0x40]);
    return r1;

label_0x1925cc: ;
label_0x192688: ;
label_0x192698: ;
    return (DYVal)DYVal();
}
