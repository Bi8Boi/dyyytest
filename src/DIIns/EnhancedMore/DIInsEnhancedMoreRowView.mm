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
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = [(id)r2 isEqualToString:@"AWEAwemePlayVideoViewController"];
    if ((r3 & 1)) goto label_0x3bfec0;
    r4 = [(id)r2 isEqualToString:@"AWEDPlayerFeedPlayerViewController"];
    if ((r4 & 1)) goto label_0x3bfec0;
    r5 = [(id)r2 isEqualToString:@"AWEDPlayerViewController_Merge"];
    if ((r5 & 1)) goto label_0x3bfec0;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"setVideoControllerPlaybackRate:", arg1, @"AWEDPlayerViewController_Merge", arg3);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r6, @"AWEDPlayerViewController_Merge", arg3);
    if (!(r7 & 1)) goto label_0x3bff1c;
    r8 = [(id)arg0 isViewLoaded];
    if (!r8) goto label_0x3bff1c;
    r9 = [(id)arg0 view];
    r10 = [(id)r9 window];
    if (!r10) goto label_0x3bff18;
    r11 = [(id)arg0 view];
    r12 = [(id)r11 isHidden];
    if ((r12 & 1)) goto label_0x3bff1c;
    r13 = [(id)arg1 addObject:arg0];
    goto label_0x3bff1c;

label_0x3bff1c: ;
    r14 = [(id)arg0 presentedViewController];
    if (!r14) goto label_0x3bff6c;
    r15 = [(id)arg0 presentedViewController];
    r16 = [(id)r15 isBeingDismissed];
    if ((r16 & 1)) goto label_0x3bff6c;
    r17 = [(id)arg0 presentedViewController];
    r18 = hook_or_fn_0x3bfe50(r17, arg1);
    r19 = [(id)arg0 childViewControllers];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r20) goto label_0x3bffb4;

label_0x3bff88: ;
    if ((*v8) == (*v8)) goto label_0x3bff98;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = hook_or_fn_0x3bfe50((*v8)[0], arg1);
    if ((0 + 1) < r20) goto label_0x3bff8c;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r23) goto label_0x3bff88;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3bffd4;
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
    return [arg0[0x20] layoutMenuCard];
}

// [0x3bffdc..0x3c00c8] // GlobalBlock struct @ 0x749e38 | Refs: DAIVideoExtractor, UIAlertAction, UIAlertController
DYVal __global_block_invoke_0x3bffdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [DAIVideoExtractor topMostViewController];
    if (!r1) goto label_0x3c00bc;
    r2 = [UIAlertController alertControllerWithTitle:@"自定义直播定时" message:@"输入分钟数（1 ~ 480 分钟），到点自动关闭软件" preferredStyle:1];
    r3 = [(id)r2 addTextFieldWithConfigurationHandler:__global_block_0x3c0170];
    r4 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r5 = [(id)r2 addAction:r4];
    r6 = [UIAlertAction actionWithTitle:@"开始计时" style:0 handler:&local_0x8];
    r7 = [(id)r2 addAction:r6];
    r8 = [(id)r1 presentViewController:r2 animated:1 completion:0];
    return r1;

label_0x3c00bc: ;
    return (DYVal)DYVal();
}

// [0x3c00c8..0x3c0170] // Refs: NSString
DYVal hook_or_fn_0x3c00c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [(id)r3 integerValue];
    r5 = hook_or_fn_0x1d58bc(((((r4 > 1) ? r4 : (0 + 1)) < 0x1e0) ? ((r4 > 1) ? r4 : (0 + 1)) : 480), arg1, arg2, arg3);
    r6 = [NSString stringWithFormat:@"直播定时 · %ld 分钟"];
    r7 = hook_or_fn_0x3ba01c(r6, @"到期前 10 秒可随时续时或取消", 2, arg3);
    return r6;
}

// [0x3c0170..0x3c019c] // GlobalBlock struct @ 0x749e58
DYVal __global_block_invoke_0x3c0170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 setKeyboardType:4];
    r2 = [(id)arg1 setPlaceholder:@"例如 25"];
    return arg1;
}

// [0x3c019c..0x3c01a0]
DYVal hook_or_fn_0x3c019c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutMenuCard];
}

// [0x3c01a0..0x3c01a4]
DYVal hook_or_fn_0x3c01a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutMenuCard];
}

// [0x3c01a4..0x3c01fc] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c01a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v20, v21;
    r1 = [DAILiveLocalGift presentComplianceGateFromViewController:v20 onAccepted:&local_0x8];
    return v21;
}

// [0x3c01fc..0x3c036c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal hook_or_fn_0x3c01fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x30, local_0x58;
    r1 = [NSMutableArray array];
    r2 = [DAIInsDialogAction actionWithTitle:@"+100 万钻" style:0 handler:&local_0x58];
    r3 = [(id)r1 addObject:r2];
    r4 = [DAIInsDialogAction actionWithTitle:@"设为 999 万钻" style:1 handler:&local_0x30];
    r5 = [(id)r1 addObject:r4];
    r6 = [DAIInsDialogAction actionWithTitle:@"自定义输入数值…" style:1 handler:&local_0x0];
    r7 = [(id)r1 addObject:r6];
    r8 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r9 = [(id)r1 addObject:r8];
    r10 = [DAITheme presentInsActionsDialogFromViewController:arg0[0x28] symbolName:@"suit.diamond" title:@"设置本地虚拟钻石" message:@"仅本机显示，零扣真钻" actions:r1];
    return r1;
}

// [0x3c036c..0x3c053c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSString
DYVal hook_or_fn_0x3c036c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x40, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [@[@(9007199261256542), 0x8023b0, @(9007199261256542), 0x8023e0] countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r2) goto label_0x3c047c;

label_0x3c03cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c03e4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@(9007199261256542), 0x8023b0, @(9007199261256542), 0x8023e0]);

label_0x3c03e4: ;
    r4 = [NSString stringWithFormat:@"Lv.%@"];
    r5 = [DAIInsDialogAction actionWithTitle:r4 style:1 handler:&local_0x40];
    r6 = [(id)r1 addObject:r5];
    if ((0 + 1) < r2) goto label_0x3c03d0;
    r7 = [@[@(9007199261256542), 0x8023b0, @(9007199261256542), 0x8023e0] countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r7) goto label_0x3c03cc;

label_0x3c047c: ;
    r8 = [DAIInsDialogAction actionWithTitle:@"自定义等级 (1 ~ 75)…" style:0 handler:&local_0x10];
    r9 = [(id)r1 addObject:r8];
    r10 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r11 = [(id)r1 addObject:r10];
    r12 = [DAITheme presentInsActionsDialogFromViewController:arg0[0x28] symbolName:@"crown" title:@"设置财富等级" message:@"仅本地礼物栏显示（1 ~ 75）" actions:r1];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3c0538;
    return r1;

label_0x3c0538: ;

label_0x3c03d0: ;
    return (DYVal)DYVal();
}

// [0x3c053c..0x3c0550] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c053c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [DAILiveLocalGift presentRareGiftVaultFromViewController:arg0[0x20]];
}

// [0x3c0550..0x3c059c] // Refs: NSString
DYVal hook_or_fn_0x3c0550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x28] integerValue];
    r2 = [arg0[0x20] setLiveLocalWealthLevel:r1];
    r3 = [NSString stringWithFormat:@"财富等级 · Lv.%@"];
    r4 = hook_or_fn_0x3ba01c(r3, 0, 2, arg3);
    return r3;
}

// [0x3c059c..0x3c0624]
DYVal hook_or_fn_0x3c059c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v20;
    r1 = [(id)arg0 liveLocalWealthLevel];
    r2 = hook_or_fn_0x4c3af8(v20, @"财富等级", 1, 75);
    return arg0[0x28];
}

// [0x3c0624..0x3c0668] // Refs: NSString
DYVal hook_or_fn_0x3c0624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] setLiveLocalWealthLevel:arg1];
    r2 = [NSString stringWithFormat:@"财富等级 · Lv.%ld"];
    r3 = hook_or_fn_0x3ba01c(r2, 0, 2, arg3);
    return r2;
}

// [0x3c0668..0x3c06e0] // Refs: DAILiveLocalGift, NSString
DYVal hook_or_fn_0x3c0668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [arg0[0x20] liveLocalDiamondCurrent];
    r2 = [arg0[0x20] setLiveLocalDiamondCurrent:((((r1 < 0x3b8b87bf) ? r1 : 0x3b8b87bf) + 0xf4000) + 0x240)];
    r3 = [arg0[0x20] liveLocalDiamondConfigured];
    r4 = [arg0[0x20] liveLocalDiamondCurrent];
    r5 = [arg0[0x20] setLiveLocalDiamondConfigured:((r3 > r4) ? r3 : r4)];
    r6 = [DAILiveLocalGift refreshGiftStoreDiamondUI];
    r7 = [DAILiveLocalGift diamondBalanceText];
    r8 = [NSString stringWithFormat:@"钻石余额 · %@"];
    r9 = hook_or_fn_0x3ba01c(r8, 0, 2, arg3);
    return r7;
}

// [0x3c06e0..0x3c0718] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c06e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] setLiveLocalDiamondConfigured:0x98967f];
    r2 = [arg0[0x20] setLiveLocalDiamondCurrent:0x98967f];
    r3 = [DAILiveLocalGift refreshGiftStoreDiamondUI];
    return hook_or_fn_0x3ba01c(@"钻石余额 · 999 万", 0, 2, arg3);
}

// [0x3c0718..0x3c07f8] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x3c0718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = [UIAlertController alertControllerWithTitle:@"自定义本地钻石数" message:@"范围 0 ~ 999,999,999" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x38];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"确定" style:0 handler:&local_0x8];
    r6 = [(id)r1 addAction:r5];
    r7 = [arg0[0x28] presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x3c07f8..0x3c0858] // Refs: NSString
DYVal hook_or_fn_0x3c07f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setKeyboardType:4];
    r2 = [arg0[0x20] liveLocalDiamondCurrent];
    r3 = [NSString stringWithFormat:@"%lld"];
    r4 = [(id)arg1 setText:r3];
    return r3;
}

// [0x3c0858..0x3c0904] // Refs: DAILiveLocalGift, NSString
DYVal hook_or_fn_0x3c0858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [(id)r3 longLongValue];
    r5 = [arg0[0x28] setLiveLocalDiamondConfigured:r4];
    r6 = [arg0[0x28] setLiveLocalDiamondCurrent:r4];
    r7 = [DAILiveLocalGift refreshGiftStoreDiamondUI];
    r8 = [DAILiveLocalGift diamondBalanceText];
    r9 = [NSString stringWithFormat:@"钻石余额 · %@"];
    r10 = hook_or_fn_0x3ba01c(r9, 0, 2, arg3);
    return r8;
}

// [0x3c0904..0x3c0944] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x3c0904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] setLiveLocalGiftEnabled:1];
    r2 = [DAILiveLocalGift installIfEnabled];
    r3 = [DAILiveLocalGift refreshGiftStoreDiamondUI];
    return hook_or_fn_0x3ba01c(@"已开启本地模拟刷礼", 0, 2, arg3);
}

// [0x3c0944..0x3c0948]
DYVal hook_or_fn_0x3c0944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutMenuCard];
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
    r2 = [@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] count];
    if (arg1 > r2) goto label_0x3c0d50;
    r3 = [@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] objectAtIndexedSubscript:(arg1 - 1)];
    r4 = DY_SDK_CALL(NSSelectorFromString, @"streamQualityArray", arg1, (arg1 - 1), arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r4, (arg1 - 1), arg3);
    if (!(r5 & 1)) goto label_0x3c09e4;
    r6 = [(id)arg0 valueForKey:@"streamQualityArray"];
    goto label_0x3c09e8;
    if (r4 != 1) goto label_0x3c0d70;
    r7 = DY_SDK_CALL(objc_begin_catch, r6, r4, @"streamQualityArray", arg3);
    r8 = DY_SDK_CALL(objc_end_catch, r7, r4, @"streamQualityArray", arg3);

label_0x3c09e4: ;

label_0x3c09e8: ;
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x3c0a04;
    r11 = [0 count];
    if (r11) goto label_0x3c0a30;

label_0x3c0a04: ;
    r12 = DY_SDK_CALL(NSSelectorFromString, @"getQualities");
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r12);
    if (!(r13 & 1)) goto label_0x3c0a30;
    r14 = objc_msgSend(arg0, r12, v2);

label_0x3c0a30: ;
    r15 = [NSArray class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x3c0d48;
    r17 = [(id)r14 count];
    if (!r17) goto label_0x3c0d48;
    r18 = [NSMutableDictionary dictionary];
    r19 = [NSMutableArray array];
    r20 = [(id)r14 count];
    if (0 >= r20) goto label_0x3c0b7c;
    r21 = [(id)r14 objectAtIndexedSubscript:0];
    r22 = DY_SDK_CALL(objc_opt_respondsToSelector, r21, @selector(name), 0);
    if (!(r22 & 1)) goto label_0x3c0ac4;
    r23 = [(id)r21 name];
    goto label_0x3c0adc;

label_0x3c0ac4: ;
    r24 = [(id)r21 valueForKey:@"name"];

label_0x3c0adc: ;
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, v0, r25);
    if (!(r26 & 1)) goto label_0x3c0b50;
    r27 = [(id)v0 length];
    if (!r27) goto label_0x3c0b50;
    r28 = [NSNumber numberWithInteger:0];
    r29 = [(id)r18 setObject:r28 forKeyedSubscript:v0];
    r30 = [@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] indexOfObject:v0];
    if (r30 == 9223372036854775807) goto label_0x3c0b48;
    r31 = [NSNumber numberWithInteger:r30];
    r32 = [(id)r19 addObject:r31];

label_0x3c0b48: ;
    goto label_0x3c0a88;
    goto label_0x3c0b64;

label_0x3c0b64: ;
    if (w1 != 1) goto label_0x3c0d70;
    r33 = DY_SDK_CALL(objc_begin_catch);
    r34 = DY_SDK_CALL(objc_end_catch, r33);
    goto label_0x3c0ae0;

label_0x3c0b7c: ;
    if (!(0 + 1)) goto label_0x3c0d3c;
    r35 = [(id)r19 count];
    if (1 >= r35) goto label_0x3c0be8;
    r36 = [(id)r19 objectAtIndexedSubscript:(1 - 1)];
    r37 = [(id)r36 integerValue];
    r38 = [(id)r19 objectAtIndexedSubscript:1];
    r39 = [(id)r38 integerValue];
    goto label_0x3c0b8c;
    r40 = DY_SDK_CALL(NSSelectorFromString, @"setResolutionWithIndex:isManual:beginChange:completion:", 1);
    r41 = DY_SDK_CALL(objc_opt_respondsToSelector, r40, r40, 1);
    if (!(r41 & 1)) goto label_0x3c0d38;
    r42 = [(id)r18 objectForKeyedSubscript:(1 + 1)];
    if (!r42) goto label_0x3c0c9c;
    r43 = [(id)r42 integerValue];
    r44 = (&local_0x20[0x10])(&local_0x20, r43, (1 + 1));
    r45 = objc_msgSend(r44, r40, r44);
    goto label_0x3c0d34;
    if (r40 != 1) goto label_0x3c0d70;
    r46 = DY_SDK_CALL(objc_begin_catch, r45, r40, r44, 1);
    r47 = DY_SDK_CALL(objc_end_catch, r46, r40, r44, 1);
    r48 = [@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] indexOfObject:(1 + 1)];
    if (r48 == 9223372036854775807) goto label_0x3c0d34;
    r49 = [@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] count];
    if ((r48 + 1) >= r49) goto label_0x3c0d34;
    r50 = [@[@"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] objectAtIndexedSubscript:(r48 + 1)];
    r51 = [(id)r18 objectForKeyedSubscript:r50];
    if (!r51) goto label_0x3c0d24;
    r52 = [(id)r51 integerValue];
    r53 = (&local_0x20[0x10])(&local_0x20, r52, r50, 1);
    r54 = objc_msgSend(r53, r40, r53);
    goto label_0x3c0d30;
    if (r40 != 1) goto label_0x3c0d70;
    r55 = DY_SDK_CALL(objc_begin_catch, r54, r40, r53, 1);
    r56 = DY_SDK_CALL(objc_end_catch, r55, r40, r53, 1);
    goto label_0x3c0cb4;
    return @selector(iconOnlyMode);
    if (r40 != 1) goto label_0x3c0d70;
    r57 = DY_SDK_CALL(objc_begin_catch, @selector(iconOnlyMode), r40, r53, 1);
    r58 = DY_SDK_CALL(objc_end_catch, r57, r40, r53, 1);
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
    return [arg0[0x20] layoutMenuCard];
}

// [0x3c0da0..0x3c0da4]
DYVal hook_or_fn_0x3c0da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutMenuCard];
}

// [0x3c0da4..0x3c0da8]
DYVal hook_or_fn_0x3c0da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutMenuCard];
}

// [0x3c0da8..0x3c0e68] // Keys: DYInsEnhancedMore_LiveEnabled_v1 | Refs: DIMoreMenuDisplayItem, NSUserDefaults
DYVal hook_or_fn_0x3c0da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryForKey:@"DYInsEnhancedMore_LiveEnabled_v1"];
    r3 = [(id)r2 objectForKeyedSubscript:arg1];
    if (!r3) goto label_0x3c0e50;
    r4 = [(id)r3 boolValue];
    if (!r4) goto label_0x3c0e54;
    r5 = [DIMoreMenuDisplayItem new];
    r6 = [(id)r5 setConfigID:arg1];
    r7 = [(id)r5 setActionID:arg1];
    r8 = [(id)r5 setTitle:arg2];
    r9 = [(id)r5 setIconKey:arg3];
    r10 = [(id)r5 setGroup:v4];
    r11 = [arg0[0x20] setObject:r5 forKeyedSubscript:arg1];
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
    r3 = [NSMutableArray array];
    r4 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x3c0f0c;

label_0x3c0ec4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c0ed4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r6 = [(id)r2 objectForKeyedSubscript:(*v8)[0]];
    r7 = [(id)r6 boolValue];
    if (!r7) goto label_0x3c0ef8;
    r8 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x3c0ec8;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x3c0ec4;
    r10 = [(id)r3 count];
    if (r10) goto label_0x3c0f20;
    r11 = [(id)r3 addObject:@"plugin_settings"];
    if ((*stack_chk_guard) != (*v8)) goto label_0x3c0f3c;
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
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x3c0fc0;

label_0x3c0f7c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3c0f8c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r5 = [(id)r4 isEqualToString:arg0];
    if ((r5 & 1)) goto label_0x3c0fc8;
    if ((0 + 1) < r2) goto label_0x3c0f80;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x3c0f7c;

label_0x3c0fc0: ;
    goto label_0x3c0fcc;
    if ((*stack_chk_guard) != v8) goto label_0x3c0fe8;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryForKey:@"DYInsEnhancedMore_Enabled_v2"];
    r3 = [NSMutableDictionary dictionary];
    r4 = hook_or_fn_0x3b9f74(r3, arg1, @"DYInsEnhancedMore_Enabled_v2", arg3);
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x3c1134;

label_0x3c1068: ;
    if (@selector(arrayWithObject:) == @selector(iconOnlyMode)) goto label_0x3c1080;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3c1080: ;
    r7 = [v8[0] objectForKeyedSubscript:@"id"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r8, @"id");
    if (!(r9 & 1)) goto label_0x3c10c0;
    r10 = [(id)r2 objectForKeyedSubscript:r7];
    goto label_0x3c10c4;

label_0x3c10c0: ;

label_0x3c10c4: ;
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(boolValue));
    if (!(r11 & 1)) goto label_0x3c10f4;
    r12 = [0 boolValue];
    r13 = [NSNumber numberWithBool:r12];
    goto label_0x3c110c;

label_0x3c10f4: ;
    r14 = [NSNumber objectForKeyedSubscript:@"def"];
    r15 = [(id)r3 setObject:r14 forKeyedSubscript:r7];
    if ((0 + 1) < r5) goto label_0x3c1074;
    r16 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r16) goto label_0x3c1068;
    if ((*stack_chk_guard) != v8) goto label_0x3c1150;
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
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] dotBtn];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x3c1f34..0x3c1f6c]
DYVal hook_or_fn_0x3c1f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] dotBtn];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x3c1f6c..0x3c2024] // Keys: DYInsEnhancedMore_OffsetX, DYInsEnhancedMore_OffsetY | Refs: NSUserDefaults
DYVal hook_or_fn_0x3c1f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setDouble:@"DYInsEnhancedMore_OffsetX" forKey:arg3];
    r3 = [(id)r1 setDouble:@"DYInsEnhancedMore_OffsetY" forKey:arg3];
    r4 = [(id)g_data_0x88f3a0 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x3c2008;

label_0x3c1fdc: ;
    if ((*v8) == g_data_0x88f000) goto label_0x3c1fec;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] refreshOffsetLayout];
    if ((0 + 1) < r5) goto label_0x3c1fe0;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x3c1fdc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3c2020;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3c12f4;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [UIButton buttonWithType:0];
    r1->_dotBtn = r5;
    r6 = [r1->_dotBtn setClipsToBounds:0];
    r7 = [r1->_dotBtn addTarget:r1 action:@selector(handleTap) forControlEvents:64];
    r8 = [[UIImageView alloc] initWithFrame:CGRectMake(8, 8, 28, 28)];
    r1->_iconIV = r8;
    r9 = [r1->_iconIV setContentMode:2];
    r10 = [r1->_iconIV setUserInteractionEnabled:0];
    r11 = [UIColor blackColor];
    r12 = [(id)r11 CGColor];
    r13 = [r1->_iconIV layer];
    r14 = [(id)r13 setShadowColor:r12];
    r15 = [r1->_iconIV layer];
    r16 = [(id)r15 setShadowOpacity:r12];
    r17 = [r1->_iconIV layer];
    r18 = [(id)r17 setShadowRadius:r12];
    r19 = [r1->_iconIV layer];
    r20 = [(id)r19 setShadowOffset:r12];
    r21 = [r1->_dotBtn addSubview:r1->_iconIV];
    r22 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleDragMove:)];
    r23 = [(id)r22 setMinimumPressDuration:r1];
    r24 = [r1->_dotBtn addGestureRecognizer:r22];
    r25 = [(id)r1 addSubview:r1->_dotBtn];
    r26 = [(id)r1 refreshIcon];
    if (g_data_0x88f3a0) goto label_0x3c12ec;
    r27 = [NSHashTable weakObjectsHashTable];
    g_data_0x88f3a0 = r27;
    r28 = [(id)g_data_0x88f3a0 addObject:r1];

label_0x3c12f4: ;
    return r1;

label_0x3c12ec: ;
    return (id)DYVal();
}

// [0x3c1300..0x3c1380]
- (void)refreshIcon {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = [self iconIV];
    r2 = hook_or_fn_0x3bc5c4(r1);
    r3 = hook_or_fn_0x3bc6bc(r1);
    r4 = DY_SDK_CALL(CGAffineTransformMakeScale, r3);
    r5 = [self dotBtn];
    r6 = [(id)r5 setTransform:&local_0x0];
    r7 = hook_or_fn_0x3bc730(r5, &local_0x0);
    r8 = [self dotBtn];
    r9 = [(id)r8 setAlpha:8];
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
    r1 = [self interactionVC];
    if (!r1) goto label_0x3c1430;
    r2 = [self interactionVC];
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x3c1430;
    r4 = [self interactionVC];
    r5 = [(id)r4 view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6);
    if (d0 <= 200) goto label_0x3c142c;
    r8 = [(id)r5 bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8);
    if (d0 > 400) goto label_0x3c14c4;

label_0x3c1430: ;
    r10 = [self superview];
    if (!r10) goto label_0x3c14bc;

label_0x3c1454: ;
    r11 = [UITableViewCell class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x3c14a0;
    r13 = [(id)r10 contentView];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, r11);
    if (d0 <= 200) goto label_0x3c149c;
    r16 = [(id)r13 bounds];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, r11);
    if (d0 > 400) goto label_0x3c14c0;

label_0x3c14a0: ;
    r18 = [(id)r10 superview];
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
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30);
    r5 = hook_or_fn_0x4509b4(r4, v30);
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 objectForKey:@"DYInsEnhancedMore_FloatPosX"];
    r8 = [(id)r6 objectForKey:@"DYInsEnhancedMore_FloatPosY"];
    r9 = [self di_screenCoordHost];
    r10 = [self dotBtn];
    r11 = [(id)r10 setTransform:&local_0x0];
    if (!r7) goto label_0x3c15e0;
    if (!r8) goto label_0x3c15e0;
    if (!r9) goto label_0x3c15e0;
    if (d8 <= 1) goto label_0x3c15e0;
    r12 = hook_or_fn_0x3bc6bc(r10, v30, &local_0x0);
    r13 = [(id)r9 window];
    if (!r13) goto label_0x3c16e8;
    r14 = [(id)r9 window];
    r15 = [(id)r14 safeAreaInsets];
    goto label_0x3c16f8;

label_0x3c15e0: ;
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [(id)r16 doubleForKey:@"DYInsEnhancedMore_OffsetX"];
    r18 = [(id)r16 doubleForKey:@"DYInsEnhancedMore_OffsetY"];
    r19 = [self dotBtn];
    r20 = [(id)r19 setFrame:CGRectMake((d9 + -44), 29, 44, d3)];
    if (r7) goto label_0x3c1770;
    if (r8) goto label_0x3c1770;
    if (!r9) goto label_0x3c1770;
    if (d8 <= 1) goto label_0x3c1770;
    if (29 <= 1) goto label_0x3c1770;
    r21 = [self dotBtn];
    r22 = [(id)r21 center];
    r23 = [self convertPoint:r9 toView:v3];
    r24 = [(id)r6 setDouble:@"DYInsEnhancedMore_FloatPosX" forKey:v3];
    r25 = [(id)r6 setDouble:@"DYInsEnhancedMore_FloatPosY" forKey:v3];
    goto label_0x3c1770;

label_0x3c16e8: ;
    r26 = [(id)r9 safeAreaInsets];
    r27 = [(id)r9 bounds];
    r28 = DY_SDK_CALL(CGRectGetHeight, r27);
    r29 = [(id)r9 bounds];
    r30 = DY_SDK_CALL(CGRectGetWidth, r29);
    r31 = [(id)r7 doubleValue];
    r32 = [(id)r8 doubleValue];
    r33 = [self convertPoint:r9 fromView:v3];
    r34 = [self dotBtn];
    r35 = [(id)r34 setFrame:CGRectMake((d0 - d8), d1, 44, d3)];
    r36 = [self refreshIcon];
    return;

label_0x3c16f8: ;
label_0x3c1770: ;
    return;
}

// [0x3c178c..0x3c17c0]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self refreshOffsetLayout];
    return;
}

// [0x3c17c0..0x3c1828]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super pointInside:pointInside withEvent:withEvent];
    if (!(r1 & 1)) goto label_0x3c17f4;
    goto label_0x3c181c;

label_0x3c17f4: ;
    r2 = [1 dotBtn];
    r3 = [(id)r2 frame];
    r4 = DY_SDK_CALL(CGRectInset, r3);
    r5 = DY_SDK_CALL(CGRectContainsPoint, r4);

label_0x3c181c: ;
    return r5;
}

// [0x3c1828..0x3c19bc]
- (BOOL)isVisiblyActiveInWindow:(id)isVisiblyActiveInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self window];
    if (!r1) goto label_0x3c18c0;
    if (!isVisiblyActiveInWindow) goto label_0x3c1880;
    r2 = [self window];
    if (r2 == isVisiblyActiveInWindow) goto label_0x3c1884;
    goto label_0x3c18c0;
    r3 = [self isHidden];
    if ((r3 & 1)) goto label_0x3c18c0;
    r4 = [self alpha];
    if (isVisiblyActiveInWindow > 0.05) goto label_0x3c18c0;
    r5 = [self dotBtn];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6, v30, isVisiblyActiveInWindow);
    if (!(r7 & 1)) goto label_0x3c18d4;

label_0x3c18c0: ;
    return 0;

label_0x3c18d4: ;
    r8 = [0 superview];
    if (!r8) goto label_0x3c1938;

label_0x3c18ec: ;
    r9 = [0 window];
    if (r8 == r9) goto label_0x3c1938;
    r10 = [(id)r8 isHidden];
    if ((r10 & 1)) goto label_0x3c19b0;
    r11 = [(id)r8 alpha];
    if (d0 > d8) goto label_0x3c19b0;
    r12 = [(id)r8 superview];
    if (r12) goto label_0x3c18ec;
    r13 = [0 dotBtn];
    r14 = [0 dotBtn];
    r15 = [(id)r14 bounds];
    r16 = [0 window];
    r17 = [(id)r13 convertRect:r16 toView:v3];
    r18 = [0 window];
    r19 = [(id)r18 bounds];
    r20 = DY_SDK_CALL(CGRectIntersectsRect, r19, r16);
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
    r1 = [self window];
    r2 = [self isVisiblyActiveInWindow:r1];
    if (!r2) goto label_0x3c1a4c;
    r3 = [self dotBtn];
    r4 = [self window];
    r5 = [(id)r3 convertPoint:r4 fromView:v3];
    r6 = [self dotBtn];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectInset, r7, r4);
    r9 = DY_SDK_CALL(CGRectContainsPoint, r8, r4);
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
    r1 = DY_SDK_CALL(CACurrentMediaTime, self);
    if ((d0 - 0) <= 0.25) goto label_0x3c1a84;
    return;

label_0x3c1a84: ;
    *(v8 + 0xc58) = d0;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self dotBtn];
    r5 = [self interactionVC];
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
    r1 = [self window];
    if (!r1) goto label_0x3c1de4;
    r2 = [handleDragMove locationInView:r1];
    r3 = hook_or_fn_0x3bc6bc(r2, v30, r1);
    r4 = [handleDragMove state];
    if (r4 != 1) goto label_0x3c1be4;
    r5 = [self setDragStartWinPt:r1];
    r6 = [self bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, v30, r1);
    r8 = [self bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, v30, r1);
    r10 = hook_or_fn_0x4509b4(r9, v30, r1);
    r11 = [self dotBtn];
    r12 = [(id)r11 center];
    r13 = [self dotBtn];
    r14 = [(id)r13 center];
    r15 = [self setDragOrigOffset:r1];
    r16 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r17 = [(id)r16 impactOccurred];
    r18 = [UIView animateWithDuration:&local_0x30 animations:v3];
    goto label_0x3c1de4;
    r19 = [handleDragMove state];
    if (r19 != 2) goto label_0x3c1cf4;
    r20 = [self dragOrigOffset];
    r21 = [self dragStartWinPt];
    r22 = [self dragOrigOffset];
    r23 = [self dragStartWinPt];
    r24 = [self bounds];
    r25 = DY_SDK_CALL(CGRectGetWidth, r24, v30, &local_0x30);
    r26 = [self bounds];
    r27 = DY_SDK_CALL(CGRectGetHeight, r26, v30, &local_0x30);
    r28 = hook_or_fn_0x4509b4(r27, v30, &local_0x30);
    r29 = [self convertPoint:r1 toView:v3];
    r30 = [(id)r1 safeAreaInsets];
    r31 = [(id)r1 bounds];
    r32 = [(id)r1 safeAreaInsets];
    r33 = [(id)r1 bounds];
    r34 = [self convertPoint:r1 fromView:v3];
    r35 = [self dotBtn];
    r36 = [(id)r35 setCenter:r1];
    goto label_0x3c1de4;
    r37 = [(id)r35 bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, v30, r1);
    r39 = [(id)r35 bounds];
    r40 = DY_SDK_CALL(CGRectGetHeight, r39, v30, r1);
    r41 = hook_or_fn_0x4509b4(r40, v30, r1);
    r42 = [(id)r35 dotBtn];
    r43 = [(id)r42 center];
    r44 = [(id)r35 dotBtn];
    r45 = [(id)r44 center];
    r46 = [(id)r35 di_screenCoordHost];
    r47 = [(id)r35 dotBtn];
    r48 = [(id)r47 center];
    r49 = [(id)r35 convertPoint:((r46 == 0) ? r1 : r46) toView:v3];
    r50 = [UIView animateWithDuration:&local_0x0 animations:v3];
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

// [0x3c1ec0..0x3c1ef0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
