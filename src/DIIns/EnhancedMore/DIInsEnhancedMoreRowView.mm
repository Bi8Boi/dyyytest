// ============================================================================
//  DIInsEnhancedMoreRowView.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsEnhancedMoreRowView : UIView
//  Layout    : Binary Class @ 0x887708 | Instance Size: 64 bytes
//  Members   : 5 ivars, 5 properties, 22 methods, 33 helper/hook funcs
//  Pref Keys : DYInsEnhancedMore_Enabled_v2, DYInsEnhancedMore_FloatPosX, DYInsEnhancedMore_FloatPosY, DYInsEnhancedMore_LiveEnabled_v1, DYInsEnhancedMore_OffsetX, DYInsEnhancedMore_OffsetY
//  Class Refs: DAIInsDialogAction, DAILiveLocalGift, DAITheme, DAIVideoExtractor, DIMoreMenuDisplayItem, NSArray, NSDictionary, NSHashTable (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3bfe50..0x3bffd8]
DYVal hook_or_fn_0x3bfe50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x3bffbc;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEAwemePlayVideoViewController");
    if ((r3 & 1)) goto label_0x3bfec0;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"AWEDPlayerFeedPlayerViewController");
    if ((r4 & 1)) goto label_0x3bfec0;
    r5 = DYMsg(r2, @selector(isEqualToString:), @"AWEDPlayerViewController_Merge");
    if ((r5 & 1)) goto label_0x3bfec0;
    r6 = DYCallSDK(NSSelectorFromString, @"setVideoControllerPlaybackRate:", arg1, @"AWEDPlayerViewController_Merge", arg3);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, @"AWEDPlayerViewController_Merge", arg3);
    if (!(r7 & 1)) goto label_0x3bff1c;
    r8 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r8) goto label_0x3bff1c;
    r9 = DYMsg(arg0, @selector(view));
    r10 = DYMsg(r9, @selector(window));
    if (!r10) goto label_0x3bff18;
    r11 = DYMsg(arg0, @selector(view));
    r12 = DYMsg(r11, @selector(isHidden));
    if ((r12 & 1)) goto label_0x3bff1c;
    r13 = DYMsg(arg1, @selector(addObject:), arg0);
    goto label_0x3bff1c;

label_0x3bff1c: ;
    r14 = DYMsg(arg0, @selector(presentedViewController));
    if (!r14) goto label_0x3bff6c;
    r15 = DYMsg(arg0, @selector(presentedViewController));
    r16 = DYMsg(r15, @selector(isBeingDismissed));
    if ((r16 & 1)) goto label_0x3bff6c;
    r17 = DYMsg(arg0, @selector(presentedViewController));
    r18 = hook_or_fn_0x3bfe50(r17, arg1);
    r19 = DYMsg(arg0, @selector(childViewControllers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r20) goto label_0x3bffb4;

label_0x3bff88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bff98;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = hook_or_fn_0x3bfe50((*DYVal(v8))[0], arg1);
    if ((0 + 1) < r20) goto label_0x3bff8c;
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r23) goto label_0x3bff88;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3bffd4;
    return arg0;

label_0x3bffd4: ;

label_0x3bfec0: ;
label_0x3bff18: ;
label_0x3bff6c: ;
label_0x3bff8c: ;
label_0x3bff98: ;
label_0x3bffb4: ;
label_0x3bffbc: ;
    return (DYVal)DYVal();
}

// [0x3bffd8..0x3bffdc]
DYVal hook_or_fn_0x3bffd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3bffdc..0x3c00c8] // GlobalBlock struct @ 0x749e38 | Refs: DAIVideoExtractor, UIAlertAction, UIAlertController
DYVal __global_block_invoke_0x3bffdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(topMostViewController));
    if (!r1) goto label_0x3c00bc;
    r2 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"自定义直播定时", @"输入分钟数（1 ~ 480 分钟），到点自动关闭软件", 1);
    r3 = DYMsg(r2, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x3c0170);
    r4 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r5 = DYMsg(r2, @selector(addAction:), r4);
    r6 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"开始计时", 0, &local_0x8);
    r7 = DYMsg(r2, @selector(addAction:), r6);
    r8 = DYMsg(r1, @selector(presentViewController:animated:completion:), r2, 1, 0);
    return r1;

label_0x3c00bc: ;
    return (DYVal)DYVal();
}

// [0x3c00c8..0x3c0170] // Refs: NSString
DYVal hook_or_fn_0x3c00c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(r3, @selector(integerValue));
    r5 = hook_or_fn_0x1d58bc(((((r4 > 1) ? r4 : (0 + 1)) < 0x1e0) ? ((r4 > 1) ? r4 : (0 + 1)) : 480), arg1, arg2, arg3);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"直播定时 · %ld 分钟");
    r7 = hook_or_fn_0x3ba01c(r6, @"到期前 10 秒可随时续时或取消", 2, arg3);
    return r6;
}

// [0x3c0170..0x3c019c] // GlobalBlock struct @ 0x749e58
DYVal __global_block_invoke_0x3c0170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    r2 = DYMsg(arg1, @selector(setPlaceholder:), @"例如 25");
    return arg1;
}

// [0x3c019c..0x3c01a0]
DYVal hook_or_fn_0x3c019c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3c01a0..0x3c01a4]
DYVal hook_or_fn_0x3c01a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3c01a4..0x3c01fc] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c01a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v20, v21;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(presentComplianceGateFromViewController:onAccepted:), v20, &local_0x8);
    return v21;
}

// [0x3c01fc..0x3c036c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal hook_or_fn_0x3c01fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x30, local_0x58;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"+100 万钻", 0, &local_0x58);
    r3 = DYMsg(r1, @selector(addObject:), r2);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"设为 999 万钻", 1, &local_0x30);
    r5 = DYMsg(r1, @selector(addObject:), r4);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义输入数值…", 1, &local_0x0);
    r7 = DYMsg(r1, @selector(addObject:), r6);
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r9 = DYMsg(r1, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0[0x28], @"suit.diamond", @"设置本地虚拟钻石", @"仅本机显示，零扣真钻", r1);
    return r1;
}

// [0x3c036c..0x3c053c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSString
DYVal hook_or_fn_0x3c036c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x40, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@[@(9007199261256542), @(0x8023b0), @(9007199261256542), @(0x8023e0)], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r2) goto label_0x3c047c;

label_0x3c03cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c03e4;
    r3 = DYCallSDK(objc_enumerationMutation, @[@(9007199261256542), @(0x8023b0), @(9007199261256542), @(0x8023e0)]);

label_0x3c03e4: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Lv.%@");
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r4, 1, &local_0x40);
    r6 = DYMsg(r1, @selector(addObject:), r5);
    if ((0 + 1) < r2) goto label_0x3c03d0;
    r7 = DYMsg(@[@(9007199261256542), @(0x8023b0), @(9007199261256542), @(0x8023e0)], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r7) goto label_0x3c03cc;

label_0x3c047c: ;
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义等级 (1 ~ 75)…", 0, &local_0x10);
    r9 = DYMsg(r1, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r11 = DYMsg(r1, @selector(addObject:), r10);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0[0x28], @"crown", @"设置财富等级", @"仅本地礼物栏显示（1 ~ 75）", r1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3c0538;
    return r1;

label_0x3c0538: ;

label_0x3c03d0: ;
    return (DYVal)DYVal();
}

// [0x3c053c..0x3c0550] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c053c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAILiveLocalGift"), @selector(presentRareGiftVaultFromViewController:), arg0[0x20]);
}

// [0x3c0550..0x3c059c] // Refs: NSString
DYVal hook_or_fn_0x3c0550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x28], @selector(integerValue));
    r2 = DYMsg(arg0[0x20], @selector(setLiveLocalWealthLevel:), r1);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"财富等级 · Lv.%@");
    r4 = hook_or_fn_0x3ba01c(r3, 0, 2, arg3);
    return r3;
}

// [0x3c059c..0x3c0624]
DYVal hook_or_fn_0x3c059c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(liveLocalWealthLevel));
    r2 = hook_or_fn_0x4c3af8(v20, @"财富等级", 1, 75);
    return arg0[0x28];
}

// [0x3c0624..0x3c0668] // Refs: NSString
DYVal hook_or_fn_0x3c0624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setLiveLocalWealthLevel:), arg1);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"财富等级 · Lv.%ld");
    r3 = hook_or_fn_0x3ba01c(r2, 0, 2, arg3);
    return r2;
}

// [0x3c0668..0x3c06e0] // Refs: DAILiveLocalGift, NSString
DYVal hook_or_fn_0x3c0668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0[0x20], @selector(liveLocalDiamondCurrent));
    r2 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondCurrent:), ((((r1 < 0x3b8b87bf) ? DYVal(r1 ) : DYVal(0x3b8b87bf)) + 0xf4000) + 0x240));
    r3 = DYMsg(arg0[0x20], @selector(liveLocalDiamondConfigured));
    r4 = DYMsg(arg0[0x20], @selector(liveLocalDiamondCurrent));
    r5 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondConfigured:), ((r3 > r4) ? DYVal(r3 ) : DYVal(r4)));
    r6 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    r7 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(diamondBalanceText));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"钻石余额 · %@");
    r9 = hook_or_fn_0x3ba01c(r8, 0, 2, arg3);
    return r7;
}

// [0x3c06e0..0x3c0718] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c06e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondConfigured:), 0x98967f);
    r2 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondCurrent:), 0x98967f);
    r3 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    return hook_or_fn_0x3ba01c(@"钻石余额 · 999 万", 0, 2, arg3);
}

// [0x3c0718..0x3c07f8] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x3c0718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"自定义本地钻石数", @"范围 0 ~ 999,999,999", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x38);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"确定", 0, &local_0x8);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(arg0[0x28], @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x3c07f8..0x3c0858] // Refs: NSString
DYVal hook_or_fn_0x3c07f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    r2 = DYMsg(arg0[0x20], @selector(liveLocalDiamondCurrent));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r4 = DYMsg(arg1, @selector(setText:), r3);
    return r3;
}

// [0x3c0858..0x3c0904] // Refs: DAILiveLocalGift, NSString
DYVal hook_or_fn_0x3c0858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(r3, @selector(longLongValue));
    r5 = DYMsg(arg0[0x28], @selector(setLiveLocalDiamondConfigured:), r4);
    r6 = DYMsg(arg0[0x28], @selector(setLiveLocalDiamondCurrent:), r4);
    r7 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    r8 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(diamondBalanceText));
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"钻石余额 · %@");
    r10 = hook_or_fn_0x3ba01c(r9, 0, 2, arg3);
    return r8;
}

// [0x3c0904..0x3c0944] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c0904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setLiveLocalGiftEnabled:), 1);
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(installIfEnabled));
    r3 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    return hook_or_fn_0x3ba01c(@"已开启本地模拟刷礼", 0, 2, arg3);
}

// [0x3c0944..0x3c0948]
DYVal hook_or_fn_0x3c0944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3c0948..0x3c0d74] // Refs: NSArray, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x3c0948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x20;
    DYVal v0, v2, v30, w1;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, v30, arg3);
    if (!arg1) goto label_0x3c0d50;
    if (!arg0) goto label_0x3c0d50;
    if (!r1) goto label_0x3c0d50;
    r2 = DYMsg(@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(count));
    if (arg1 > r2) goto label_0x3c0d50;
    r3 = DYMsg(@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(objectAtIndexedSubscript:), (arg1 - 1));
    r4 = DYCallSDK(NSSelectorFromString, @"streamQualityArray", arg1, (arg1 - 1), arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, r4, (arg1 - 1), arg3);
    if (!(r5 & 1)) goto label_0x3c09e4;
    r6 = DYMsg(arg0, @selector(valueForKey:), @"streamQualityArray");
    goto label_0x3c09e8;
    if (r4 != 1) goto label_0x3c0d70;
    r7 = DYCallSDK(objc_begin_catch, r6, r4, @"streamQualityArray", arg3);
    r8 = DYCallSDK(objc_end_catch, r7, r4, @"streamQualityArray", arg3);

label_0x3c09e4: ;

label_0x3c09e8: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x3c0a04;
    r11 = DYMsg(0, @selector(count));
    if (r11) goto label_0x3c0a30;

label_0x3c0a04: ;
    r12 = DYCallSDK(NSSelectorFromString, @"getQualities");
    r13 = DYCallSDK(objc_opt_respondsToSelector, arg0, r12);
    if (!(r13 & 1)) goto label_0x3c0a30;
    r14 = DYMsg(arg0, r12, v2);

label_0x3c0a30: ;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x3c0d48;
    r17 = DYMsg(r14, @selector(count));
    if (!r17) goto label_0x3c0d48;
    r18 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(r14, @selector(count));
    if (0 >= r20) goto label_0x3c0b7c;
    r21 = DYMsg(r14, @selector(objectAtIndexedSubscript:), 0);
    r22 = DYCallSDK(objc_opt_respondsToSelector, r21, @selector(name), 0);
    if (!(r22 & 1)) goto label_0x3c0ac4;
    r23 = DYMsg(r21, @selector(name));
    goto label_0x3c0adc;

label_0x3c0ac4: ;
    r24 = DYMsg(r21, @selector(valueForKey:), @"name");

label_0x3c0adc: ;
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, v0, r25);
    if (!(r26 & 1)) goto label_0x3c0b50;
    r27 = DYMsg(v0, @selector(length));
    if (!r27) goto label_0x3c0b50;
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r29 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r28, v0);
    r30 = DYMsg(@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(indexOfObject:), v0);
    if (r30 == 9223372036854775807) goto label_0x3c0b48;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r30);
    r32 = DYMsg(r19, @selector(addObject:), r31);

label_0x3c0b48: ;
    goto label_0x3c0a88;
    goto label_0x3c0b64;

label_0x3c0b64: ;
    if (w1 != 1) goto label_0x3c0d70;
    r33 = DYCallSDK(objc_begin_catch);
    r34 = DYCallSDK(objc_end_catch, r33);
    goto label_0x3c0ae0;

label_0x3c0b7c: ;
    if (!(0 + 1)) goto label_0x3c0d3c;
    r35 = DYMsg(r19, @selector(count));
    if (1 >= r35) goto label_0x3c0be8;
    r36 = DYMsg(r19, @selector(objectAtIndexedSubscript:), (1 - 1));
    r37 = DYMsg(r36, @selector(integerValue));
    r38 = DYMsg(r19, @selector(objectAtIndexedSubscript:), 1);
    r39 = DYMsg(r38, @selector(integerValue));
    goto label_0x3c0b8c;
    r40 = DYCallSDK(NSSelectorFromString, @"setResolutionWithIndex:isManual:beginChange:completion:", 1);
    r41 = DYCallSDK(objc_opt_respondsToSelector, r40, r40, 1);
    if (!(r41 & 1)) goto label_0x3c0d38;
    r42 = DYMsg(r18, @selector(objectForKeyedSubscript:), (1 + 1));
    if (!r42) goto label_0x3c0c9c;
    r43 = DYMsg(r42, @selector(integerValue));
    r44 = (DYVal(&local_0x20[0x10]))(&local_0x20, r43, (1 + 1));
    r45 = DYMsg(r44, r40, r44);
    goto label_0x3c0d34;
    if (r40 != 1) goto label_0x3c0d70;
    r46 = DYCallSDK(objc_begin_catch, r45, r40, r44, 1);
    r47 = DYCallSDK(objc_end_catch, r46, r40, r44, 1);
    r48 = DYMsg(@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(indexOfObject:), (1 + 1));
    if (r48 == 9223372036854775807) goto label_0x3c0d34;
    r49 = DYMsg(@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(count));
    if ((r48 + 1) >= r49) goto label_0x3c0d34;
    r50 = DYMsg(@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(objectAtIndexedSubscript:), (r48 + 1));
    r51 = DYMsg(r18, @selector(objectForKeyedSubscript:), r50);
    if (!r51) goto label_0x3c0d24;
    r52 = DYMsg(r51, @selector(integerValue));
    r53 = (DYVal(&local_0x20[0x10]))(&local_0x20, r52, r50, 1);
    r54 = DYMsg(r53, r40, r53);
    goto label_0x3c0d30;
    if (r40 != 1) goto label_0x3c0d70;
    r55 = DYCallSDK(objc_begin_catch, r54, r40, r53, 1);
    r56 = DYCallSDK(objc_end_catch, r55, r40, r53, 1);
    goto label_0x3c0cb4;
    return @selector(iconOnlyMode);
    if (r40 != 1) goto label_0x3c0d70;
    r57 = DYCallSDK(objc_begin_catch, @selector(iconOnlyMode), r40, r53, 1);
    r58 = DYCallSDK(objc_end_catch, r57, r40, r53, 1);
    goto label_0x3c0a30;

label_0x3c0d70: ;
    r59 = __Unwind_Resume();

label_0x3c0a88: ;
label_0x3c0ae0: ;
label_0x3c0b50: ;
label_0x3c0b8c: ;
label_0x3c0be8: ;
label_0x3c0c9c: ;
label_0x3c0cb4: ;
label_0x3c0d24: ;
label_0x3c0d30: ;
label_0x3c0d34: ;
label_0x3c0d38: ;
label_0x3c0d3c: ;
label_0x3c0d48: ;
label_0x3c0d50: ;
    return (DYVal)DYVal();
}

// [0x3c0d74..0x3c0d9c]
DYVal hook_or_fn_0x3c0d74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v1;
    if (arg0[0x28] != 1) goto label_0x3c0d94;
    if ((arg0[0x29] & 1)) goto label_0x3c0d94;

label_0x3c0d94: ;
    return v1;
}

// [0x3c0d9c..0x3c0da0]
DYVal hook_or_fn_0x3c0d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3c0da0..0x3c0da4]
DYVal hook_or_fn_0x3c0da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3c0da4..0x3c0da8]
DYVal hook_or_fn_0x3c0da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3c0da8..0x3c0e68] // Keys: DYInsEnhancedMore_LiveEnabled_v1 | Refs: DIMoreMenuDisplayItem, NSUserDefaults
DYVal hook_or_fn_0x3c0da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"DYInsEnhancedMore_LiveEnabled_v1");
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg1);
    if (!r3) goto label_0x3c0e50;
    r4 = DYMsg(r3, @selector(boolValue));
    if (!r4) goto label_0x3c0e54;
    r5 = DYMsg(objc_getClass("DIMoreMenuDisplayItem"), @selector(new));
    r6 = DYMsg(r5, @selector(setConfigID:), arg1);
    r7 = DYMsg(r5, @selector(setActionID:), arg1);
    r8 = DYMsg(r5, @selector(setTitle:), arg2);
    r9 = DYMsg(r5, @selector(setIconKey:), arg3);
    r10 = DYMsg(r5, @selector(setGroup:), v4);
    r11 = DYMsg(arg0[0x20], @selector(setObject:forKeyedSubscript:), r5, arg1);
    return arg1;

label_0x3c0e50: ;
label_0x3c0e54: ;
    return (DYVal)DYVal();
}

// [0x3c0e68..0x3c0f40] // Refs: NSMutableArray
DYVal hook_or_fn_0x3c0e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x3b9aec(v30, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3c0fec(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x3c0f0c;

label_0x3c0ec4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c0ed4;
    r5 = DYCallSDK(objc_enumerationMutation, r1);
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r7 = DYMsg(r6, @selector(boolValue));
    if (!r7) goto label_0x3c0ef8;
    r8 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x3c0ec8;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x3c0ec4;
    r10 = DYMsg(r3, @selector(count));
    if (r10) goto label_0x3c0f20;
    r11 = DYMsg(r3, @selector(addObject:), @"plugin_settings");
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3c0f3c;
    return r3;

label_0x3c0f3c: ;

label_0x3c0ec8: ;
label_0x3c0ed4: ;
label_0x3c0ef8: ;
label_0x3c0f0c: ;
label_0x3c0f20: ;
    return (DYVal)DYVal();
}

// [0x3c0f40..0x3c0fec]
DYVal hook_or_fn_0x3c0f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x3b9f74(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3c0fc0;

label_0x3c0f7c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3c0f8c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r5 = DYMsg(r4, @selector(isEqualToString:), arg0);
    if ((r5 & 1)) goto label_0x3c0fc8;
    if ((0 + 1) < r2) goto label_0x3c0f80;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x3c0f7c;

label_0x3c0fc0: ;
    goto label_0x3c0fcc;
    if (stack_chk_guard != v8) goto label_0x3c0fe8;
    return 0;

label_0x3c0fe8: ;

label_0x3c0f80: ;
label_0x3c0f8c: ;
label_0x3c0fc8: ;
label_0x3c0fcc: ;
    return (DYVal)DYVal();
}

// [0x3c0fec..0x3c1154] // Keys: DYInsEnhancedMore_Enabled_v2 | Refs: NSDictionary, NSMutableDictionary, NSNumber, NSUserDefaults
DYVal hook_or_fn_0x3c0fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"DYInsEnhancedMore_Enabled_v2");
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = hook_or_fn_0x3b9f74(r3, arg1, @"DYInsEnhancedMore_Enabled_v2", arg3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x3c1134;

label_0x3c1068: ;
    if (@selector(arrayWithObject:) == @selector(iconOnlyMode)) goto label_0x3c1080;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x3c1080: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r2, r8, @"id");
    if (!(r9 & 1)) goto label_0x3c10c0;
    r10 = DYMsg(r2, @selector(objectForKeyedSubscript:), r7);
    goto label_0x3c10c4;

label_0x3c10c0: ;

label_0x3c10c4: ;
    r11 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(boolValue));
    if (!(r11 & 1)) goto label_0x3c10f4;
    r12 = DYMsg(0, @selector(boolValue));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    goto label_0x3c110c;

label_0x3c10f4: ;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(objectForKeyedSubscript:), @"def");
    r15 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r14, r7);
    if ((0 + 1) < r5) goto label_0x3c1074;
    r16 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r16) goto label_0x3c1068;
    if (stack_chk_guard != v8) goto label_0x3c1150;
    return r3;

label_0x3c1150: ;

label_0x3c1074: ;
label_0x3c110c: ;
label_0x3c1134: ;
    return (DYVal)DYVal();
}

// [0x3c1ef0..0x3c1f34]
DYVal hook_or_fn_0x3c1ef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(dotBtn));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x3c1f34..0x3c1f6c]
DYVal hook_or_fn_0x3c1f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(dotBtn));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x3c1f6c..0x3c2024] // Keys: DYInsEnhancedMore_OffsetX, DYInsEnhancedMore_OffsetY | Refs: NSUserDefaults
DYVal hook_or_fn_0x3c1f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsEnhancedMore_OffsetX", arg3);
    r3 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsEnhancedMore_OffsetY", arg3);
    r4 = DYMsg(g_data_0x88f3a0, @selector(allObjects));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x3c2008;

label_0x3c1fdc: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3c1fec;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(refreshOffsetLayout));
    if ((0 + 1) < r5) goto label_0x3c1fe0;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x3c1fdc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3c2020;
    return r1;

label_0x3c2020: ;

label_0x3c1fe0: ;
label_0x3c1fec: ;
label_0x3c2008: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsEnhancedMoreRowView

@implementation DIInsEnhancedMoreRowView

// [0x3c1154..0x3c1300]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreRowView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3c12f4;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_dotBtn = r5;
    r6 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_dotBtn, @selector(setClipsToBounds:), 0);
    r7 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_dotBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTap), 64);
    r8 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(8, 8, 28, 28));
    ((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV = r8;
    r9 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV, @selector(setContentMode:), 2);
    r10 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV, @selector(setUserInteractionEnabled:), 0);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r14 = DYMsg(r13, @selector(setShadowColor:), r12);
    r15 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r16 = DYMsg(r15, @selector(setShadowOpacity:), r12);
    r17 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowRadius:), r12);
    r19 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowOffset:), r12);
    r21 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_dotBtn, @selector(addSubview:), ((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_iconIV);
    r22 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleDragMove:));
    r23 = DYMsg(r22, @selector(setMinimumPressDuration:), r1);
    r24 = DYMsg(((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_dotBtn, @selector(addGestureRecognizer:), r22);
    r25 = DYMsg(r1, @selector(addSubview:), ((DIInsEnhancedMoreRowView *)(id)DYVal(r1))->_dotBtn);
    r26 = DYMsg(r1, @selector(refreshIcon));
    if (g_data_0x88f3a0) goto label_0x3c12ec;
    r27 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f3a0 = r27;
    r28 = DYMsg(g_data_0x88f3a0, @selector(addObject:), r1);

label_0x3c12f4: ;
    return r1;

label_0x3c12ec: ;
    return (id)DYVal();
}

// [0x3c1300..0x3c1380]
- (void)refreshIcon {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(iconIV));
    r2 = hook_or_fn_0x3bc5c4(r1);
    r3 = hook_or_fn_0x3bc6bc(r1);
    r4 = DYCallSDK(CGAffineTransformMakeScale, r3);
    r5 = DYMsg(self, @selector(dotBtn));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    r7 = hook_or_fn_0x3bc730(r5, &local_0x0);
    r8 = DYMsg(self, @selector(dotBtn));
    r9 = DYMsg(r8, @selector(setAlpha:), 8);
    return;
}

// [0x3c1380..0x3c139c]
- (CGSize)intrinsicContentSize {
    return CGSizeMake(80, 44);
}

// [0x3c139c..0x3c14d0]
- (id)di_screenCoordHost {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(interactionVC));
    if (!r1) goto label_0x3c1430;
    r2 = DYMsg(self, @selector(interactionVC));
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x3c1430;
    r4 = DYMsg(self, @selector(interactionVC));
    r5 = DYMsg(r4, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6);
    if (d0 <= 200) goto label_0x3c142c;
    r8 = DYMsg(r5, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8);
    if (d0 > 400) goto label_0x3c14c4;

label_0x3c1430: ;
    r10 = DYMsg(self, @selector(superview));
    if (!r10) goto label_0x3c14bc;

label_0x3c1454: ;
    r11 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x3c14a0;
    r13 = DYMsg(r10, @selector(contentView));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, r11);
    if (d0 <= 200) goto label_0x3c149c;
    r16 = DYMsg(r13, @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, r11);
    if (d0 > 400) goto label_0x3c14c0;

label_0x3c14a0: ;
    r18 = DYMsg(r10, @selector(superview));
    if (r18) goto label_0x3c1454;

label_0x3c14bc: ;

label_0x3c14c4: ;
    return 0;

label_0x3c142c: ;
label_0x3c149c: ;
label_0x3c14c0: ;
    return (id)DYVal();
}

// [0x3c14d0..0x3c178c] // Keys: DYInsEnhancedMore_FloatPosX, DYInsEnhancedMore_FloatPosY, DYInsEnhancedMore_OffsetX, DYInsEnhancedMore_OffsetY
- (void)refreshOffsetLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x0;
    DYVal v3, v30;
    double d0 = 0.0, d1 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30);
    r5 = hook_or_fn_0x4509b4(r4, v30);
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(objectForKey:), @"DYInsEnhancedMore_FloatPosX");
    r8 = DYMsg(r6, @selector(objectForKey:), @"DYInsEnhancedMore_FloatPosY");
    r9 = DYMsg(self, @selector(di_screenCoordHost));
    r10 = DYMsg(self, @selector(dotBtn));
    r11 = DYMsg(r10, @selector(setTransform:), &local_0x0);
    if (!r7) goto label_0x3c15e0;
    if (!r8) goto label_0x3c15e0;
    if (!r9) goto label_0x3c15e0;
    if (d8 <= 1) goto label_0x3c15e0;
    r12 = hook_or_fn_0x3bc6bc(r10, v30, &local_0x0);
    r13 = DYMsg(r9, @selector(window));
    if (!r13) goto label_0x3c16e8;
    r14 = DYMsg(r9, @selector(window));
    r15 = DYMsg(r14, @selector(safeAreaInsets));
    goto label_0x3c16f8;

label_0x3c15e0: ;
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r16, @selector(doubleForKey:), @"DYInsEnhancedMore_OffsetX");
    r18 = DYMsg(r16, @selector(doubleForKey:), @"DYInsEnhancedMore_OffsetY");
    r19 = DYMsg(self, @selector(dotBtn));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake((d9 + -44), 29, 44, d3));
    if (r7) goto label_0x3c1770;
    if (r8) goto label_0x3c1770;
    if (!r9) goto label_0x3c1770;
    if (d8 <= 1) goto label_0x3c1770;
    if (29 <= 1) goto label_0x3c1770;
    r21 = DYMsg(self, @selector(dotBtn));
    r22 = DYMsg(r21, @selector(center));
    r23 = DYMsg(self, @selector(convertPoint:toView:), r9, v3);
    r24 = DYMsg(r6, @selector(setDouble:forKey:), @"DYInsEnhancedMore_FloatPosX", v3);
    r25 = DYMsg(r6, @selector(setDouble:forKey:), @"DYInsEnhancedMore_FloatPosY", v3);
    goto label_0x3c1770;

label_0x3c16e8: ;
    r26 = DYMsg(r9, @selector(safeAreaInsets));
    r27 = DYMsg(r9, @selector(bounds));
    r28 = DYCallSDK(CGRectGetHeight, r27);
    r29 = DYMsg(r9, @selector(bounds));
    r30 = DYCallSDK(CGRectGetWidth, r29);
    r31 = DYMsg(r7, @selector(doubleValue));
    r32 = DYMsg(r8, @selector(doubleValue));
    r33 = DYMsg(self, @selector(convertPoint:fromView:), r9, v3);
    r34 = DYMsg(self, @selector(dotBtn));
    r35 = DYMsg(r34, @selector(setFrame:), CGRectMake((d0 - d8), d1, 44, d3));
    r36 = DYMsg(self, @selector(refreshIcon));
    return;

label_0x3c16f8: ;
label_0x3c1770: ;
    return;
}

// [0x3c178c..0x3c17c0]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreRowView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(refreshOffsetLayout));
    return;
}

// [0x3c17c0..0x3c1828]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreRowView")), @selector(pointInside:withEvent:), pointInside, withEvent);
    if (!(r1 & 1)) goto label_0x3c17f4;
    goto label_0x3c181c;

label_0x3c17f4: ;
    r2 = DYMsg(1, @selector(dotBtn));
    r3 = DYMsg(r2, @selector(frame));
    r4 = DYCallSDK(CGRectInset, r3);
    r5 = DYCallSDK(CGRectContainsPoint, r4);

label_0x3c181c: ;
    return r5;
}

// [0x3c1828..0x3c19bc]
- (BOOL)isVisiblyActiveInWindow:(id)isVisiblyActiveInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x3c18c0;
    if (!isVisiblyActiveInWindow) goto label_0x3c1880;
    r2 = DYMsg(self, @selector(window));
    if (r2 == isVisiblyActiveInWindow) goto label_0x3c1884;
    goto label_0x3c18c0;
    r3 = DYMsg(self, @selector(isHidden));
    if ((r3 & 1)) goto label_0x3c18c0;
    r4 = DYMsg(self, @selector(alpha));
    if (isVisiblyActiveInWindow > 0.05) goto label_0x3c18c0;
    r5 = DYMsg(self, @selector(dotBtn));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectIsEmpty, r6, v30, isVisiblyActiveInWindow);
    if (!(r7 & 1)) goto label_0x3c18d4;

label_0x3c18c0: ;
    return 0;

label_0x3c18d4: ;
    r8 = DYMsg(0, @selector(superview));
    if (!r8) goto label_0x3c1938;

label_0x3c18ec: ;
    r9 = DYMsg(0, @selector(window));
    if (r8 == r9) goto label_0x3c1938;
    r10 = DYMsg(r8, @selector(isHidden));
    if ((r10 & 1)) goto label_0x3c19b0;
    r11 = DYMsg(r8, @selector(alpha));
    if (d0 > d8) goto label_0x3c19b0;
    r12 = DYMsg(r8, @selector(superview));
    if (r12) goto label_0x3c18ec;
    r13 = DYMsg(0, @selector(dotBtn));
    r14 = DYMsg(0, @selector(dotBtn));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(0, @selector(window));
    r17 = DYMsg(r13, @selector(convertRect:toView:), r16, v3);
    r18 = DYMsg(0, @selector(window));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectIntersectsRect, r19, r16);
    goto label_0x3c19b4;

label_0x3c19b0: ;
    goto label_0x3c18c4;

label_0x3c1880: ;
label_0x3c1884: ;
label_0x3c18c4: ;
label_0x3c1938: ;
label_0x3c19b4: ;
    return (BOOL)DYVal();
}

// [0x3c19bc..0x3c1a58]
- (BOOL)isWindowPointInHotzone:(CGPoint)isWindowPointInHotzone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v3;
    r1 = DYMsg(self, @selector(window));
    r2 = DYMsg(self, @selector(isVisiblyActiveInWindow:), r1);
    if (!r2) goto label_0x3c1a4c;
    r3 = DYMsg(self, @selector(dotBtn));
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r3, @selector(convertPoint:fromView:), r4, v3);
    r6 = DYMsg(self, @selector(dotBtn));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectInset, r7, r4);
    r9 = DYCallSDK(CGRectContainsPoint, r8, r4);
    goto label_0x3c1a50;

label_0x3c1a4c: ;

label_0x3c1a50: ;
    return v0;
}

// [0x3c1a58..0x3c1ad0]
- (void)handleTap {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    double d0 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, self);
    if ((d0 - 0) <= 0.25) goto label_0x3c1a84;
    return;

label_0x3c1a84: ;
    *(v8 + 0xc58) = d0;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(dotBtn));
    r5 = DYMsg(self, @selector(interactionVC));
    r6 = hook_or_fn_0x3bd474(r4, r5, 0);
    return;
}

// [0x3c1ad0..0x3c1df4]
- (void)handleDragMove:(id)handleDragMove {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x0, local_0x30;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x3c1de4;
    r2 = DYMsg(handleDragMove, @selector(locationInView:), r1);
    r3 = hook_or_fn_0x3bc6bc(r2, v30, r1);
    r4 = DYMsg(handleDragMove, @selector(state));
    if (r4 != 1) goto label_0x3c1be4;
    r5 = DYMsg(self, @selector(setDragStartWinPt:), r1);
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, v30, r1);
    r8 = DYMsg(self, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, v30, r1);
    r10 = hook_or_fn_0x4509b4(r9, v30, r1);
    r11 = DYMsg(self, @selector(dotBtn));
    r12 = DYMsg(r11, @selector(center));
    r13 = DYMsg(self, @selector(dotBtn));
    r14 = DYMsg(r13, @selector(center));
    r15 = DYMsg(self, @selector(setDragOrigOffset:), r1);
    r16 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r17 = DYMsg(r16, @selector(impactOccurred));
    r18 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x30, v3);
    goto label_0x3c1de4;
    r19 = DYMsg(handleDragMove, @selector(state));
    if (r19 != 2) goto label_0x3c1cf4;
    r20 = DYMsg(self, @selector(dragOrigOffset));
    r21 = DYMsg(self, @selector(dragStartWinPt));
    r22 = DYMsg(self, @selector(dragOrigOffset));
    r23 = DYMsg(self, @selector(dragStartWinPt));
    r24 = DYMsg(self, @selector(bounds));
    r25 = DYCallSDK(CGRectGetWidth, r24, v30, &local_0x30);
    r26 = DYMsg(self, @selector(bounds));
    r27 = DYCallSDK(CGRectGetHeight, r26, v30, &local_0x30);
    r28 = hook_or_fn_0x4509b4(r27, v30, &local_0x30);
    r29 = DYMsg(self, @selector(convertPoint:toView:), r1, v3);
    r30 = DYMsg(r1, @selector(safeAreaInsets));
    r31 = DYMsg(r1, @selector(bounds));
    r32 = DYMsg(r1, @selector(safeAreaInsets));
    r33 = DYMsg(r1, @selector(bounds));
    r34 = DYMsg(self, @selector(convertPoint:fromView:), r1, v3);
    r35 = DYMsg(self, @selector(dotBtn));
    r36 = DYMsg(r35, @selector(setCenter:), r1);
    goto label_0x3c1de4;
    r37 = DYMsg(r35, @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, v30, r1);
    r39 = DYMsg(r35, @selector(bounds));
    r40 = DYCallSDK(CGRectGetHeight, r39, v30, r1);
    r41 = hook_or_fn_0x4509b4(r40, v30, r1);
    r42 = DYMsg(r35, @selector(dotBtn));
    r43 = DYMsg(r42, @selector(center));
    r44 = DYMsg(r35, @selector(dotBtn));
    r45 = DYMsg(r44, @selector(center));
    r46 = DYMsg(r35, @selector(di_screenCoordHost));
    r47 = DYMsg(r35, @selector(dotBtn));
    r48 = DYMsg(r47, @selector(center));
    r49 = DYMsg(r35, @selector(convertPoint:toView:), ((r46 == 0) ? DYVal(r1 ) : DYVal(r46)), v3);
    r50 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x0, v3);
    r51 = hook_or_fn_0x3c1f6c(r50, v30, &local_0x0);
    r52 = hook_or_fn_0x3be708(r51, v30, &local_0x0);
    return;

label_0x3c1be4: ;
label_0x3c1cf4: ;
label_0x3c1de4: ;
    return;
}

// [0x3c1df4..0x3c1e00]
- (id)dotBtn {
    return self->_dotBtn;
}

// [0x3c1e00..0x3c1e2c]
- (void)setDotBtn:(id)dotBtn {
    self->_dotBtn = dotBtn;
    return;
}

// [0x3c1e2c..0x3c1e38]
- (id)iconIV {
    return self->_iconIV;
}

// [0x3c1e38..0x3c1e64]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}

// [0x3c1e64..0x3c1e80]
- (id)interactionVC {
    return self->_interactionVC;
}

// [0x3c1e80..0x3c1e90]
- (void)setInteractionVC:(id)interactionVC {
    self->_interactionVC = interactionVC;
    return;
}

// [0x3c1e90..0x3c1e9c]
- (CGPoint)dragStartWinPt {
    return self->_dragStartWinPt;
}

// [0x3c1e9c..0x3c1ea8]
- (void)setDragStartWinPt:(CGPoint)dragStartWinPt {
    self->_dragStartWinPt = dragStartWinPt;
    return;
}

// [0x3c1ea8..0x3c1eb4]
- (CGPoint)dragOrigOffset {
    return self->_dragOrigOffset;
}

// [0x3c1eb4..0x3c1ec0]
- (void)setDragOrigOffset:(CGPoint)dragOrigOffset {
    self->_dragOrigOffset = dragOrigOffset;
    return;
}


@end
