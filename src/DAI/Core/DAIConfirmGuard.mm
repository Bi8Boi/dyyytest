// ============================================================================
//  DAIConfirmGuard.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIConfirmGuard : NSObject
//  Layout    : Binary Class @ 0x883630 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 4 methods, 4 helper/hook funcs
//  Pref Keys : DYInsLiveExactCountDidUpdateNotification, DYInsLivePrestreamViewerCount
//  Class Refs: DAIConfig, DAILiveLocalGift, DAIVideoExtractor, HTSLiveRoomStatsMessage, HTSLiveRoomUserSeqMessage, NSDate, NSMutableArray, NSMutableDictionary (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1ac6b4..0x1ac710]
DYVal hook_or_fn_0x1ac6b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x1ac6f8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1ac6f8;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1ac6fc;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x1ac6f8: ;
    return 0;

label_0x1ac6fc: ;
    return (DYVal)DYVal();
}

// [0x1ac710..0x1ac754]
DYVal hook_or_fn_0x1ac710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x1ac740;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1ac740;
    r2 = DYMsg(arg0, @selector(longLongValue));
    goto label_0x1ac744;

label_0x1ac740: ;
    return 0;

label_0x1ac744: ;
    return (DYVal)DYVal();
}

// [0x1ac754..0x1ac7e0] // Refs: DAIConfig, NSDate
DYVal hook_or_fn_0x1ac754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v0;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveRealtimeViewerCountEnabled));
    if (!r2) goto label_0x1ac7d8;
    r3 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    if ((d0 - 0) > 0.35) goto label_0x1ac7d8;
    g_data_0x88ba38 = d0;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);

label_0x1ac7d8: ;
    return v0;
}

// [0x1ac7e0..0x1aca3c] // Refs: DAIVideoExtractor, NSMutableArray, NSString, UIButton
DYVal hook_or_fn_0x1ac7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r1) goto label_0x1aca24;
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(r1, @selector(safeAreaInsets));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = hook_or_fn_0x1aca3c(r1, r1, r4, 0);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r7 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r7) goto label_0x1ac9d4;

label_0x1ac8d8: ;

label_0x1ac8e0: ;
    if ((*DYVal(v8)) == (*arg0[0x20])) goto label_0x1ac8f0;
    r8 = DYCallSDK(objc_enumerationMutation, r4);

label_0x1ac8f0: ;
    r9 = DYMsg(v8[0], @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9);
    r11 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11);
    if (!(r12 & 1)) goto label_0x1ac934;
    r13 = DYMsg(v8[0], @selector(setText:), r6);
    r14 = DYMsg(v8[0], @selector(setAdjustsFontSizeToFitWidth:), 1);
    goto label_0x1ac980;
    r15 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r15, 1);
    if (!(r16 & 1)) goto label_0x1ac990;
    r17 = DYMsg(v8[0], @selector(setTitle:forState:), r6, 0);
    r18 = DYMsg(v8[0], @selector(titleLabel));
    r19 = DYMsg(r18, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r20 = DYMsg(v8[0], @selector(titleLabel));
    r21 = DYMsg(r20, @selector(setMinimumScaleFactor:), 1);

label_0x1ac990: ;
    if ((0 + 1) < r7) goto label_0x1ac8e0;
    r22 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r22) goto label_0x1ac8d8;
    if (!(0 + 1)) goto label_0x1ac9c8;
    g_data_0x88d558 = (g_data_0x88d558 + 1);

label_0x1ac9c8: ;
    goto label_0x1ac9e4;

label_0x1ac9e4: ;
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"实时=%lld, 命中=%lu (%@)");
    g_data_0x88d538 = r23;
    if (stack_chk_guard != g_data_0x88d538) goto label_0x1aca38;
    return (0 + 1);

label_0x1aca38: ;

label_0x1ac934: ;
label_0x1ac980: ;
label_0x1ac9d4: ;
label_0x1aca24: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIConfirmGuard

@implementation DAIConfirmGuard

// [0x1abf38..0x1ac350]
+ (void)installIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x0, local_0x100, local_0x140, local_0x180, local_0x200, local_0x280, local_0x30, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8, w1;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveRealtimeViewerCountEnabled));
    if (!r2) goto label_0x1ac2dc;
    if ((g_data_0x88ba32 & 1)) goto label_0x1ac2dc;
    g_data_0x88ba32 = 1;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveRoomStatsMessage")) goto label_0x1ac130;
    r3 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveRoomStatsMessage"), @selector(alloc)), @selector(init));
    if (!r3) goto label_0x1ac02c;
    r4 = DYMsg(@[@"displayShort", @"displayMiddle", @"displayLong", @"displayValue", @"total"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf0), 16);
    if (!r4) goto label_0x1ac02c;

label_0x1abfd0: ;

label_0x1abfd4: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x1abfe4;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"displayShort", @"displayMiddle", @"displayLong", @"displayValue", @"total"]);

label_0x1abfe4: ;
    r6 = DYMsg(r3, @selector(valueForKey:), v8[0]);
    if ((0 + 1) < r4) goto label_0x1abfd4;
    goto label_0x1ac01c;
    if (w1 != 1) goto label_0x1ac34c;
    r7 = DYCallSDK(objc_begin_catch, r6, v8[0]);
    r8 = DYCallSDK(objc_end_catch, r7, v8[0]);
    goto label_0x1abffc;

label_0x1ac01c: ;
    r9 = DYMsg(@[@"displayShort", @"displayMiddle", @"displayLong", @"displayValue", @"total"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf0), 16);
    if (r9) goto label_0x1abfd0;
    r10 = DYMsg(@[@"displayShort", @"displayMiddle", @"displayLong"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (!r10) goto label_0x1ac12c;

label_0x1ac064: ;

label_0x1ac068: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1ac080;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"displayShort", @"displayMiddle", @"displayLong"]);

label_0x1ac080: ;
    r12 = DYCallSDK(NSSelectorFromString, v8[0]);
    r13 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveRoomStatsMessage"), r12);
    if (!r13) goto label_0x1ac10c;
    r14 = DYCallSDK(method_getImplementation, r13, r12);
    r15 = DYCallSDK(imp_implementationWithBlock, &local_0xd0, r12);
    r16 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLiveRoomStatsMessage"), r12, 0, 64);
    if (!r16) goto label_0x1ac104;
    *(&local_0x200 + 0x18) = r16;
    r17 = hook_or_fn_0x1acef4(@"HTSLiveRoomStatsMessage", v8[0], @"(原生人数文本)", 64);
    goto label_0x1ac108;
    r18 = DYCallSDK(imp_removeBlock, r15, v8[0], @"(原生人数文本)", 64);
    r19 = __Block_object_dispose(&local_0x200, 8, @"(原生人数文本)", 64);
    if ((0 + 1) < r10) goto label_0x1ac068;
    r20 = DYMsg(@[@"displayShort", @"displayMiddle", @"displayLong"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (r20) goto label_0x1ac064;

label_0x1ac130: ;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveRoomUserSeqMessage")) goto label_0x1ac2d0;
    r21 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveRoomUserSeqMessage"), @selector(alloc)), @selector(init));
    if (!r21) goto label_0x1ac1d8;
    r22 = DYMsg(@[@"total", @"totalStr", @"onlineUserForAnchor"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x200, 16);
    if (!r22) goto label_0x1ac1d8;

label_0x1ac17c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1ac18c;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"total", @"totalStr", @"onlineUserForAnchor"]);

label_0x1ac18c: ;
    r24 = DYMsg(r21, @selector(valueForKey:), v8[0]);
    if ((0 + 1) < r22) goto label_0x1ac180;
    goto label_0x1ac1c4;
    if (w1 != 1) goto label_0x1ac34c;
    r25 = DYCallSDK(objc_begin_catch, r24, v8[0]);
    r26 = DYCallSDK(objc_end_catch, r25, v8[0]);
    goto label_0x1ac1a4;

label_0x1ac1c4: ;
    r27 = DYMsg(@[@"total", @"totalStr", @"onlineUserForAnchor"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x200, 16);
    if (r27) goto label_0x1ac17c;
    r28 = DYMsg(@[@"totalStr", @"onlineUserForAnchor"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x180, 16);
    if (!r28) goto label_0x1ac2cc;

label_0x1ac20c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1ac224;
    r29 = DYCallSDK(objc_enumerationMutation, @[@"totalStr", @"onlineUserForAnchor"]);
    r30 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r31 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveRoomUserSeqMessage"), r30);
    if (!r31) goto label_0x1ac2a8;
    r32 = DYCallSDK(method_getImplementation, r31, r30);
    r33 = DYCallSDK(imp_implementationWithBlock, &local_0x0, r30);
    r34 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLiveRoomUserSeqMessage"), r30, 0, 64);
    if (!r34) goto label_0x1ac2a0;
    g_data_0x742c18 = r34;
    r35 = hook_or_fn_0x1acef4(@"HTSLiveRoomUserSeqMessage", (*DYVal(v8))[0], @"(实时在线数)", 64);
    goto label_0x1ac2a4;
    r36 = DYCallSDK(imp_removeBlock, r33, (*DYVal(v8))[0], @"(实时在线数)", 64);
    r37 = __Block_object_dispose(&local_0x30, 8, @"(实时在线数)", 64);
    if ((0 + 1) < r28) goto label_0x1ac210;
    r38 = DYMsg(@[@"totalStr", @"onlineUserForAnchor"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x180, 16);
    if (r38) goto label_0x1ac20c;

label_0x1ac2d0: ;
    r39 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(ensureLiveDispatcherObserverInstalled));
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x1ac2f0;
    return;

label_0x1ac2f0: ;
    if (w1 != 1) goto label_0x1ac34c;
    r40 = DYCallSDK(objc_begin_catch, v0);
    r41 = DYCallSDK(objc_end_catch, r40);
    goto label_0x1ac1d8;
    if (w1 != 1) goto label_0x1ac34c;
    r42 = DYCallSDK(objc_begin_catch, r41);
    r43 = DYCallSDK(objc_end_catch, r42);
    goto label_0x1ac02c;
    goto label_0x1ac32c;
    goto label_0x1ac338;

label_0x1ac32c: ;
    goto label_0x1ac340;

label_0x1ac338: ;
    r44 = __Block_object_dispose(&local_0x200, 8);
    goto label_0x1ac34c;
    r45 = __Unwind_Resume(r44, 8);

label_0x1abffc: ;
label_0x1ac02c: ;
label_0x1ac104: ;
label_0x1ac108: ;
label_0x1ac10c: ;
label_0x1ac12c: ;
label_0x1ac180: ;
label_0x1ac1a4: ;
label_0x1ac1d8: ;
label_0x1ac210: ;
label_0x1ac224: ;
label_0x1ac2a0: ;
label_0x1ac2a4: ;
label_0x1ac2a8: ;
label_0x1ac2cc: ;
label_0x1ac2dc: ;
label_0x1ac340: ;
label_0x1ac34c: ;
    return;
}

// [0x1ac350..0x1ac354]
+ (BOOL)hasAnyConfirmEnabled {
    return 0;
}

// [0x1ac354..0x1ac398]
+ (id)summaryTextForCurrentConfig {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveRealtimeViewerCountEnabled));
    return ((r2 != 0) ? DYVal(@"已开启" ) : DYVal(@"关闭"));
}

// [0x1ac398..0x1ac6b4] // Keys: DYInsLiveExactCountDidUpdateNotification, DYInsLivePrestreamViewerCount
+ (void)observeLiveDispatchedMessage:(id)observeLiveDispatchedMessage fromDispatcher:(id)fromDispatcher {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveRealtimeViewerCountEnabled));
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsLivePrestreamViewerCount");
    if ((r2 & 1)) goto label_0x1ac400;
    if (!r4) goto label_0x1ac6a4;

label_0x1ac400: ;
    if (!fromDispatcher) goto label_0x1ac420;
    if (g_data_0x88d540 == fromDispatcher) goto label_0x1ac420;

label_0x1ac420: ;
    if (!observeLiveDispatchedMessage) goto label_0x1ac6a4;
    r5 = DYMsg(observeLiveDispatchedMessage, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(r6, @selector(isEqualToString:), @"HTSLiveRoomStatsMessage");
    if (!r7) goto label_0x1ac494;
    r8 = hook_or_fn_0x1ac6b4(observeLiveDispatchedMessage, @"total", @"HTSLiveRoomStatsMessage");
    r9 = hook_or_fn_0x1ac710(r8, @"total", @"HTSLiveRoomStatsMessage");
    r10 = hook_or_fn_0x1ac6b4(observeLiveDispatchedMessage, @"displayValue", @"HTSLiveRoomStatsMessage");
    r11 = hook_or_fn_0x1ac710(r10, @"displayValue", @"HTSLiveRoomStatsMessage");
    goto label_0x1ac4bc;

label_0x1ac494: ;
    r12 = DYMsg(r6, @selector(isEqualToString:), @"HTSLiveRoomUserSeqMessage");
    if (!r12) goto label_0x1ac520;
    r13 = hook_or_fn_0x1ac6b4(observeLiveDispatchedMessage, @"total", @"HTSLiveRoomUserSeqMessage");
    r14 = hook_or_fn_0x1ac710(r13, @"total", @"HTSLiveRoomUserSeqMessage");

label_0x1ac4bc: ;
    if (r14 < 1) goto label_0x1ac6a0;
    g_data_0x88d548 = r14;
    if (!r2) goto label_0x1ac4d8;
    r15 = hook_or_fn_0x1ac754(r14);

label_0x1ac4d8: ;
    if (!(r4 & 1)) goto label_0x1ac6a0;

label_0x1ac4dc: ;
    r16 = hook_or_fn_0x1ac6b4(observeLiveDispatchedMessage, @"common");
    r17 = hook_or_fn_0x1ac6b4(r16, @"roomId");
    if (!r17) goto label_0x1ac598;
    goto label_0x1ac5b4;

label_0x1ac520: ;
    r18 = DYMsg(r6, @selector(isEqualToString:), @"HTSLiveRoomRankMessage");
    if (!r18) goto label_0x1ac6a0;
    r19 = hook_or_fn_0x1ac6b4(observeLiveDispatchedMessage, @"total", @"HTSLiveRoomRankMessage");
    r20 = hook_or_fn_0x1ac710(r19, @"total", @"HTSLiveRoomRankMessage");
    if (r20) goto label_0x1ac570;
    r21 = hook_or_fn_0x1ac6b4(observeLiveDispatchedMessage, @"onlineCount", @"HTSLiveRoomRankMessage");
    r22 = hook_or_fn_0x1ac710(r21, @"onlineCount", @"HTSLiveRoomRankMessage");
    if (r22 < 1) goto label_0x1ac6a0;
    g_data_0x88d548 = r22;
    if (!r17) goto label_0x1ac590;
    r23 = hook_or_fn_0x1ac754(r22, @"onlineCount", @"HTSLiveRoomRankMessage");

label_0x1ac590: ;
    if (r16) goto label_0x1ac4dc;
    goto label_0x1ac6a0;

label_0x1ac598: ;
    r24 = hook_or_fn_0x1ac6b4(r16, @"roomID");
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x1ac5d8;
    goto label_0x1ac610;

label_0x1ac5d8: ;
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r24, r27);
    if (!(r28 & 1)) goto label_0x1ac60c;
    r29 = DYMsg(r24, @selector(longLongValue));
    if (r29 < 1) goto label_0x1ac60c;
    r30 = DYMsg(r24, @selector(stringValue));
    goto label_0x1ac610;

label_0x1ac60c: ;

label_0x1ac610: ;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r22);
    r32 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithObject:forKey:), r31, @"count");
    r33 = DYMsg(0, @selector(length));
    if (!r33) goto label_0x1ac660;
    r34 = DYMsg(r32, @selector(setObject:forKeyedSubscript:), 0, @"roomID");

label_0x1ac660: ;
    r35 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r36 = DYMsg(r35, @selector(postNotificationName:object:userInfo:), @"DYInsLiveExactCountDidUpdateNotification", 0, r32);
    return;

label_0x1ac570: ;
label_0x1ac5b4: ;
label_0x1ac6a0: ;
label_0x1ac6a4: ;
    return;
}

@end
