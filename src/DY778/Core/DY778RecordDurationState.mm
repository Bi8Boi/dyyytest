// ============================================================================
//  DY778RecordDurationState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778RecordDurationState : NSObject
//  Layout    : Binary Class @ 0x886678 | Instance Size: 56 bytes
//  Members   : 10 ivars, 10 properties, 21 methods, 20 helper/hook funcs
//  Class Refs: ACCRecordConfigServiceImpl, ACCRecordFlowComponent, ACCRecordFlowServiceImpl, ACCRecordSwitchModeServiceImpl, DAITheme, NSMethodSignature, NSNull, NSNumber (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x316ab8..0x316cd0] // Refs: DAITheme, UIFont, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x316ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    double d2 = 0.0;
    r1 = hook_or_fn_0x316648(arg0, 0, arg2, 0);
    r2 = [UIView new];
    r3 = [(id)arg1 length];
    if (!r3) goto label_0x316cc4;
    r4 = [UILabel new];
    r5 = [(id)r4 setText:arg1];
    r6 = [UIFont systemFontOfSize:arg1 weight:0];
    r7 = [(id)r4 setFont:r6];
    r8 = [DAITheme secondaryText];
    r9 = [(id)r4 setTextColor:r8];
    r10 = [DAITheme monoSoftBg];
    r11 = [(id)r4 setBackgroundColor:r10];
    r12 = [(id)r4 setTextAlignment:1];
    r13 = [(id)r4 layer];
    r14 = [(id)r13 setCornerRadius:10.5];
    r15 = [(id)r4 layer];
    r16 = [(id)r15 setCornerCurve:(*kCACornerCurveContinuous)];
    r17 = [(id)r4 setClipsToBounds:1];
    r18 = [(id)r4 sizeThatFits:1];
    r19 = [(id)r4 setFrame:CGRectMake(0.0, 2.5, d2, 21)];
    r20 = [(id)r2 addSubview:r4];
    if (!arg3) goto label_0x316c9c;
    r21 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r22 = [UIImage systemImageNamed:@"chevron.right" withConfiguration:r21];
    r23 = [(id)r22 imageWithRenderingMode:2];
    r24 = [[UIImageView alloc] initWithImage:r23];
    r25 = [DAITheme secondaryText];
    r26 = [(id)r24 setTintColor:r25];
    r27 = [(id)r24 setFrame:CGRectMake(11.5, 6.5, 9, 13)];
    r28 = [(id)r24 setContentMode:1];
    r29 = [(id)r2 addSubview:r24];
    r30 = [(id)r2 setFrame:CGRectMake(0.0, 0.0, 9, 26)];
    r31 = [(id)r1 setAccessoryView:r2];
    return r1;

label_0x316cc4: ;
    if (r21) goto label_0x316c08;
    goto label_0x316c9c;

label_0x316c08: ;
label_0x316c9c: ;
    return (DYVal)DYVal();
}

// [0x316cd0..0x316f00] // Refs: DAITheme, UIAction, UIButton, UIImage
DYVal hook_or_fn_0x316cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x38;
    DYVal v0;
    double d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg3 length];
    if (!arg0) goto label_0x316eb4;
    if (!r1) goto label_0x316eb4;
    r2 = [(id)arg0 bounds];
    r3 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, (d8 + 34), d3)];
    r4 = [UIButton buttonWithType:1];
    r5 = [(id)r3 bounds];
    r6 = [(id)r4 setFrame:CGRectMake(0.0, ((d3 + -28) * 0.5), 28, 28)];
    r7 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:arg3];
    r8 = [UIImage systemImageNamed:@"exclamationmark.circle" withConfiguration:r7];
    r9 = [(id)r4 setImage:r8 forState:0];
    r10 = [DAITheme secondaryText];
    r11 = [(id)r4 setTintColor:r10];
    *&local_0x38 = /* weak */ arg1;
    r12 = [(id)arg2 copy];
    r13 = [(id)arg3 copy];
    r14 = [UIAction actionWithHandler:&local_0x0];
    r15 = [(id)r4 addAction:r14 forControlEvents:64];
    r16 = [(id)r3 addSubview:r4];
    r17 = [(id)r3 bounds];
    r18 = [(id)arg0 setFrame:CGRectMake(34, ((28 - d9) * 0.5), 28, 28)];
    r19 = [(id)r3 addSubview:arg0];
    goto label_0x316ebc;
    return arg0;
    goto label_0x316edc;

label_0x316edc: ;
    goto label_0x316ef8;
    goto label_0x316eec;
    goto label_0x316eec;

label_0x316eec: ;
    r20 = __Unwind_Resume(v0);

label_0x316eb4: ;
label_0x316ebc: ;
label_0x316ef8: ;
    return (DYVal)DYVal();
}

// [0x316f00..0x316f44]
DYVal hook_or_fn_0x316f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (*(arg0 + 0x30)) goto label_0x316f24;
    r1 = hook_or_fn_0x19161c(*(arg0 + 0x30), arg1, arg2, arg3);
    if (!r1) goto label_0x316f3c;

label_0x316f24: ;
    r2 = hook_or_fn_0x192f04();
    return v0;

label_0x316f3c: ;
    return v0;
}

// [0x316fe8..0x317060] // Refs: NSNull, NSString
DYVal hook_or_fn_0x316fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x190d78(arg0, arg1, arg2, arg3);
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x317024;
    r4 = [(id)r1 length];
    goto label_0x317050;

label_0x317024: ;
    if (!r1) goto label_0x31704c;
    r5 = [NSNull null];
    goto label_0x317050;

label_0x31704c: ;
    return 0;

label_0x317050: ;
    return (DYVal)DYVal();
}

// [0x317060..0x3170a8] // Refs: NSNumber
DYVal hook_or_fn_0x317060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x190d78(arg0, arg1, arg2, arg3);
    r2 = [NSNumber class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x317094;
    r4 = [(id)r1 boolValue];
    goto label_0x317098;

label_0x317094: ;
    return 0;

label_0x317098: ;
    return (DYVal)DYVal();
}

// [0x3170a8..0x317838] // Refs: ACCRecordConfigServiceImpl, ACCRecordFlowComponent, ACCRecordFlowServiceImpl, ACCRecordSwitchModeServiceImpl
DYVal hook_or_fn_0x3170a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x100, local_0x138, local_0x170, local_0x1b8, local_0x1e8, local_0x40, local_0x70, local_0x8, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x3171e4;
    r2 = hook_or_fn_0x190cc4(@"record.extendedDuration", arg1, arg2, arg3);
    if (!r2) goto label_0x3177d8;
    if (g_data_0x88eb98 != -1) goto label_0x3177ec;
    r3 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), @"startFixedMaxDurationMode:", @"v", @[@"d"]);
    if (!r3) goto label_0x3177d8;
    r4 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), @"endFixedMaxDurationMode", @"v", NSArray0__struct);
    if (!r4) goto label_0x3177d8;
    r5 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), @"videoMaxDuration", @"d", NSArray0__struct);
    if (!r5) goto label_0x3177d8;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:", @"videoMaxDuration", @"d", NSArray0__struct);
    r7 = [(id)g_data_0x88eba0 containsObject:@"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:"];
    if ((r7 & 1)) goto label_0x31720c;
    r8 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), @"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:", @"v", @[@"@", @"B", @"B"]);
    if (!r8) goto label_0x31720c;
    r9 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x1b8, @"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:", @"v", @[@"@", @"B", @"B"]);
    r10 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), r6, r9, (&local_0x1e8 + 0x18));
    if (!r10) goto label_0x317204;
    r11 = [(id)g_data_0x88eba0 addObject:@"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:"];
    goto label_0x317208;
    if ((*stack_chk_guard) != 0x88e000) goto label_0x317804;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x3194a0, @"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:", (&local_0x1e8 + 0x18));
    r12 = DY_SDK_CALL(imp_removeBlock, r9, __global_block_0x3194a0, @"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:", (&local_0x1e8 + 0x18));
    r13 = __Block_object_dispose(&local_0x1e8, 8, @"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:", (&local_0x1e8 + 0x18));

label_0x31720c: ;
    r14 = [@[@"setupInitialConfig", @"configPublishModelMaxDurationAfterCameraSetMusic"] countByEnumeratingWithState:&local_0x170 objects:(v29 - 0xf8) count:16];
    if (!r14) goto label_0x317320;

label_0x317258: ;

label_0x31725c: ;
    if ((*v8) == (*&local_0x170)) goto label_0x31726c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@"setupInitialConfig", @"configPublishModelMaxDurationAfterCameraSetMusic"]);

label_0x31726c: ;
    r16 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r17 = [(id)g_data_0x88eba0 containsObject:v8[0]];
    if ((r17 & 1)) goto label_0x317304;
    r18 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), v8[0], @"v", NSArray0__struct);
    if (!r18) goto label_0x317304;
    r19 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x138, v8[0], @"v", NSArray0__struct);
    r20 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), r16, r19, 0x747550);
    if (!r20) goto label_0x3172fc;
    r21 = [(id)g_data_0x88eba0 addObject:v8[0]];
    goto label_0x317300;
    r22 = DY_SDK_CALL(imp_removeBlock, r19, r16, v8[0], 0x747550);
    r23 = __Block_object_dispose(&local_0x1e8, 8, v8[0], 0x747550);
    if ((0 + 1) < r14) goto label_0x31725c;
    r24 = [@[@"setupInitialConfig", @"configPublishModelMaxDurationAfterCameraSetMusic"] countByEnumeratingWithState:&local_0x170 objects:(v29 - 0xf8) count:16];
    if (r24) goto label_0x317258;

label_0x317320: ;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"p_switchMode:oldMode:");
    r26 = [(id)g_data_0x88eba0 containsObject:@"p_switchMode:oldMode:"];
    if ((r26 & 1)) goto label_0x3173f0;
    r27 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordSwitchModeServiceImpl"), @"p_switchMode:oldMode:", @"v", @[@"@", @"@"]);
    if (!r27) goto label_0x3173f0;
    r28 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x100, @"p_switchMode:oldMode:", @"v", @[@"@", @"@"]);
    r29 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordSwitchModeServiceImpl"), r25, r28, (&local_0x1e8 + 0x18));
    if (!r29) goto label_0x3173e8;
    r30 = [(id)g_data_0x88eba0 addObject:@"p_switchMode:oldMode:"];
    goto label_0x3173ec;
    r31 = DY_SDK_CALL(imp_removeBlock, r28, r25, @"p_switchMode:oldMode:", (&local_0x1e8 + 0x18));
    r32 = __Block_object_dispose(&local_0x1e8, 8, @"p_switchMode:oldMode:", (&local_0x1e8 + 0x18));
    r33 = DY_SDK_CALL(NSSelectorFromString, @"startFixedMaxDurationMode:", 8, @"p_switchMode:oldMode:", (&local_0x1e8 + 0x18));
    r34 = [(id)g_data_0x88eba0 containsObject:@"fixed"];
    if ((r34 & 1)) goto label_0x31747c;
    r35 = DY_SDK_CALL(imp_implementationWithBlock, &local_0xd0, 8, @"fixed", (&local_0x1e8 + 0x18));
    r36 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), r33, r35, (&local_0x1e8 + 0x18));
    if (!r36) goto label_0x317474;
    r37 = [(id)g_data_0x88eba0 addObject:@"fixed"];
    goto label_0x317478;
    r38 = DY_SDK_CALL(imp_removeBlock, r35, r33, @"fixed", (&local_0x1e8 + 0x18));
    r39 = __Block_object_dispose(&local_0x1e8, 8, @"fixed", (&local_0x1e8 + 0x18));

label_0x31747c: ;
    r40 = hook_or_fn_0x317cc8(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), @"endFixedMaxDurationMode", __global_block_0x3191c8, 0);
    r41 = DY_SDK_CALL(NSSelectorFromString, @"videoMaxDuration", @"endFixedMaxDurationMode", __global_block_0x3191c8, 0);
    r42 = [(id)g_data_0x88eba0 containsObject:@"maximum"];
    if ((r42 & 1)) goto label_0x31752c;
    r43 = DY_SDK_CALL(imp_implementationWithBlock, &local_0xa0, @"endFixedMaxDurationMode", @"maximum", 0);
    r44 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), r41, r43, (&local_0x1e8 + 0x18));
    if (!r44) goto label_0x317524;
    r45 = [(id)g_data_0x88eba0 addObject:@"maximum"];
    goto label_0x317528;
    r46 = DY_SDK_CALL(imp_removeBlock, r43, r41, @"maximum", (&local_0x1e8 + 0x18));
    r47 = __Block_object_dispose(&local_0x1e8, 8, @"maximum", (&local_0x1e8 + 0x18));

label_0x31752c: ;
    r48 = hook_or_fn_0x317cc8(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowServiceImpl"), @"setupMaxLimitTime", __global_block_0x319160, 0);
    r49 = [(id)g_data_0x88eba0 containsObject:@"startRecordWithDelayRecord:"];
    if ((r49 & 1)) goto label_0x317600;
    r50 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowServiceImpl"), @"startRecordWithDelayRecord:", @"v", @[@"B"]);
    if (!r50) goto label_0x317600;
    r51 = DY_SDK_CALL(NSSelectorFromString, @"startRecordWithDelayRecord:", @"startRecordWithDelayRecord:", @"v", @[@"B"]);
    r52 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x70, @"startRecordWithDelayRecord:", @"v", @[@"B"]);
    r53 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowServiceImpl"), r51, r52, (&local_0x1e8 + 0x18));
    if (!r53) goto label_0x3175f8;
    r54 = [(id)g_data_0x88eba0 addObject:@"startRecordWithDelayRecord:"];
    goto label_0x3175fc;
    r55 = DY_SDK_CALL(imp_removeBlock, r52, r51, @"startRecordWithDelayRecord:", (&local_0x1e8 + 0x18));
    r56 = __Block_object_dispose(&local_0x1e8, 8, @"startRecordWithDelayRecord:", (&local_0x1e8 + 0x18));

label_0x317600: ;
    r57 = DY_SDK_CALL(NSSelectorFromString, @"didSetMaxDuration:");
    r58 = [(id)g_data_0x88eba0 containsObject:@"didSet"];
    if ((r58 & 1)) goto label_0x3176b0;
    r59 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowComponent"), @"didSetMaxDuration:", @"v", @[@"d"]);
    if (!r59) goto label_0x3176b0;
    r60 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x40, @"didSetMaxDuration:", @"v", @[@"d"]);
    r61 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowComponent"), r57, r60, (&local_0x1e8 + 0x18));
    if (!r61) goto label_0x3176a8;
    r62 = [(id)g_data_0x88eba0 addObject:@"didSet"];
    goto label_0x3176ac;
    r63 = DY_SDK_CALL(imp_removeBlock, r60, r57, @"didSet", (&local_0x1e8 + 0x18));
    r64 = __Block_object_dispose(&local_0x1e8, 8, @"didSet", (&local_0x1e8 + 0x18));

label_0x3176b0: ;
    r65 = hook_or_fn_0x317cc8(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowComponent"), @"componentWillUnmount", __global_block_0x31903c, 0);
    r66 = hook_or_fn_0x317cc8(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowComponent"), @"componentDidAppear", 0, __global_block_0x31805c);
    r67 = DY_SDK_CALL(NSSelectorFromString, @"flowServiceWillEnterNextPageWithMode:", @"componentDidAppear", 0, __global_block_0x31805c);
    r68 = [(id)g_data_0x88eba0 containsObject:@"nextPage"];
    if ((r68 & 1)) goto label_0x31779c;
    r69 = hook_or_fn_0x317838(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowComponent"), @"flowServiceWillEnterNextPageWithMode:", @"v", @[@"@"]);
    if (!r69) goto label_0x31779c;
    r70 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8, @"flowServiceWillEnterNextPageWithMode:", @"v", @[@"@"]);
    r71 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"ACCRecordFlowComponent"), r67, r70, (&local_0x1e8 + 0x18));
    if (!r71) goto label_0x31778c;
    r72 = [(id)g_data_0x88eba0 addObject:@"nextPage"];
    goto label_0x317790;
    r73 = DY_SDK_CALL(imp_removeBlock, r70, r67, @"nextPage", (&local_0x1e8 + 0x18));

label_0x317790: ;
    r74 = __Block_object_dispose(&local_0x1e8, 8);
    r75 = [(id)g_data_0x88eba0 containsObject:@"configPublishModelMaxDurationWithAsset:showRecordLengthTipBlock:isFirstEmbed:"];
    if (!r75) goto label_0x3177c8;
    r76 = [(id)g_data_0x88eba0 containsObject:@"ACCRecordFlowServiceImpl/setupMaxLimitTime"];
    goto label_0x3177cc;

label_0x3177c8: ;

label_0x3177cc: ;
    r77 = hook_or_fn_0x19213c(@"拍摄时长 / 99999 秒");
    if ((*stack_chk_guard) != v8) goto label_0x317804;
    return r77;

label_0x3177ec: ;
    r78 = DY_SDK_CALL(dispatch_once, 0x88eb98, __global_block_0x319200);
    goto label_0x3170e4;

label_0x317804: ;
    goto label_0x317824;
    goto label_0x317824;
    goto label_0x317824;
    goto label_0x317824;
    goto label_0x317824;
    goto label_0x317824;
    goto label_0x317824;

label_0x317824: ;
    r79 = __Block_object_dispose(&local_0x1e8, 8);
    goto label_0x317834;
    r80 = __Unwind_Resume(r79, 8);

label_0x3170e4: ;
label_0x3171e4: ;
label_0x317204: ;
label_0x317208: ;
label_0x3172fc: ;
label_0x317300: ;
label_0x317304: ;
label_0x3173e8: ;
label_0x3173ec: ;
label_0x3173f0: ;
label_0x317474: ;
label_0x317478: ;
label_0x317524: ;
label_0x317528: ;
label_0x3175f8: ;
label_0x3175fc: ;
label_0x3176a8: ;
label_0x3176ac: ;
label_0x31778c: ;
label_0x31779c: ;
label_0x3177d8: ;
label_0x317834: ;
    return (DYVal)DYVal();
}

// [0x317838..0x317964] // Refs: NSMethodSignature
DYVal hook_or_fn_0x317838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceMethod, arg0, r1, arg2, arg3);
    if (!r2) goto label_0x317940;
    r3 = DY_SDK_CALL(method_getTypeEncoding, r2, r1, arg2, arg3);
    r4 = [NSMethodSignature signatureWithObjCTypes:r3];
    r5 = [(id)r4 methodReturnType];
    r6 = [(id)arg2 UTF8String];
    if ((*r5) != (*r6)) goto label_0x317934;
    r7 = [(id)r4 numberOfArguments];
    r8 = [(id)arg3 count];
    if (r7 != (r8 + 2)) goto label_0x317934;
    r9 = [(id)arg3 count];
    if (0 >= r9) goto label_0x31795c;
    r10 = [(id)r4 getArgumentTypeAtIndex:(0 + 2)];
    r11 = [(id)arg3 objectAtIndexedSubscript:0];
    r12 = [(id)r11 UTF8String];
    if ((*r12) != 0x42) goto label_0x317924;
    if (((*r10) - 0x42) == 33) goto label_0x317934;
    goto label_0x31792c;

label_0x317924: ;
    if ((*r10) != (*r12)) goto label_0x317934;

label_0x31792c: ;
    goto label_0x3178c4;

label_0x317934: ;
    goto label_0x317944;

label_0x317940: ;
    return 0;

label_0x31795c: ;
    goto label_0x317938;

label_0x3178c4: ;
label_0x317938: ;
label_0x317944: ;
    return (DYVal)DYVal();
}

// [0x317964..0x317a6c] // Refs: NSThread
DYVal hook_or_fn_0x317964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x3179a8;
    r2 = hook_or_fn_0x318194(arg1, arg1, arg2, arg3);
    goto label_0x3179ac;

label_0x3179a8: ;
    r3 = [0 busy];
    if ((r3 & 1)) goto label_0x3179bc;
    r4 = hook_or_fn_0x318494(0);
    r5 = [0 busy];
    if (!0) goto label_0x3179e4;
    r6 = [0 restoring];
    if ((r6 & 1)) goto label_0x3179e4;
    r7 = [0 setAssetLimited:(arg2 != 0)];
    r8 = [0 setBusy:1];
    r9 = (v8[0x8][0x18])(arg1, arg2, arg3);

label_0x317a08: ;
    r10 = [0 setBusy:r5];
    if (0) goto label_0x317a3c;
    if (!0) goto label_0x317a28;
    r11 = [0 busy];
    if ((r11 & 1)) goto label_0x317a28;
    r12 = hook_or_fn_0x318204(arg1, r5);
    return arg1;

label_0x317a3c: ;
    r13 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x317a54;
    if (!0) goto label_0x317a58;

label_0x317a54: ;
    r14 = DY_SDK_CALL(objc_end_catch);
    r15 = __Unwind_Resume(r13);
    r16 = DY_SDK_CALL(objc_terminate, r15);
    r17 = DY_SDK_CALL(objc_begin_catch, r16);
    goto label_0x317a08;

label_0x3179ac: ;
label_0x3179bc: ;
label_0x3179e4: ;
label_0x317a28: ;
label_0x317a58: ;
    return (DYVal)DYVal();
}

// [0x317a6c..0x317b48] // Refs: NSThread
DYVal hook_or_fn_0x317a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x317aa4;
    r2 = hook_or_fn_0x318194(arg1, arg1, arg2, arg3);
    goto label_0x317aa8;

label_0x317aa4: ;
    r3 = [0 busy];
    if ((r3 & 1)) goto label_0x317ab8;
    r4 = hook_or_fn_0x318494(0);
    r5 = [0 busy];
    r6 = [0 setBusy:1];
    return (v8[0x8][0x18])(arg1, 1);
    r7 = [0 setBusy:r5];
    if (0) goto label_0x317b18;
    if (!0) goto label_0x317b08;
    r8 = [0 busy];
    if ((r8 & 1)) goto label_0x317b08;
    r9 = [arg0[0x20] isEqual:@"configPublishModelMaxDurationAfterCameraSetMusic"];
    if ((r9 & 1)) goto label_0x317b08;
    r10 = hook_or_fn_0x318204(arg1, @"configPublishModelMaxDurationAfterCameraSetMusic");
    return arg1;

label_0x317b18: ;
    r11 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x317b30;
    if (!0) goto label_0x317b34;

label_0x317b30: ;
    r12 = DY_SDK_CALL(objc_end_catch);
    r13 = __Unwind_Resume(r11);
    r14 = DY_SDK_CALL(objc_terminate, r13);
    r15 = DY_SDK_CALL(objc_begin_catch, r14);
    goto label_0x317ad8;

label_0x317aa8: ;
label_0x317ab8: ;
label_0x317ad8: ;
label_0x317b08: ;
label_0x317b34: ;
    return (DYVal)DYVal();
}

// [0x317b48..0x317c60] // Refs: NSThread
DYVal hook_or_fn_0x317b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = hook_or_fn_0x190d78(arg1, @"configService", arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x317bb8;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, arg0[0x28], arg2, arg3);
    if (!(r3 & 1)) goto label_0x317bb8;
    r4 = hook_or_fn_0x318194(r1, arg0[0x28], arg2, arg3);
    goto label_0x317bc0;

label_0x317bb8: ;

label_0x317bc0: ;
    r5 = hook_or_fn_0x318494(0);
    r6 = [0 busy];
    r7 = [0 setBusy:1];
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x317bec: ;
    r8 = [0 setBusy:r6];
    if (0) goto label_0x317c30;
    if (!0) goto label_0x317c14;
    r9 = [0 busy];
    if ((r9 & 1)) goto label_0x317c14;
    r10 = hook_or_fn_0x318204(r1, r6);
    return arg1;

label_0x317c30: ;
    r11 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x317c48;
    if (!0) goto label_0x317c4c;

label_0x317c48: ;
    r12 = DY_SDK_CALL(objc_end_catch);
    r13 = __Unwind_Resume(r11);
    r14 = DY_SDK_CALL(objc_terminate, r13);
    r15 = DY_SDK_CALL(objc_begin_catch, r14);
    goto label_0x317bec;

label_0x317c14: ;
label_0x317c4c: ;
    return (DYVal)DYVal();
}

// [0x317c60..0x317cc8] // Refs: NSThread
DYVal hook_or_fn_0x317c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x317c9c;
    r2 = hook_or_fn_0x318194(arg1, arg1, arg2, arg3);
    goto label_0x317ca0;

label_0x317c9c: ;
    r3 = [0 busy];
    if ((r3 & 1)) goto label_0x317cb0;
    r4 = [0 setOwned:0];
    return (v8[0x8][0x18])(arg1, 0);
    return arg1;

label_0x317ca0: ;
label_0x317cb0: ;
    return (DYVal)DYVal();
}

// [0x317cc8..0x317e00] // Refs: NSString
DYVal hook_or_fn_0x317cc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50;
    r1 = DY_SDK_CALL(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = [NSString stringWithFormat:@"%@/%@"];
    if (!arg0) goto label_0x317de0;
    r3 = [(id)g_data_0x88eba0 containsObject:r2];
    if ((r3 & 1)) goto label_0x317de0;
    r4 = hook_or_fn_0x317838(arg0, arg1, @"v", NSArray0__struct);
    if (!r4) goto label_0x317de0;
    r5 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, @"v", NSArray0__struct);
    r6 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x10, arg1, @"v", NSArray0__struct);
    r7 = hook_or_fn_0x190c48(arg0, r5, r6, 0x319180);
    if (!r7) goto label_0x317dd0;
    r8 = [(id)g_data_0x88eba0 addObject:r2];
    goto label_0x317dd4;
    r9 = DY_SDK_CALL(imp_removeBlock, r6, r5, r2, 0x319180);
    r10 = __Block_object_dispose(&local_0x50, 8, r2, 0x319180);
    return arg1;
    r11 = __Block_object_dispose(&local_0x50, 8, r2, 0x319180);
    r12 = __Unwind_Resume(arg1, 8, r2, 0x319180);

label_0x317dd0: ;
label_0x317dd4: ;
label_0x317de0: ;
    return (DYVal)DYVal();
}

// [0x317e00..0x317eac] // Refs: NSThread
DYVal hook_or_fn_0x317e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88be8d, arg2, arg3);
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x317e98;
    r4 = [(id)r2 owned];
    if (!r4) goto label_0x317e98;
    r5 = [(id)r2 restoring];
    if ((r5 & 1)) goto label_0x317e98;
    r6 = hook_or_fn_0x318604(r2, 0x88be8d, arg2, arg3);
    if (!r6) goto label_0x317e98;
    r7 = [(id)r2 context];
    r8 = hook_or_fn_0x318dcc(r7, 0x88be8d, arg2, arg3);
    if (!r8) goto label_0x317e94;
    r9 = [(id)r2 original];
    r10 = hook_or_fn_0x31870c(arg1, r2, arg2, arg3);
    return arg1;

label_0x317e94: ;
label_0x317e98: ;
    return (DYVal)DYVal();
}

// [0x317eac..0x317ee4]
DYVal hook_or_fn_0x317eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x3190b4(arg1, arg1, arg2, arg3);
    r2 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);
    return arg1;
}

// [0x317ee4..0x31801c] // Refs: NSThread
DYVal hook_or_fn_0x317ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = hook_or_fn_0x190d78(arg1, @"flowService", v30, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x318004;
    r3 = hook_or_fn_0x190d78(arg1, @"repository", v30, arg3);
    r4 = hook_or_fn_0x190d78(r1, @"repository", v30, arg3);
    if (r3 != r4) goto label_0x318004;
    r5 = hook_or_fn_0x3190b4(r1, @"repository", v30, arg3);
    r6 = hook_or_fn_0x3180c4(r1, @"repository", v30, arg3);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88be8d, v30, arg3);
    r8 = [(id)r7 owned];
    if (!r8) goto label_0x317ffc;
    r9 = [(id)r7 restoring];
    if ((r9 & 1)) goto label_0x317ffc;
    r10 = hook_or_fn_0x318604(r7, 0x88be8d, v30, arg3);
    if (!r10) goto label_0x317ffc;
    r11 = [(id)r7 context];
    r12 = hook_or_fn_0x318dcc(r11, 0x88be8d, v30, arg3);
    if (!(r12 & 1)) goto label_0x317ff8;
    r13 = [(id)r7 original];
    r14 = hook_or_fn_0x31870c(r6, r7, v30, arg3);
    goto label_0x317ffc;
    return (g_data_0x5c1008[0x18])(arg1, r7, v30, arg3);
    return arg1;

label_0x317ff8: ;
label_0x317ffc: ;
label_0x318004: ;
    return (DYVal)DYVal();
}

// [0x31801c..0x31805c] // Refs: NSThread
DYVal hook_or_fn_0x31801c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x318044;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x318044: ;
    return (v8[0x8][0x18])(arg1, arg2);
    return arg1;
}

// [0x31805c..0x3180c4] // GlobalBlock struct @ 0x7476a8
DYVal __global_block_invoke_0x31805c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x190d78(arg1, @"flowService", arg2, arg3);
    r2 = hook_or_fn_0x3180c4(r1, @"flowService", arg2, arg3);
    if (!r2) goto label_0x3180b8;
    r3 = hook_or_fn_0x318194(r2, @"flowService", arg2, arg3);
    r4 = [(id)r3 setSuspended:0];
    r5 = hook_or_fn_0x318204(r2, @"flowService", 0, arg3);

label_0x3180b8: ;
    return r2;
}

// [0x3180c4..0x318194] // Refs: ACCRecordConfigServiceImpl
DYVal hook_or_fn_0x3180c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x190d78(arg0, @"recordConfigService", arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl")) goto label_0x318170;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"ACCRecordConfigServiceImpl"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x318170;
    r3 = hook_or_fn_0x190d78(arg0, @"repository", arg2, arg3);
    if (!r3) goto label_0x318178;
    r4 = hook_or_fn_0x190d78(arg0, @"repository", arg2, arg3);
    r5 = hook_or_fn_0x190d78(r1, @"publishModel", arg2, arg3);
    goto label_0x31817c;

label_0x318170: ;
    goto label_0x318180;

label_0x318178: ;
    return 0;

label_0x31817c: ;
label_0x318180: ;
    return (DYVal)DYVal();
}

// [0x318194..0x318204] // Refs: DY778RecordDurationState
DYVal hook_or_fn_0x318194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x3181f0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be8d, arg2, arg3);
    if (r1) goto label_0x3181f4;
    r2 = [DY778RecordDurationState new];
    r3 = [(id)r2 setService:arg0];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be8d, r2, 1);
    r5 = [(id)g_data_0x88eba8 addObject:r2];
    goto label_0x3181f4;

label_0x3181f0: ;
    return 0;

label_0x3181f4: ;
    return (DYVal)DYVal();
}

// [0x318204..0x318494] // Refs: NSNumber, NSThread
DYVal hook_or_fn_0x318204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    r1 = [NSThread isMainThread];
    if (!arg0) goto label_0x3182f4;
    if (!r1) goto label_0x3182f4;
    r2 = hook_or_fn_0x190cc4(@"record.extendedDuration", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3182d8;
    r3 = hook_or_fn_0x318194(arg0, arg1, arg2, arg3);
    r4 = [(id)r3 busy];
    if ((r4 & 1)) goto label_0x3182f0;
    r5 = [(id)r3 owned];
    if (!r5) goto label_0x31826c;
    r6 = hook_or_fn_0x318604(r3, arg1, arg2, arg3);
    if (!r6) goto label_0x318264;
    r7 = hook_or_fn_0x317060(arg0, @"isFixedMaxDuration", arg2, arg3);
    if ((r7 & 1)) goto label_0x31826c;
    r8 = [(id)r3 setOwned:0];
    r9 = [(id)r3 owned];
    if (!r9) goto label_0x318300;
    r10 = [(id)r3 original];
    r11 = hook_or_fn_0x31870c(arg0, r3, 0, arg3);
    if (!(r11 & 1)) goto label_0x318410;
    r12 = [(id)r3 context];
    r13 = hook_or_fn_0x318dcc(r12, r3, 0, arg3);
    if ((r13 & 1)) goto label_0x3182f0;
    r14 = [(id)r3 setBusy:1];
    r15 = hook_or_fn_0x318e38(r3, r3, 1, arg3);
    if (!r15) goto label_0x3182c0;
    r16 = hook_or_fn_0x318eec(r3, r3, 1, arg3);

label_0x3182c0: ;
    r17 = [(id)r3 setBusy:0];
    if (!0) goto label_0x3182f0;
    r18 = DY_SDK_CALL(objc_exception_rethrow, r17, 0);
    goto label_0x318444;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be8d, 0);

label_0x3182ec: ;
    r20 = hook_or_fn_0x318494();

label_0x3182f4: ;
    return arg0;

label_0x318300: ;
    r21 = hook_or_fn_0x190d78(arg0, @"videoMaxDuration");
    r22 = [NSNumber class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x318438;
    r24 = [(id)r21 doubleValue];
    r25 = hook_or_fn_0x31870c(arg0, r19);
    if (!r25) goto label_0x318438;
    r26 = hook_or_fn_0x190d78(arg0, @"publishModel");
    r27 = hook_or_fn_0x190d78(r26, @"repoContext");
    r28 = DY_SDK_CALL(object_getClass, r27, @"repoContext");
    r29 = hook_or_fn_0x317838(r28, @"maxDuration", @"d", NSArray0__struct);
    if (!r29) goto label_0x318430;
    r30 = DY_SDK_CALL(object_getClass, r27, @"maxDuration", @"d", NSArray0__struct);
    r31 = hook_or_fn_0x317838(r30, @"setMaxDuration:", @"v", @[@"d"]);
    if (!r31) goto label_0x318430;
    r32 = [(id)r21 doubleValue];
    r33 = [(id)r19 setOriginal:@"v"];
    r34 = [(id)r19 setRepository:r26];
    r35 = [(id)r19 setContext:r27];
    r36 = [(id)r19 setOwned:1];
    r37 = [(id)r19 setBusy:1];
    r38 = DY_SDK_CALL(NSSelectorFromString, @"startFixedMaxDurationMode:", @"setMaxDuration:", 1, @[@"d"]);
    r39 = objc_msgSend(arg0, r38, 1);
    r40 = hook_or_fn_0x318604(r19, r38, 1, @[@"d"]);
    if (!r40) goto label_0x318418;
    r41 = hook_or_fn_0x317060(arg0, @"isFixedMaxDuration", 1, @[@"d"]);
    if (!(r41 & 1)) goto label_0x318418;
    r42 = hook_or_fn_0x318e38(r19, @"isFixedMaxDuration", 1, @[@"d"]);
    if (!r42) goto label_0x318418;
    r43 = hook_or_fn_0x318eec(r19, @"isFixedMaxDuration", 1, @[@"d"]);
    goto label_0x318420;

label_0x318410: ;
    goto label_0x3182ec;
    r44 = [(id)r19 setOwned:0];

label_0x318420: ;
    r45 = [(id)r19 setBusy:0];
    if (0) goto label_0x318440;
    goto label_0x3182f0;

label_0x318440: ;
    r46 = DY_SDK_CALL(objc_exception_rethrow);

label_0x318444: ;
    goto label_0x318458;
    if (!0) goto label_0x318474;

label_0x318458: ;
    r47 = DY_SDK_CALL(objc_end_catch);
    goto label_0x318474;
    goto label_0x318470;
    if (!r21) goto label_0x318474;

label_0x318470: ;
    r48 = DY_SDK_CALL(objc_end_catch);
    r49 = __Unwind_Resume(r47);
    r50 = DY_SDK_CALL(objc_terminate, r49);
    r51 = DY_SDK_CALL(objc_begin_catch, r50);
    goto label_0x318424;
    r52 = DY_SDK_CALL(objc_begin_catch, r51);
    goto label_0x3182c4;

label_0x318264: ;
label_0x31826c: ;
label_0x3182c4: ;
label_0x3182d8: ;
label_0x3182f0: ;
label_0x318418: ;
label_0x318424: ;
label_0x318430: ;
label_0x318438: ;
label_0x318474: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RecordDurationState

@implementation DY778RecordDurationState

// [0x316f44..0x316f58]
- (id)service {
    return self->_service;
}

// [0x316f58..0x316f5c]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x316f5c..0x316f70]
- (id)repository {
    return self->_repository;
}

// [0x316f70..0x316f74]
- (void)setRepository:(id)repository {
    self->_repository = repository;
    return;
}

// [0x316f74..0x316f88]
- (id)context {
    return self->_context;
}

// [0x316f88..0x316f8c]
- (void)setContext:(id)context {
    self->_context = context;
    return;
}

// [0x316f8c..0x316f90]
- (double)original {
    return self->_original;
}

// [0x316f90..0x316f94]
- (void)setOriginal:(double)original {
    self->_original = original;
    return;
}

// [0x316f94..0x316f98]
- (id)denial {
    return self->_denial;
}

// [0x316f98..0x316f9c]
- (void)setDenial:(id)denial {
    self->_denial = denial;
    return;
}

// [0x316f9c..0x316fa0]
- (BOOL)owned {
    return self->_owned;
}

// [0x316fa0..0x316fa4]
- (void)setOwned:(BOOL)owned {
    self->_owned = owned;
    return;
}

// [0x316fa4..0x316fa8]
- (BOOL)busy {
    return self->_busy;
}

// [0x316fa8..0x316fac]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}

// [0x316fac..0x316fb0]
- (BOOL)assetLimited {
    return self->_assetLimited;
}

// [0x316fb0..0x316fb4]
- (void)setAssetLimited:(BOOL)assetLimited {
    self->_assetLimited = assetLimited;
    return;
}

// [0x316fb4..0x316fb8]
- (BOOL)restoring {
    return self->_restoring;
}

// [0x316fb8..0x316fbc]
- (void)setRestoring:(BOOL)restoring {
    self->_restoring = restoring;
    return;
}

// [0x316fbc..0x316fc0]
- (BOOL)suspended {
    return self->_suspended;
}

// [0x316fc0..0x316fc4]
- (void)setSuspended:(BOOL)suspended {
    self->_suspended = suspended;
    return;
}

// [0x316fc4..0x316fe8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
