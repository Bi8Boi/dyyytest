// ============================================================================
//  DAIAutoSpark.mm
//  Subsystem : DAI / AutoSpark
//  Hierarchy : DAIAutoSpark : NSObject
//  Layout    : Binary Class @ 0x8835e0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 13 methods, 7 helper/hook funcs
//  Class Refs: AWEIMSendMessageController, DAIAutoSparkStatusVC, DAIAutoSparkTargetsVC, DAIConfig, DAIInsDialogAction, DAITheme, NSCalendar, NSDate (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1aa668..0x1aa69c]
DYVal hook_or_fn_0x1aa668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [(id)arg0 setAutoSparkMessageText:arg2];
    if (!arg0[0x30]) goto label_0x1aa694;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], arg2, arg3);

label_0x1aa694: ;
    return v0;
}

// [0x1aa69c..0x1aa788] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x1aa69c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = [UIAlertController alertControllerWithTitle:@"自定义火花消息" message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x38];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [arg0[0x28] presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x1aa788..0x1aa7d0]
DYVal hook_or_fn_0x1aa788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] autoSparkMessageText];
    r2 = [(id)arg1 setText:r1];
    r3 = [(id)arg1 setPlaceholder:@"例如 🔥 或 [火花]"];
    r4 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x1aa7d0..0x1aa850]
DYVal hook_or_fn_0x1aa7d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [arg0[0x28] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [arg0[0x20] setAutoSparkMessageText:((r3 == 0) ? @"🔥" : r3)];
    if (!arg0[0x30]) goto label_0x1aa848;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], ((r3 == 0) ? @"🔥" : r3), arg3);

label_0x1aa848: ;
    return v0;
}

// [0x1aa850..0x1aa880]
DYVal hook_or_fn_0x1aa850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] setAutoSparkTimeWindowEnabled:0];
    if (!arg0[0x28]) goto label_0x1aa878;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], 0, arg3);

label_0x1aa878: ;
    return v0;
}

// [0x1aa880..0x1aa904]
DYVal hook_or_fn_0x1aa880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [arg0[0x20] setAutoSparkTimeWindowEnabled:1];
    r2 = [arg0[0x28] objectForKeyedSubscript:@"s"];
    r3 = [(id)r2 integerValue];
    r4 = [arg0[0x20] setAutoSparkStartMinute:r3];
    r5 = [arg0[0x28] objectForKeyedSubscript:@"e"];
    r6 = [(id)r5 integerValue];
    r7 = [arg0[0x20] setAutoSparkEndMinute:r6];
    if (!arg0[0x30]) goto label_0x1aa8fc;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], r6, arg3);

label_0x1aa8fc: ;
    return v0;
}

// [0x1aa904..0x1aaa44] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x1aa904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x40, local_0x68, local_0x8;
    r1 = [UIAlertController alertControllerWithTitle:@"自定义允许时段" message:@"输入 24 小时制起止时间（如 08:00 到 23:00）" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x68];
    r3 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x40];
    r4 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r5 = [(id)r1 addAction:r4];
    r6 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x8];
    r7 = [(id)r1 addAction:r6];
    r8 = [arg0[0x28] presentViewController:r1 animated:1 completion:0];
    return r1;
}

#pragma mark - @implementation DAIAutoSpark

@implementation DAIAutoSpark

// [0x1a95dc..0x1a9894]
+ (void)installIMContextCapture {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x38, local_0x68, local_0x8, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    if ((g_data_0x88be0c & 1)) goto label_0x1a9854;
    g_data_0x88be0c = 1;
    r1 = [@[@"TIMXConversationORMCacheServiceIMPL", @"TIMXMessageSender"] countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf8) count:16];
    if (!r1) goto label_0x1a9734;

label_0x1a9660: ;

label_0x1a9664: ;
    if ((*v8) == g_data_0x88b000) goto label_0x1a9674;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"TIMXConversationORMCacheServiceIMPL", @"TIMXMessageSender"]);

label_0x1a9674: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1a971c;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"instanceWithRootObject:");
    r4 = DY_SDK_CALL(class_getClassMethod, DY_SDK_CALL(NSClassFromString, v8[0]), r3);
    if (!r4) goto label_0x1a971c;
    r5 = [v8[0] isEqualToString:@"TIMXMessageSender"];
    r6 = DY_SDK_CALL(method_getImplementation, r4, r3, @"TIMXMessageSender");
    r7 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x68, r3, @"TIMXMessageSender");
    r8 = hook_or_fn_0x1cb920(DY_SDK_CALL(NSClassFromString, v8[0]), r3, 1, 64);
    if (!r8) goto label_0x1a9714;
    g_data_0x745f78 = r8;
    g_data_0x88d508 = (g_data_0x88d508 + 1);
    goto label_0x1a9718;
    r9 = DY_SDK_CALL(imp_removeBlock, r7, r3, 1, 64);
    r10 = __Block_object_dispose(&local_0xa0, 8, 1, 64);
    if ((0 + 1) < r1) goto label_0x1a9664;
    r11 = [@[@"TIMXConversationORMCacheServiceIMPL", @"TIMXMessageSender"] countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf8) count:16];
    if (r11) goto label_0x1a9660;

label_0x1a9734: ;
    if (!DY_SDK_CALL(NSClassFromString, @"TIMXOConversation")) goto label_0x1a97cc;
    r12 = DY_SDK_CALL(NSSelectorFromString, @"instanceWithRootObject:identifier:");
    r13 = DY_SDK_CALL(class_getClassMethod, DY_SDK_CALL(NSClassFromString, @"TIMXOConversation"), r12);
    if (!r13) goto label_0x1a97cc;
    r14 = DY_SDK_CALL(method_getImplementation, r13, r12);
    r15 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x38, r12);
    r16 = hook_or_fn_0x1cb920(DY_SDK_CALL(NSClassFromString, @"TIMXOConversation"), r12, 1, 64);
    if (!r16) goto label_0x1a97c4;
    g_data_0x1aae28 = r16;
    g_data_0x88d508 = (g_data_0x88d508 + 1);
    goto label_0x1a97c8;
    r17 = DY_SDK_CALL(imp_removeBlock, r15, r12, 1, 64);
    r18 = __Block_object_dispose(&local_0xa0, 8, 1, 64);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSendMessageController")) goto label_0x1a9854;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:", 8, 1, 64);
    r20 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEIMSendMessageController"), r19, 1, 64);
    if (!r20) goto label_0x1a9854;
    r21 = DY_SDK_CALL(method_getImplementation, r20, r19, 1, 64);
    r22 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8, r19, 1, 64);
    r23 = hook_or_fn_0x1cb920(DY_SDK_CALL(NSClassFromString, @"AWEIMSendMessageController"), r19, 0, 64);
    if (!r23) goto label_0x1a984c;
    g_data_0x1aae90 = r23;
    g_data_0x88d508 = (g_data_0x88d508 + 1);
    goto label_0x1a9850;
    r24 = DY_SDK_CALL(imp_removeBlock, r22, r19, 0, 64);
    r25 = __Block_object_dispose(&local_0xa0, 8, 0, 64);
    if ((*stack_chk_guard) != (g_data_0x88d508 + 1)) goto label_0x1a9868;
    return;

label_0x1a9868: ;
    goto label_0x1a9880;
    goto label_0x1a9880;
    goto label_0x1a9880;
    goto label_0x1a9880;
    goto label_0x1a9880;

label_0x1a9880: ;
    r26 = __Block_object_dispose(&local_0xa0, 8);
    goto label_0x1a9890;
    r27 = __Unwind_Resume(r26, 8);

label_0x1a9714: ;
label_0x1a9718: ;
label_0x1a971c: ;
label_0x1a97c4: ;
label_0x1a97c8: ;
label_0x1a97cc: ;
label_0x1a984c: ;
label_0x1a9850: ;
label_0x1a9854: ;
label_0x1a9890: ;
    return;
}

// [0x1a9894..0x1a998c]
+ (void)runColdLaunchCheckAttempt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v0;
    if (g_data_0x88be0d != 1) goto label_0x1a98b0;
    g_data_0x88be0e = 0;
    return;

label_0x1a98b0: ;
    r1 = [DAIConfig shared];
    r2 = [(id)r1 autoSparkEnabled];
    if (!(r2 & 1)) goto label_0x1a9930;
    r3 = [DAIConfig shared];
    r4 = [(id)r3 autoSparkAutoCheckOnLaunch];
    if (!(r4 & 1)) goto label_0x1a9934;
    r5 = hook_or_fn_0x1a2440(r1);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x1a993c;
    g_data_0x88be0d = 1;
    r7 = [(id)v0 checkAndSendNowForce:0];
    goto label_0x1a9980;
    g_data_0x88be0d = 1;
    goto label_0x1a9984;

label_0x1a993c: ;
    if (g_data_0x88d510 > 2) goto label_0x1a997c;
    g_data_0x88d510 = (g_data_0x88d510 + 1);
    r8 = DY_SDK_CALL(dispatch_time, 0, 0x77359400);
    r9 = DY_SDK_CALL(dispatch_after, r8, dispatch_main_q, &local_0x8);
    goto label_0x1a9980;
    g_data_0x88be0d = 1;

label_0x1a9984: ;
    return;

label_0x1a9930: ;
label_0x1a9934: ;
label_0x1a997c: ;
label_0x1a9980: ;
    return;
}

// [0x1a998c..0x1a9a40]
+ (void)checkOnAppActive {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    if ((g_data_0x88be0d & 1)) goto label_0x1a9a3c;
    if ((g_data_0x88be0e & 1)) goto label_0x1a9a3c;
    r1 = [DAIConfig shared];
    r2 = [(id)r1 autoSparkEnabled];
    if (!r2) goto label_0x1a9a20;
    r3 = [(id)r1 autoSparkAutoCheckOnLaunch];
    if (!(r3 & 1)) goto label_0x1a9a20;
    g_data_0x88be0e = 1;
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x8f0d1800);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x8);
    goto label_0x1a9a2c;

label_0x1a9a20: ;
    g_data_0x88be0d = 1;

label_0x1a9a3c: ;
    return;

label_0x1a9a2c: ;
    return;
}

// [0x1a9a40..0x1a9e6c]
+ (void)checkAndSendNowForce:(BOOL)checkAndSendNowForce {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [DAIConfig shared];
    if (!(checkAndSendNowForce & 1)) goto label_0x1a9a88;
    if ((g_data_0x88ba31 & 1)) goto label_0x1a9e54;
    goto label_0x1a9aa8;

label_0x1a9a88: ;
    r2 = [(id)r1 autoSparkEnabled];
    if (!(r2 & 1)) goto label_0x1a9e54;
    if ((g_data_0x88ba31 & 1)) goto label_0x1a9e54;
    r3 = [(id)r1 autoSparkHideAllToast];

label_0x1a9aa8: ;
    r4 = hook_or_fn_0x1a2440();
    r5 = [(id)r4 length];
    if (!r5) goto label_0x1a9cf0;
    r6 = hook_or_fn_0x1a89bc(r4);
    r7 = [(id)r6 count];
    if (!r7) goto label_0x1a9d1c;
    if ((r3 & 1)) goto label_0x1a9b14;
    r8 = [(id)r1 autoSparkShowToast];
    if ((checkAndSendNowForce & 1)) goto label_0x1a9aec;
    if (!r8) goto label_0x1a9b14;

label_0x1a9aec: ;
    r9 = [DAITheme amberAccent];
    r10 = hook_or_fn_0x1a439c(@"🔍 正在检测今日火花发送状态…", r9);

label_0x1a9b14: ;
    r11 = hook_or_fn_0x1a2494(r4);
    r12 = [NSMutableArray array];
    r13 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r13) goto label_0x1a9bb4;

label_0x1a9b58: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1a9b68;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r15 = [(*v8)[0] uid];
    r16 = [(id)r11 objectForKeyedSubscript:r15];
    if (r16) goto label_0x1a9ba0;
    r17 = [(id)r12 addObject:(*v8)[0]];
    if ((0 + 1) < r13) goto label_0x1a9b5c;
    r18 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r18) goto label_0x1a9b58;
    r19 = [(id)r12 count];
    if (!r19) goto label_0x1a9d48;
    r20 = [DAIConfig shared];
    r21 = [(id)r20 autoSparkTimeWindowEnabled];
    if (!(r21 & 1)) goto label_0x1a9db4;
    r22 = [NSCalendar currentCalendar];
    r23 = [NSDate date];
    r24 = [(id)r22 components:96 fromDate:r23];
    r25 = [(id)r24 hour];
    r26 = [(id)r24 minute];
    r27 = [(id)r20 autoSparkStartMinute];
    r28 = [(id)r20 autoSparkEndMinute];
    if ((((r27 > r28) ? (60 <= r27) : (60 <= r27)) & 1)) goto label_0x1a9dbc;
    if ((r3 & 1)) goto label_0x1a9e44;
    r29 = [((r27 > r28) ? (60 <= r27) : (60 <= r27)) autoSparkShowToast];
    if ((checkAndSendNowForce & 1)) goto label_0x1a9c98;
    if (!r29) goto label_0x1a9e44;
    r30 = hook_or_fn_0x1aace8(r29, 96, r23);
    r31 = [NSString stringWithFormat:@"⏰ 当前不在允许时段（%@），暂不自动发送"];
    r32 = [DAITheme amberLightText];
    r33 = hook_or_fn_0x1a439c(r31, r32, @"⏰ 当前不在允许时段（%@），暂不自动发送", r23);
    goto label_0x1a9dac;

label_0x1a9cf0: ;
    if (!r31) goto label_0x1a9e50;
    r34 = [r11[0xd08] coralDanger];
    r35 = hook_or_fn_0x1a439c(@"未检测到登录账号 ID，无法检测火花状态", r34);
    goto label_0x1a9e4c;

label_0x1a9d1c: ;
    if (!r31) goto label_0x1a9e4c;
    r36 = [r11[0xd08] amberAccent];
    r37 = hook_or_fn_0x1a439c(@"尚未勾选互关好友，请先进入「发送对象」勾选", r36);
    goto label_0x1a9e48;

label_0x1a9d48: ;
    if ((r3 & 1)) goto label_0x1a9e44;
    r38 = [((r27 > r28) ? (60 <= r27) : (60 <= r27)) autoSparkShowAllDoneToast];
    if ((r31 & 1)) goto label_0x1a9d64;
    if (!r38) goto label_0x1a9e44;
    r39 = [(id)r34 count];
    r40 = [NSString stringWithFormat:@"✅ 今日全部 %lu 位好友火花已发送完毕"];
    r41 = [DAITheme emeraldAccent];
    r42 = hook_or_fn_0x1a439c(r40, r41, @"✅ 今日全部 %lu 位好友火花已发送完毕");

label_0x1a9dac: ;
    goto label_0x1a9e44;

label_0x1a9dbc: ;
    g_data_0x88ba31 = 1;
    if ((r3 & 1)) goto label_0x1a9e28;
    r43 = [((r27 > r28) ? (60 <= r27) : (60 <= r27)) autoSparkShowToast];
    if ((r40 & 1)) goto label_0x1a9de0;
    if (!r43) goto label_0x1a9e28;
    r44 = [(id)r12 count];
    r45 = [NSString stringWithFormat:@"🔥 检测到 %lu 位好友今日未发，开始自动续火花…"];
    r46 = [DAITheme amberAccent];
    r47 = hook_or_fn_0x1a439c(r45, r46, @"🔥 检测到 %lu 位好友今日未发，开始自动续火花…");
    r48 = [(id)r34 count];
    r49 = hook_or_fn_0x1a44ac(r12, 0, 0, @selector(iconOnlyMode));
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1a9e68;
    return;

label_0x1a9e68: ;

label_0x1a9b5c: ;
label_0x1a9b68: ;
label_0x1a9ba0: ;
label_0x1a9bb4: ;
label_0x1a9c98: ;
label_0x1a9d64: ;
label_0x1a9db4: ;
label_0x1a9de0: ;
label_0x1a9e28: ;
label_0x1a9e44: ;
label_0x1a9e48: ;
label_0x1a9e4c: ;
label_0x1a9e50: ;
label_0x1a9e54: ;
    return;
}

// [0x1a9e6c..0x1a9ff8]
+ (id)summaryTextForCurrentConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [DAIConfig shared];
    r2 = hook_or_fn_0x1a2440(r1);
    r3 = hook_or_fn_0x1a89bc(r2);
    r4 = [(id)r1 autoSparkEnabled];
    if (!(r4 & 1)) goto label_0x1a9f48;
    r5 = hook_or_fn_0x1a2494(r2);
    r6 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r6) goto label_0x1a9f7c;

label_0x1a9eec: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x1a9efc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x1a9efc: ;
    r8 = [v8[0] uid];
    r9 = [(id)r5 objectForKeyedSubscript:r8];
    if ((0 + 1) < r6) goto label_0x1a9ef0;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r10) goto label_0x1a9eec;
    goto label_0x1a9f80;
    r11 = [(id)r3 count];
    if (!r11) goto label_0x1a9fcc;
    r12 = [(id)r3 count];
    r13 = [NSString stringWithFormat:@"已关闭 · 已选 %lu 位互关好友"];
    goto label_0x1a9fd4;

label_0x1a9f7c: ;
    r14 = [(id)r3 count];
    r15 = hook_or_fn_0x1aace8(r14);
    r16 = [NSString stringWithFormat:@"已开启 · 今日 %ld/%lu · %@"];
    goto label_0x1a9fd4;

label_0x1a9fcc: ;
    if ((*stack_chk_guard) != v8) goto label_0x1a9ff4;
    return @"扫描互关好友 · 时段控制 · 每日自动发火花";

label_0x1a9ff4: ;

label_0x1a9ef0: ;
label_0x1a9f48: ;
label_0x1a9f80: ;
label_0x1a9fd4: ;
    return (id)DYVal();
}

// [0x1a9ff8..0x1a9ffc]
+ (id)currentMyUID {
    return hook_or_fn_0x1a2440(self);
}

// [0x1a9ffc..0x1aa078]
+ (id)targetsBrief {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x1a2440(self);
    r2 = hook_or_fn_0x1a89bc(r1);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1aa060;
    r4 = [(id)r2 count];
    r5 = [NSString stringWithFormat:@"已选 %lu 位"];
    goto label_0x1aa068;

label_0x1aa060: ;
    return @"去勾选";

label_0x1aa068: ;
    return (id)DYVal();
}

// [0x1aa078..0x1aa194]
+ (id)todayProgressBrief {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x1a2440(v30);
    r2 = hook_or_fn_0x1a89bc(r1);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1aa138;
    r4 = hook_or_fn_0x1a2494(r1);
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r5) goto label_0x1aa144;

label_0x1aa0dc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1aa0ec;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x1aa0ec: ;
    r7 = [v8[0] uid];
    r8 = [(id)r4 objectForKeyedSubscript:r7];
    if ((0 + 1) < r5) goto label_0x1aa0e0;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r9) goto label_0x1aa0dc;
    goto label_0x1aa148;

label_0x1aa138: ;
    goto label_0x1aa174;

label_0x1aa144: ;
    r10 = [(id)r2 count];
    r11 = [NSString stringWithFormat:@"今日 %ld/%lu"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1aa190;
    return r11;

label_0x1aa190: ;

label_0x1aa0e0: ;
label_0x1aa148: ;
label_0x1aa174: ;
    return (id)DYVal();
}

// [0x1aa194..0x1aa198]
+ (id)windowDisplayText {
    return hook_or_fn_0x1aace8(self);
}

// [0x1aa198..0x1aa1b4]
+ (id)createTargetsViewController {
    DYVal r1;
    r1 = [[DAIAutoSparkTargetsVC alloc] init];
    return r1;
}

// [0x1aa1b4..0x1aa220]
+ (void)presentTodayStatusFromViewController:(id)presentTodayStatusFromViewController {
    DYVal r1, r2, r3, r4, r5;
    if (!presentTodayStatusFromViewController) goto label_0x1aa214;
    r1 = [[DAIAutoSparkStatusVC alloc] init];
    r2 = presentTodayStatusFromViewController.navigationController;
    if (!r2) goto label_0x1aa20c;
    r3 = presentTodayStatusFromViewController.navigationController;
    r4 = [(id)r3 pushViewController:r1 animated:1];
    goto label_0x1aa210;
    r5 = [(id)r3 presentViewController:r1 animated:1 completion:0];

label_0x1aa214: ;
    return;

label_0x1aa20c: ;
label_0x1aa210: ;
    return;
}

// [0x1aa220..0x1aa48c]
+ (void)presentTimeWindowPickerFromViewController:(id)presentTimeWindowPickerFromViewController onChanged:(id /* block */)onChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x48, local_0x80, local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v8;
    if (!presentTimeWindowPickerFromViewController) goto label_0x1aa470;
    r1 = [DAIConfig shared];
    r2 = [NSMutableArray array];
    r3 = [DAIInsDialogAction actionWithTitle:@"全天允许（不限时段）" style:0 handler:&local_0xc0];
    r4 = [(id)r2 addObject:r3];
    r5 = [@[@{@"e": 0x8010f0, @"s": @(9007199261256542), @"t": @"08:00 - 23:00（白天至晚间）"}, @{@"e": 0x801120, @"s": @(9007199261256542), @"t": @"09:00 - 21:00（常规日间）"}, @{@"e": 0x801150, @"s": @(9007199261256542), @"t": @"07:00 - 12:00（上午时段）"}, @{@"e": 0x801180, @"s": @(9007199261256542), @"t": @"18:00 - 23:59（晚间时段）"}, @{@"e": 0x8011b0, @"s": @(9007199261256542), @"t": @"22:00 - 02:00（跨午夜时段）"}] countByEnumeratingWithState:&local_0x80 objects:&local_0xf0 count:16];
    if (!r5) goto label_0x1aa3bc;

label_0x1aa304: ;
    if ((*v8) == g_data_0x1aa850) goto label_0x1aa31c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"e": 0x8010f0, @"s": @(9007199261256542), @"t": @"08:00 - 23:00（白天至晚间）"}, @{@"e": 0x801120, @"s": @(9007199261256542), @"t": @"09:00 - 21:00（常规日间）"}, @{@"e": 0x801150, @"s": @(9007199261256542), @"t": @"07:00 - 12:00（上午时段）"}, @{@"e": 0x801180, @"s": @(9007199261256542), @"t": @"18:00 - 23:59（晚间时段）"}, @{@"e": 0x8011b0, @"s": @(9007199261256542), @"t": @"22:00 - 02:00（跨午夜时段）"}]);

label_0x1aa31c: ;
    r7 = [v8[0] objectForKeyedSubscript:@"t"];
    r8 = [DAIInsDialogAction actionWithTitle:r7 style:1 handler:&local_0x48];
    r9 = [(id)r2 addObject:r8];
    if ((0 + 1) < r5) goto label_0x1aa308;
    r10 = [@[@{@"e": 0x8010f0, @"s": @(9007199261256542), @"t": @"08:00 - 23:00（白天至晚间）"}, @{@"e": 0x801120, @"s": @(9007199261256542), @"t": @"09:00 - 21:00（常规日间）"}, @{@"e": 0x801150, @"s": @(9007199261256542), @"t": @"07:00 - 12:00（上午时段）"}, @{@"e": 0x801180, @"s": @(9007199261256542), @"t": @"18:00 - 23:59（晚间时段）"}, @{@"e": 0x8011b0, @"s": @(9007199261256542), @"t": @"22:00 - 02:00（跨午夜时段）"}] countByEnumeratingWithState:&local_0x80 objects:&local_0xf0 count:16];
    if (r10) goto label_0x1aa304;

label_0x1aa3bc: ;
    r11 = [DAIInsDialogAction actionWithTitle:@"自定义起止时间 (HH:MM)…" style:1 handler:&local_0x10];
    r12 = [(id)r2 addObject:r11];
    r13 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r14 = [(id)r2 addObject:r13];
    r15 = [DAITheme presentInsActionsDialogFromViewController:presentTimeWindowPickerFromViewController symbolName:@"clock" title:@"允许自动发送时段" message:@"仅在所选时间段内自动续火花" actions:r2];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1aa488;
    return;

label_0x1aa488: ;

label_0x1aa308: ;
label_0x1aa470: ;
    return;
}

// [0x1aa48c..0x1aa668]
+ (void)presentMessagePickerFromViewController:(id)presentMessagePickerFromViewController onChanged:(id /* block */)onChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x48, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v8;
    if (!presentMessagePickerFromViewController) goto label_0x1aa64c;
    r1 = [DAIConfig shared];
    r2 = [NSMutableArray array];
    r3 = [@[@"🔥", @"[火花]", @"🔥 续火花打卡~", @"[爱心]", @"[玫瑰]"] countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r3) goto label_0x1aa598;

label_0x1aa510: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1aa528;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"🔥", @"[火花]", @"🔥 续火花打卡~", @"[爱心]", @"[玫瑰]"]);
    r5 = [DAIInsDialogAction actionWithTitle:(*v8)[0] style:1 handler:&local_0x48];
    r6 = [(id)r2 addObject:r5];
    if ((0 + 1) < r3) goto label_0x1aa514;
    r7 = [@[@"🔥", @"[火花]", @"🔥 续火花打卡~", @"[爱心]", @"[玫瑰]"] countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r7) goto label_0x1aa510;

label_0x1aa598: ;
    r8 = [DAIInsDialogAction actionWithTitle:@"自定义文字 / 表情…" style:0 handler:&local_0x10];
    r9 = [(id)r2 addObject:r8];
    r10 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r11 = [(id)r2 addObject:r10];
    r12 = [DAITheme presentInsActionsDialogFromViewController:presentMessagePickerFromViewController symbolName:@"flame" title:@"火花消息内容" message:@"选择预设或输入自定义文案" actions:r2];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1aa664;
    return;

label_0x1aa664: ;

label_0x1aa514: ;
label_0x1aa528: ;
label_0x1aa64c: ;
    return;
}

@end
