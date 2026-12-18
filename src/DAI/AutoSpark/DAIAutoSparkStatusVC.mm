// ============================================================================
//  DAIAutoSparkStatusVC.mm
//  Subsystem : DAI / AutoSpark
//  Hierarchy : DAIAutoSparkStatusVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x883220 | Instance Size: 16 bytes
//  Members   : 1 ivars, 5 properties, 11 methods, 37 helper/hook funcs
//  Pref Keys : dai_v104_spark_sent_ledger, dai_v104_spark_targets_by_uid
//  Class Refs: AWEIMShareAndForwardMessageSender, AWEIMShareImpl, AWEIMShareModel, AWEIMUser, AWEShareImpl, DAIAutoSpark, DAIConfig, DAISparkFriend (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1a6290..0x1a6560] // Refs: TIMXRootObject
DYVal hook_or_fn_0x1a6290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v8;
    if (!*0x88d4f0) goto label_0x1a62e4;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1a6558;
    return *0x88d4f0;
    r1 = [@[@"IESIMClient", @"TIMXSDKInstance", @"TIMXOSDKInstance", @"AWEIMClient", @"IESIMSDKManager", @"TIMXInstance", @"IESIMConversationDataManager", @"AWEIMManager"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x1a6510;

label_0x1a6318: ;
    if ((*v8) == (*r1)) goto label_0x1a6334;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"IESIMClient", @"TIMXSDKInstance", @"TIMXOSDKInstance", @"AWEIMClient", @"IESIMSDKManager", @"TIMXInstance", @"IESIMConversationDataManager", @"AWEIMManager"]);

label_0x1a6334: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1a64e4;
    r3 = [@[@"rootObject", @"currentRootObject", @"sharedRootObject", @"defaultRootObject"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r3) goto label_0x1a63d0;

label_0x1a6360: ;
    if ((*v8) == (*v8)) goto label_0x1a6370;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"rootObject", @"currentRootObject", @"sharedRootObject", @"defaultRootObject"]);

label_0x1a6370: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r5);
    if (!(r6 & 1)) goto label_0x1a63a0;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r5, v2);
    if (r7) goto label_0x1a62c8;
    if ((0 + 1) < r3) goto label_0x1a6364;
    goto label_0x1a63c0;
    if (r5 != 1) goto label_0x1a655c;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r5);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r5);
    goto label_0x1a63a0;
    r10 = [@[@"rootObject", @"currentRootObject", @"sharedRootObject", @"defaultRootObject"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r10) goto label_0x1a6360;

label_0x1a63d0: ;
    r11 = hook_or_fn_0x1a6560(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r11) goto label_0x1a64e4;
    r12 = [@[@"rootObject", @"timxRootObject", @"sdkRootObject", @"imRootObject", @"timRootObject", @"client", @"sdkInstance"] countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r12) goto label_0x1a64e0;

label_0x1a6408: ;
    if ((*v8) == (*v8)) goto label_0x1a6420;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"rootObject", @"timxRootObject", @"sdkRootObject", @"imRootObject", @"timRootObject", @"client", @"sdkInstance"]);
    r14 = hook_or_fn_0x1a2a24(r11, (*v8)[0]);
    if (!r14) goto label_0x1a64c0;
    r15 = [(id)r14 class];
    r16 = DY_SDK_CALL(NSStringFromClass, r15, (*v8)[0]);
    r17 = [((r16 == 0) ? @"" : r16) containsString:@"RootObject"];
    if ((r17 & 1)) goto label_0x1a6548;
    r18 = hook_or_fn_0x1a2a24(r14, @"rootObject", @"RootObject");
    if (r18) goto label_0x1a653c;
    r19 = hook_or_fn_0x1a2a24(r14, @"timxRootObject", @"RootObject");
    if (r19) goto label_0x1a653c;
    if ((0 + 1) < r12) goto label_0x1a640c;
    r20 = [@[@"rootObject", @"timxRootObject", @"sdkRootObject", @"imRootObject", @"timRootObject", @"client", @"sdkInstance"] countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r20) goto label_0x1a6408;

label_0x1a64e4: ;
    if ((0 + 1) < r1) goto label_0x1a631c;
    r21 = [@[@"IESIMClient", @"TIMXSDKInstance", @"TIMXOSDKInstance", @"AWEIMClient", @"IESIMSDKManager", @"TIMXInstance", @"IESIMConversationDataManager", @"AWEIMManager"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r21) goto label_0x1a6318;

label_0x1a6510: ;
    if (!DY_SDK_CALL(NSClassFromString, @"TIMXRootObject")) goto label_0x1a6534;
    r22 = hook_or_fn_0x1a6560(DY_SDK_CALL(NSClassFromString, @"TIMXRootObject"));
    goto label_0x1a62c8;

label_0x1a6534: ;
    goto label_0x1a62c8;
    goto label_0x1a654c;

label_0x1a6548: ;
    goto label_0x1a62c8;

label_0x1a6558: ;

label_0x1a655c: ;
    r23 = __Unwind_Resume();

label_0x1a62c8: ;
label_0x1a62e4: ;
label_0x1a631c: ;
label_0x1a6364: ;
label_0x1a63a0: ;
label_0x1a63c0: ;
label_0x1a640c: ;
label_0x1a6420: ;
label_0x1a64c0: ;
label_0x1a64e0: ;
label_0x1a653c: ;
label_0x1a654c: ;
    return (DYVal)DYVal();
}

// [0x1a6560..0x1a6620]
DYVal hook_or_fn_0x1a6560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    if (!arg0) goto label_0x1a6608;
    r1 = [@[@"sharedInstance", @"sharedManager", @"sharedService", @"defaultManager", @"defaultService", @"sharedSender", @"shared"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1a6604;

label_0x1a65a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1a65b4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedInstance", @"sharedManager", @"sharedService", @"defaultManager", @"defaultService", @"sharedSender", @"shared"]);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x1a65d8;
    r5 = objc_msgSend(arg0, r3, v2);
    if (r5) goto label_0x1a6608;
    if ((0 + 1) < r1) goto label_0x1a65a8;
    goto label_0x1a65f8;
    if (r3 != 1) goto label_0x1a661c;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, r3);
    r7 = DY_SDK_CALL(objc_end_catch, r6, r3);
    goto label_0x1a65d8;
    r8 = [@[@"sharedInstance", @"sharedManager", @"sharedService", @"defaultManager", @"defaultService", @"sharedSender", @"shared"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x1a65a4;

label_0x1a6604: ;
    if ((*stack_chk_guard) != v8) goto label_0x1a6618;
    return 0;

label_0x1a6618: ;

label_0x1a661c: ;
    r9 = __Unwind_Resume();

label_0x1a65a8: ;
label_0x1a65b4: ;
label_0x1a65d8: ;
label_0x1a65f8: ;
label_0x1a6608: ;
    return (DYVal)DYVal();
}

// [0x1a6620..0x1a66ec] // Refs: NSString
DYVal hook_or_fn_0x1a6620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = [(id)arg1 length];
    if (!arg2) goto label_0x1a66c0;
    if (!r1) goto label_0x1a66c0;
    r2 = [(id)arg1 substringToIndex:1];
    r3 = [(id)r2 uppercaseString];
    r4 = [(id)arg1 substringFromIndex:1];
    r5 = [NSString stringWithFormat:@"set%@%@:"];
    r6 = DY_SDK_CALL(NSSelectorFromString, r5, arg1, @"set%@%@:", v30);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r6, @"set%@%@:", v30);
    if (!(r7 & 1)) goto label_0x1a66bc;
    r8 = [(id)arg0 setValue:arg2 forKey:arg1];
    return arg0;
    if (r6 != 1) goto label_0x1a66e8;
    r9 = DY_SDK_CALL(objc_begin_catch, arg0, r6, arg2, arg1);
    r10 = DY_SDK_CALL(objc_end_catch, r9, r6, arg2, arg1);
    goto label_0x1a66bc;

label_0x1a66e8: ;
    r11 = __Unwind_Resume();

label_0x1a66bc: ;
label_0x1a66c0: ;
    return (DYVal)DYVal();
}

// [0x1a66ec..0x1a6858] // Refs: NSDictionary
DYVal hook_or_fn_0x1a66ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48, local_0x58, local_0x68;
    DYVal stack_chk_guard, v8, w1;
    r1 = [@[@"TIMXOMessageNewProperty", @"TIMXSendMessageModel", @"TIMXMessageNewProperty", @"IESIMSendMessageInput"] countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (!r1) goto label_0x1a6788;

label_0x1a6730: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1a6740;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"TIMXOMessageNewProperty", @"TIMXSendMessageModel", @"TIMXMessageNewProperty", @"IESIMSendMessageInput"]);
    if (!DY_SDK_CALL(NSClassFromString, (*v8)[0])) goto label_0x1a6758;
    r3 = [[DY_SDK_CALL(NSClassFromString, (*v8)[0]) alloc] init];
    if (r3) goto label_0x1a6790;
    if ((0 + 1) < r1) goto label_0x1a6734;
    goto label_0x1a6778;
    if (w1 != 1) goto label_0x1a6854;
    r4 = DY_SDK_CALL(objc_begin_catch, r3);
    r5 = DY_SDK_CALL(objc_end_catch, r4);
    goto label_0x1a6758;
    r6 = [@[@"TIMXOMessageNewProperty", @"TIMXSendMessageModel", @"TIMXMessageNewProperty", @"IESIMSendMessageInput"] countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (r6) goto label_0x1a6730;

label_0x1a6788: ;
    goto label_0x1a6824;

label_0x1a6790: ;
    r7 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x48 count:2];
    r8 = hook_or_fn_0x1a6620(0, @"content", r7, &local_0x48);
    r9 = hook_or_fn_0x1a6620(0, @"messageType", 0x8011e0, &local_0x48);
    r10 = hook_or_fn_0x1a6620(0, @"type", 0x8011e0, &local_0x48);
    r11 = [(id)arg1 length];
    if (!r11) goto label_0x1a6820;
    r12 = hook_or_fn_0x1a6620(0, @"belongingConversationIdentifier", arg1, &local_0x48);
    r13 = hook_or_fn_0x1a6620(0, @"conversationID", arg1, &local_0x48);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1a6850;
    return 0;

label_0x1a6850: ;

label_0x1a6854: ;
    r14 = __Unwind_Resume();

label_0x1a6734: ;
label_0x1a6740: ;
label_0x1a6758: ;
label_0x1a6778: ;
label_0x1a6820: ;
label_0x1a6824: ;
    return (DYVal)DYVal();
}

// [0x1a6858..0x1a6a00] // Refs: NSCharacterSet, NSError, NSNull, NSString
DYVal hook_or_fn_0x1a6858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg0) goto label_0x1a6880;
    r1 = [NSError class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a6888;

label_0x1a6880: ;
    goto label_0x1a69f0;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1a68ec;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)arg0 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (r7 < 4) goto label_0x1a694c;
    r8 = [(id)r6 isEqualToString:@"0"];
    if ((r8 & 1)) goto label_0x1a694c;
    r9 = [(id)r6 isEqualToString:@"(null)"];
    goto label_0x1a69ec;

label_0x1a68ec: ;
    r10 = hook_or_fn_0x1a2a24(arg0, @"error");
    if (!r10) goto label_0x1a6920;
    r11 = [NSNull class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x1a694c;

label_0x1a6920: ;
    r13 = hook_or_fn_0x1a2a24(arg0, @"identifier");
    if (!r13) goto label_0x1a6954;
    goto label_0x1a699c;

label_0x1a694c: ;
    goto label_0x1a69ec;

label_0x1a6954: ;
    r14 = hook_or_fn_0x1a2a24(arg0, @"messageID");
    if (!r14) goto label_0x1a6980;
    goto label_0x1a699c;

label_0x1a6980: ;
    r15 = hook_or_fn_0x1a2a24(arg0, @"clientMessageID");

label_0x1a699c: ;
    r16 = hook_or_fn_0x1a2a8c(r15);
    if (!1) goto label_0x1a69b8;

label_0x1a69b8: ;
    if (0) goto label_0x1a69c0;
    r17 = [(id)r16 length];
    if (r17 < 4) goto label_0x1a69e4;
    r18 = [(id)r16 isEqualToString:@"0"];
    goto label_0x1a69e8;

label_0x1a69e4: ;
    return 0;

label_0x1a6888: ;
label_0x1a69c0: ;
label_0x1a69e8: ;
label_0x1a69ec: ;
label_0x1a69f0: ;
    return (DYVal)DYVal();
}

// [0x1a6a00..0x1a6b00] // Refs: NSDate, NSDateFormatter, NSString
DYVal hook_or_fn_0x1a6a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1a6adc;
    if (g_data_0x88d518 != -1) goto label_0x1a6ae8;
    r2 = [[NSDateFormatter alloc] init];
    r3 = [(id)r2 setDateFormat:@"HH:mm:ss"];
    r4 = [NSDate date];
    r5 = [(id)r2 stringFromDate:r4];
    r6 = [NSString stringWithFormat:@"[%@] %@"];
    r7 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bf9c, v30, @"[%@] %@", arg3);
    r8 = [(id)g_data_0x88d4e0 insertObject:r6 atIndex:0];

label_0x1a6aac: ;
    r9 = [(id)g_data_0x88d4e0 count];
    if (r9 < 19) goto label_0x1a6ac8;
    r10 = [(id)g_data_0x88d4e0 removeLastObject];
    goto label_0x1a6aac;

label_0x1a6ac8: ;
    r11 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bf9c);

label_0x1a6adc: ;
    return arg0;

label_0x1a6ae8: ;
    r12 = DY_SDK_CALL(dispatch_once, 0x88d518, __global_block_0x1a79c8);
    goto label_0x1a6a30;

label_0x1a6a30: ;
    return (DYVal)DYVal();
}

// [0x1a6b00..0x1a7298] // Refs: AWEIMShareAndForwardMessageSender, AWEIMShareImpl, AWEIMShareModel, AWEIMUser
DYVal hook_or_fn_0x1a6b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x48, local_0xd0;
    DYVal stack_chk_guard, v0, v21, v29, v8, w1;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMShareAndForwardMessageSender")) goto label_0x1a6d18;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMShareModel")) goto label_0x1a6d24;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMUser")) goto label_0x1a6d44;
    r1 = [[DY_SDK_CALL(NSClassFromString, @"AWEIMUser") alloc] init];
    if (!r1) goto label_0x1a6d48;
    r2 = [(id)v21 uid];
    r3 = hook_or_fn_0x1a6620(r1, @"uid", r2, arg3);
    r4 = [(id)v21 uid];
    r5 = hook_or_fn_0x1a6620(r1, @"userID", r4, arg3);
    r6 = [(id)v21 secUid];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x1a6c2c;
    r8 = [(id)v21 secUid];
    r9 = hook_or_fn_0x1a6620(r1, @"secUserID", r8, arg3);
    r10 = [(id)v21 secUid];
    r11 = hook_or_fn_0x1a6620(r1, @"secUid", r10, arg3);

label_0x1a6c2c: ;
    r12 = [(id)v21 nickname];
    r13 = hook_or_fn_0x1a6620(r1, @"nickname", r12);
    r14 = hook_or_fn_0x1a6620(r1, @"followStatus", @(9007199261256542));
    r15 = [@[@"initWithIMUser:", @"initWithUser:"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf8) count:16];
    if (!r15) goto label_0x1a6d10;

label_0x1a6c98: ;
    if ((*v8) == (*v8)) goto label_0x1a6ca8;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"initWithIMUser:", @"initWithUser:"]);
    r17 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r18 = [DY_SDK_CALL(NSClassFromString, @"AWEIMShareModel") instancesRespondToSelector:r17];
    if (!r18) goto label_0x1a6ce0;
    r19 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWEIMShareModel") alloc], r17, r1);
    if (r19) goto label_0x1a6d2c;
    if ((0 + 1) < r15) goto label_0x1a6c9c;
    goto label_0x1a6d00;
    if (r17 != 1) goto label_0x1a7290;
    r20 = DY_SDK_CALL(objc_begin_catch, [DY_SDK_CALL(NSClassFromString, @"AWEIMShareModel") alloc], r17, r1);
    r21 = DY_SDK_CALL(objc_end_catch, r20, r17, r1);
    goto label_0x1a6ce0;
    r22 = [@[@"initWithIMUser:", @"initWithUser:"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf8) count:16];
    if (r22) goto label_0x1a6c98;

label_0x1a6d10: ;
    goto label_0x1a6d4c;

label_0x1a6d18: ;

label_0x1a6d1c: ;
    goto label_0x1a6e9c;

label_0x1a6d24: ;
    goto label_0x1a6e6c;

label_0x1a6d2c: ;
    goto label_0x1a6d58;
    if (w1 != 1) goto label_0x1a7290;
    r23 = DY_SDK_CALL(objc_begin_catch, v0);
    r24 = DY_SDK_CALL(objc_end_catch, r23);

label_0x1a6d44: ;

label_0x1a6d48: ;
    r25 = [[DY_SDK_CALL(NSClassFromString, @"AWEIMShareModel") alloc] init];
    if (!r25) goto label_0x1a6e68;

label_0x1a6d58: ;
    r26 = [(id)v21 nickname];
    r27 = hook_or_fn_0x1a6620(r25, @"name", r26);
    r28 = [(id)v21 uid];
    r29 = hook_or_fn_0x1a6620(r25, @"toUserID", r28);
    r30 = [(id)v21 uid];
    r31 = hook_or_fn_0x1a6620(r25, @"toUid", r30);
    r32 = [(id)v21 secUid];
    r33 = [(id)r32 length];
    if (((r33 == 0) & 1)) goto label_0x1a6e18;
    r34 = [(id)v21 secUid];
    r35 = hook_or_fn_0x1a6620(r25, @"secUserID", r34);
    r36 = [0 length];
    if (!r36) goto label_0x1a6e3c;
    r37 = hook_or_fn_0x1a6620(r25, @"toSessionID", 0);
    r38 = hook_or_fn_0x1a6620(r25, @"conversationID", 0);

label_0x1a6e3c: ;
    r39 = hook_or_fn_0x1a6620(r25, @"type", 0x801210);
    if ((1 & 1)) goto label_0x1a6e68;
    r40 = hook_or_fn_0x1a6620(r25, @"toUser", 0);
    r41 = hook_or_fn_0x1a6560(DY_SDK_CALL(NSClassFromString, @"AWEIMShareAndForwardMessageSender"), @"toUser", 0);
    if (r41) goto label_0x1a6e9c;
    r42 = [[DY_SDK_CALL(NSClassFromString, @"AWEIMShareAndForwardMessageSender") alloc] init];

label_0x1a6e9c: ;
    r43 = DY_SDK_CALL(NSSelectorFromString, @"sendMessageToShareList:text:shareImpl:createGroup:completion:");
    if (!r42) goto label_0x1a6ecc;
    r44 = [(id)r42 class];
    r45 = DY_SDK_CALL(class_getInstanceMethod, r44, r43);
    if (r42) goto label_0x1a6ed4;
    goto label_0x1a70f8;

label_0x1a6ecc: ;
    if (!v8) goto label_0x1a70f8;

label_0x1a6ed4: ;
    if (!r25) goto label_0x1a70f8;
    if (!v0) goto label_0x1a70f8;
    r46 = DY_SDK_CALL(method_getNumberOfArguments);
    if (r46 != 7) goto label_0x1a70f8;
    if (DY_SDK_CALL(NSClassFromString, @"AWEIMShareImpl")) goto label_0x1a6f08;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEShareImpl")) goto label_0x1a7094;

label_0x1a6f08: ;
    r47 = hook_or_fn_0x1a6560();

label_0x1a6f18: ;
    r48 = [NSArray arrayWithObjects:(v29 - 0x100) count:1];
    r49 = objc_msgSend(r42, r43, r48);
    r50 = DY_SDK_CALL(dispatch_time, 0, 0xee6b2800, r48, arg0[0x30]);
    r51 = DY_SDK_CALL(dispatch_after, r50, dispatch_main_q, &local_0x48, arg0[0x30]);
    r52 = __Block_object_dispose((v29 - 0xf8), 8, &local_0x48, arg0[0x30]);
    goto label_0x1a725c;

label_0x1a7094: ;
    goto label_0x1a6f18;
    if (w1 != 1) goto label_0x1a7290;
    r53 = DY_SDK_CALL(objc_begin_catch, v0);
    r54 = DY_SDK_CALL(objc_end_catch, r53);
    goto label_0x1a6d1c;
    if (w1 != 1) goto label_0x1a7290;
    r55 = DY_SDK_CALL(objc_begin_catch, r54);
    r56 = DY_SDK_CALL(objc_end_catch, r55);
    goto label_0x1a6e68;
    if (w1 != 1) goto label_0x1a7280;
    r57 = DY_SDK_CALL(objc_begin_catch, r56);
    r58 = DY_SDK_CALL(objc_end_catch, r57);
    r59 = __Block_object_dispose((v29 - 0xf8), 8);
    if (!arg0[0x38]) goto label_0x1a7120;
    r60 = [arg0[0x38] class];
    r61 = DY_SDK_CALL(NSStringFromClass, r60, 8);
    goto label_0x1a7128;

label_0x1a7120: ;

label_0x1a7128: ;
    if (!v8[0x40]) goto label_0x1a7150;
    r62 = [v8[0x40] class];
    r63 = DY_SDK_CALL(NSStringFromClass, r62);
    goto label_0x1a7154;

label_0x1a7150: ;

label_0x1a7154: ;
    r64 = [arg0[0x58] count];
    if (!r64) goto label_0x1a71a8;
    r65 = [arg0[0x58] componentsJoinedByString:@";"];
    goto label_0x1a71b0;

label_0x1a71a8: ;

label_0x1a71b0: ;
    r66 = [NSString stringWithFormat:@"未命中真实IM通道(root=%@,timx=%@,aweConv=%@,ctrl=%@ %@)"];
    if (((r64 == 0) & 1)) goto label_0x1a71e8;

label_0x1a71e8: ;
    if (!v8[0x40]) goto label_0x1a71f0;

label_0x1a71f0: ;
    if (!arg0[0x38]) goto label_0x1a71f8;
    r67 = [arg0[0x20] nickname];
    r68 = [NSString stringWithFormat:@"❌ %@ -> %@"];
    r69 = hook_or_fn_0x1a6a00(r68, @"❌ %@ -> %@");
    if (!arg0[0x60]) goto label_0x1a725c;
    r70 = (arg0[0x60][0x10])(arg0[0x60], 0, r66);
    if ((*stack_chk_guard) != arg0[0x60][0x10]) goto label_0x1a727c;
    return 0;

label_0x1a727c: ;

label_0x1a7280: ;
    r71 = __Block_object_dispose((v29 - 0xf8), 8);
    goto label_0x1a7290;

label_0x1a7290: ;
    r72 = __Unwind_Resume(r71);

label_0x1a6c9c: ;
label_0x1a6ca8: ;
label_0x1a6ce0: ;
label_0x1a6d00: ;
label_0x1a6d4c: ;
label_0x1a6e18: ;
label_0x1a6e68: ;
label_0x1a6e6c: ;
label_0x1a70f8: ;
label_0x1a71f8: ;
label_0x1a725c: ;
    return (DYVal)DYVal();
}

// [0x1a7298..0x1a733c]
DYVal hook_or_fn_0x1a7298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x18;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x18, arg2, arg3);
    return arg1;
}

// [0x1a733c..0x1a73a0] // Refs: NSString
DYVal hook_or_fn_0x1a733c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v20, v8;
    if (!(arg0[0x38][0x8][0x18] & 1)) goto label_0x1a7350;
    return arg0;

label_0x1a7350: ;
    *(v8 + 0x18) = 1;
    r1 = [NSString stringWithFormat:@"%@.async超时"];
    r2 = [(id)v20 addObject:r1];
    return (v0[0x30][0x10])(v0[0x30], v0[0x30][0x10], r1);
}

// [0x1a73a0..0x1a73c4]
DYVal hook_or_fn_0x1a73a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x1a73c4..0x1a73f0]
DYVal hook_or_fn_0x1a73c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
}

// [0x1a73f0..0x1a7424]
DYVal hook_or_fn_0x1a73f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x48], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1a7424..0x1a7564] // Refs: NSError, NSString
DYVal hook_or_fn_0x1a7424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!(arg0[0x50][0x8][0x18] & 1)) goto label_0x1a7450;
    return arg0;
    *(arg0[0x50][0x8] + 0x18) = 1;
    if (!arg0[0x20]) goto label_0x1a750c;
    r1 = [NSError class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x1a7510;
    r3 = hook_or_fn_0x1a2a24(arg0[0x20], @"error", arg2, arg3);
    if (r3) goto label_0x1a7510;
    r4 = [NSString stringWithFormat:@"%@.asyncSendMessage:(%@)"];
    r5 = [arg0[0x30] nickname];
    r6 = [NSString stringWithFormat:@"✅ %@ -> %@"];
    r7 = hook_or_fn_0x1a6a00(r6, @"error", @"✅ %@ -> %@", arg3);
    if (!arg0[0x40]) goto label_0x1a7500;
    return (arg0[0x40][0x10])(arg0[0x40], 1, r4, arg3);

label_0x1a7500: ;
    return r4;

label_0x1a750c: ;

label_0x1a7510: ;
    r8 = [NSString stringWithFormat:@"%@.async失败(%@)"];
    r9 = [arg0[0x38] addObject:r8];
    return (arg0[0x48][0x10])(arg0[0x48], arg0[0x48][0x10], r8);

label_0x1a7450: ;
    return (DYVal)DYVal();
}

// [0x1a7564..0x1a7594]
DYVal hook_or_fn_0x1a7564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    return __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
}

// [0x1a7594..0x1a75cc]
DYVal hook_or_fn_0x1a7594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x50], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1a75cc..0x1a760c]
DYVal hook_or_fn_0x1a75cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x60), arg1[0x60], 7, arg3);
}

// [0x1a760c..0x1a764c]
DYVal hook_or_fn_0x1a760c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x1a764c..0x1a76c0]
DYVal hook_or_fn_0x1a764c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x1a76c0..0x1a77b0] // Refs: NSString
DYVal hook_or_fn_0x1a76c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v8;
    if (!(arg0[0x48][0x8][0x18] & 1)) goto label_0x1a76d4;
    return arg0;

label_0x1a76d4: ;
    *(v8 + 0x18) = 1;
    r1 = [NSString stringWithFormat:@"ShareSender超时未回调(root=%@,timx=%@,ctrl=%@)"];
    r2 = [v0[0x38] nickname];
    r3 = [NSString stringWithFormat:@"❌ %@ -> %@"];
    r4 = hook_or_fn_0x1a6a00(r3, @"❌ %@ -> %@");
    if (!v0[0x40]) goto label_0x1a779c;
    r5 = (v0[0x40][0x10])(v0[0x40], 0, r1);

label_0x1a779c: ;
    return r1;
}

// [0x1a77b0..0x1a77dc]
DYVal hook_or_fn_0x1a77b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
}

// [0x1a77dc..0x1a77fc]
DYVal hook_or_fn_0x1a77dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
}

// [0x1a77fc..0x1a79c8] // Refs: NSError, NSString
DYVal hook_or_fn_0x1a77fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, v8;
    if (!(arg0[0x38][0x8][0x18] & 1)) goto label_0x1a7810;
    return arg0;

label_0x1a7810: ;
    *(v8 + 0x18) = 1;
    if (!v0[0x20]) goto label_0x1a784c;
    r1 = [NSError class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, v0[0x20], r1);
    if (!(r2 & 1)) goto label_0x1a790c;

label_0x1a784c: ;
    r3 = [NSError class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v0[0x20], r3);
    if (!(r4 & 1)) goto label_0x1a7884;
    r5 = [v0[0x20] localizedDescription];
    goto label_0x1a788c;

label_0x1a7884: ;

label_0x1a788c: ;
    r6 = [NSString stringWithFormat:@"ShareSender未发出(%@)"];
    r7 = [v0[0x28] nickname];
    r8 = [NSString stringWithFormat:@"❌ %@ -> %@"];
    r9 = hook_or_fn_0x1a6a00(r8, @"❌ %@ -> %@");
    if (!v0[0x30]) goto label_0x1a78fc;
    return (v0[0x30][0x10])(v0[0x30], 0, r6);

label_0x1a7900: ;
    return @"回调返回失败/空";

label_0x1a790c: ;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, @"回调返回失败/空", @selector(boolValue));
    if (!(r10 & 1)) goto label_0x1a793c;
    r11 = [r8[0xb88] class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, v0[0x20], r11);
    if ((r12 & 1)) goto label_0x1a793c;
    r13 = [v0[0x20] boolValue];
    if (!(r13 & 1)) goto label_0x1a79c0;

label_0x1a793c: ;
    r14 = [v0[0x20] class];
    r15 = DY_SDK_CALL(NSStringFromClass, r14);
    r16 = [r8[0xb88] stringWithFormat:@"ShareSender(%@)"];
    r17 = [v0[0x28] nickname];
    r18 = [r8[0xb88] stringWithFormat:@"✅ %@ -> %@"];
    r19 = hook_or_fn_0x1a6a00(r18, @"✅ %@ -> %@");
    if (!v0[0x30]) goto label_0x1a7900;
    return (v0[0x30][0x10])(v0[0x30], 1, r16);
    goto label_0x1a7900;

label_0x1a79c0: ;
    goto label_0x1a784c;

label_0x1a78fc: ;
    return (DYVal)DYVal();
}

// [0x1a79c8..0x1a7a18] // GlobalBlock struct @ 0x73fbc0 | Refs: NSMutableArray
DYVal __global_block_invoke_0x1a79c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSMutableArray array];
    g_data_0x88d4d8 = r1;
    r2 = [NSMutableArray array];
    g_data_0x88d4e0 = r2;
    return g_data_0x88d4e0;
}

// [0x1a7a18..0x1a7e78] // Keys: dai_v104_spark_sent_ledger | Refs: DAIConfig, DAITheme, NSDate, NSDateFormatter
DYVal hook_or_fn_0x1a7a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x40;
    DYVal v0, v22;
    r1 = [DAIConfig shared];
    if (!(arg0[0x50] & 1)) goto label_0x1a7a60;
    if (!(arg0[0x51] & 1)) goto label_0x1a7b58;
    goto label_0x1a7a94;

label_0x1a7a60: ;
    r2 = [(id)r1 autoSparkHideAllToast];
    if (!(r2 & 1)) goto label_0x1a7a80;
    if (arg0[0x51] != 1) goto label_0x1a7dc4;
    goto label_0x1a7a94;

label_0x1a7a80: ;
    r3 = [(id)r1 autoSparkShowToast];
    if (!(arg0[0x51] & 1)) goto label_0x1a7b54;

label_0x1a7a94: ;
    if ((arg0[0x50] & 1)) goto label_0x1a7d40;
    r4 = [(id)v0 uid];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x1a7d34;
    r6 = [(id)v22 length];
    r7 = hook_or_fn_0x1a268c(((r6 == 0) ? @"default" : v22));
    r8 = [NSString stringWithFormat:@"%@|%@"];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 dictionaryForKey:@"dai_v104_spark_sent_ledger"];
    r11 = [(id)r10 mutableCopy];
    if (!r11) goto label_0x1a7ba0;
    goto label_0x1a7bb4;

label_0x1a7b54: ;
    if (!r3) goto label_0x1a7dc4;
    r12 = [arg0[0x28] displayTitle];
    r13 = [NSString stringWithFormat:@"⚠️ 向「%@」发送失败（点自检查看）"];
    r14 = [DAITheme coralDanger];
    goto label_0x1a7db0;

label_0x1a7ba0: ;
    r15 = [r13[0xcf8] dictionary];
    r16 = [(id)r15 count];
    if (r16 < 15) goto label_0x1a7c5c;
    r17 = [(id)r15 allKeys];
    r18 = [(id)r17 sortedArrayUsingSelector:@selector(compare:)];
    r19 = [(id)r18 count];
    if (r19 < 11) goto label_0x1a7c58;
    r20 = [(id)r15 count];
    if (r20 < 11) goto label_0x1a7c58;
    r21 = [(id)r18 firstObject];
    r22 = [(id)r21 isEqualToString:r8];
    if ((r22 & 1)) goto label_0x1a7c34;
    r23 = [(id)r15 removeObjectForKey:r21];
    r24 = [(id)r18 count];
    r25 = [(id)r18 subarrayWithRange:1];
    goto label_0x1a7bf4;
    r26 = [(id)r15 objectForKeyedSubscript:r8];
    r27 = [NSDictionary class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27, r8, (r24 - 1));
    if (!(r28 & 1)) goto label_0x1a7c98;
    r29 = [(id)r15 objectForKeyedSubscript:r8];
    r30 = [(id)r29 mutableCopy];
    goto label_0x1a7cac;

label_0x1a7c98: ;
    r31 = [r13[0xcf8] dictionary];
    r32 = [[NSDateFormatter alloc] init];
    r33 = [(id)r32 setDateFormat:@"HH:mm"];
    r34 = [NSDate date];
    r35 = [(id)r32 stringFromDate:r34];
    r36 = [(id)r31 setObject:r35 forKeyedSubscript:r4];
    r37 = [(id)r15 setObject:r31 forKeyedSubscript:r8];
    r38 = [(id)r9 setObject:r15 forKey:@"dai_v104_spark_sent_ledger"];
    r39 = [(id)r9 synchronize];

label_0x1a7d40: ;
    if (!r12) goto label_0x1a7dc4;
    r40 = [arg0[0x28] displayTitle];
    r41 = [NSString stringWithFormat:@"%@ → %@"];
    r42 = [DAITheme emeraldAccent];
    r43 = hook_or_fn_0x1a439c(r41, r42, @"%@ → %@");

label_0x1a7dc4: ;
    if (!(arg0[0x50] & 1)) goto label_0x1a7dd8;
    goto label_0x1a7e04;

label_0x1a7dd8: ;
    r44 = DY_SDK_CALL(arc4random_uniform, 50);
    r45 = DY_SDK_CALL(dispatch_time, 0);
    r46 = DY_SDK_CALL(dispatch_after, r45, dispatch_main_q, &local_0x40);
    return r32;

label_0x1a7b58: ;
label_0x1a7bb4: ;
label_0x1a7bf4: ;
label_0x1a7c34: ;
label_0x1a7c58: ;
label_0x1a7c5c: ;
label_0x1a7cac: ;
label_0x1a7d34: ;
label_0x1a7db0: ;
label_0x1a7e04: ;
    return (DYVal)DYVal();
}

// [0x1a7e78..0x1a7e94]
DYVal hook_or_fn_0x1a7e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return hook_or_fn_0x1a44ac(v8, (v9 + 1), arg0[0x48], arg3);
}

// [0x1a7e94..0x1a815c] // Refs: DAITheme, DAIVideoExtractor, DKPromptContent, NSCharacterSet
DYVal hook_or_fn_0x1a7e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v8;
    r1 = [DAIVideoExtractor activeKeyWindow];
    r2 = [(id)r1 windowScene];
    r3 = [DKPromptContent new];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [arg0[0x20] stringByTrimmingCharactersInSet:r4];
    r6 = [@[@"🔥 ", @"🔥", @"✅ ", @"✅", @"⚠️ ", @"⚠️"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x1a7fbc;

label_0x1a7f34: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1a7f44;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"🔥 ", @"🔥", @"✅ ", @"✅", @"⚠️ ", @"⚠️"]);

label_0x1a7f44: ;
    r8 = [(id)r5 hasPrefix:v8[0]];
    if (r8) goto label_0x1a7f70;
    if ((0 + 1) < r6) goto label_0x1a7f38;
    r9 = [@[@"🔥 ", @"🔥", @"✅ ", @"✅", @"⚠️ ", @"⚠️"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x1a7f34;
    goto label_0x1a7fb8;
    r10 = [v8[0] length];
    r11 = [(id)r5 substringFromIndex:r10];
    r12 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r13 = [(id)r11 stringByTrimmingCharactersInSet:r12];

label_0x1a7fb8: ;
    r14 = [(id)r13 length];
    if (r14) goto label_0x1a7fcc;
    r15 = [(id)r3 setTitle:arg0[0x20]];
    r16 = [arg0[0x20] containsString:@"失败"];
    if ((r16 & 1)) goto label_0x1a8048;
    r17 = [arg0[0x20] containsString:@"异常"];
    if ((r17 & 1)) goto label_0x1a8048;
    r18 = [arg0[0x20] containsString:@"未查到"];
    if ((r18 & 1)) goto label_0x1a8048;
    r19 = [arg0[0x20] containsString:@"无法"];
    if ((r19 & 1)) goto label_0x1a8048;
    if (!arg0[0x28]) goto label_0x1a808c;
    r20 = [DAITheme coralDanger];
    r21 = [arg0[0x28] isEqual:r20];
    if (!(r21 & 1)) goto label_0x1a808c;

label_0x1a8048: ;

label_0x1a804c: ;
    r22 = [(id)r3 setTone:v2];
    r23 = hook_or_fn_0x02e570(r3, r2, @"dyins.autospark");
    if ((*stack_chk_guard) != v8) goto label_0x1a8158;
    return r1;

label_0x1a808c: ;
    r24 = [arg0[0x20] containsString:@"成功"];
    if ((r24 & 1)) goto label_0x1a80ec;
    r25 = [arg0[0x20] containsString:@"完毕"];
    if ((r25 & 1)) goto label_0x1a80ec;
    r26 = [arg0[0x20] containsString:@"已添加"];
    if ((r26 & 1)) goto label_0x1a80ec;
    if (!arg0[0x28]) goto label_0x1a80f4;
    r27 = [DAITheme emeraldAccent];
    r28 = [arg0[0x28] isEqual:r27];
    if (!(r28 & 1)) goto label_0x1a80f4;

label_0x1a80ec: ;
    goto label_0x1a804c;

label_0x1a80f4: ;
    r29 = [arg0[0x20] containsString:@"请先"];
    if ((r29 & 1)) goto label_0x1a811c;
    r30 = [arg0[0x20] containsString:@"⚠"];
    if (!(r30 & 1)) goto label_0x1a8124;

label_0x1a811c: ;
    goto label_0x1a804c;

label_0x1a8124: ;
    r31 = [arg0[0x20] containsString:@"开始向"];
    if (!(r31 & 1)) goto label_0x1a8140;
    goto label_0x1a804c;

label_0x1a8140: ;
    r32 = [arg0[0x20] containsString:@"正在发送"];
    goto label_0x1a804c;

label_0x1a8158: ;

label_0x1a7f38: ;
label_0x1a7f70: ;
label_0x1a7fbc: ;
label_0x1a7fcc: ;
    return (DYVal)DYVal();
}

// [0x1a815c..0x1a81c0]
DYVal hook_or_fn_0x1a815c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x1a81c0..0x1a8498] // Refs: DAITheme, NSArray, NSDictionary
DYVal hook_or_fn_0x1a81c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a81f4;
    goto label_0x1a81f8;

label_0x1a81f4: ;
    r3 = [0 objectForKeyedSubscript:@"user_list"];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"user_list");
    if (!(r5 & 1)) goto label_0x1a8238;
    r6 = [0 objectForKeyedSubscript:@"user_list"];
    goto label_0x1a823c;

label_0x1a8238: ;
    r7 = [0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r7) goto label_0x1a8450;

label_0x1a8274: ;
    if ((*v8) == (*v8)) goto label_0x1a8288;
    r8 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x1a8288: ;
    r9 = [v8[0] objectForKeyedSubscript:@"user_info"];
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"user_info");
    if (!(r11 & 1)) goto label_0x1a82c8;
    r12 = [v8[0] objectForKeyedSubscript:@"user_info"];
    goto label_0x1a82cc;
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"user_info");
    if (!(r14 & 1)) goto label_0x1a83ec;
    r15 = [(id)r12 objectForKeyedSubscript:@"unique_id"];
    r16 = hook_or_fn_0x1a2a8c(r15, r13, @"unique_id");
    r17 = [(id)r12 objectForKeyedSubscript:@"short_id"];
    r18 = hook_or_fn_0x1a2a8c(r17, r13, @"short_id");
    r19 = [(id)r12 objectForKeyedSubscript:@"uid"];
    r20 = hook_or_fn_0x1a2a8c(r19, r13, @"uid");
    r21 = [(id)r16 lowercaseString];
    r22 = [arg0[0x28] lowercaseString];
    r23 = [(id)r21 isEqualToString:r22];
    if ((r23 & 1)) goto label_0x1a840c;
    r24 = [(id)r18 isEqualToString:arg0[0x28]];
    if ((r24 & 1)) goto label_0x1a840c;
    r25 = [(id)r20 isEqualToString:arg0[0x28]];
    if ((r25 & 1)) goto label_0x1a8414;
    if (0) goto label_0x1a83cc;
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x1a827c;
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r26) goto label_0x1a8274;
    goto label_0x1a842c;
    if (!r12) goto label_0x1a8454;
    r27 = (arg0[0x30][0x10])(arg0[0x30], r12, &local_0x30, &local_0x70);
    goto label_0x1a8478;
    r28 = [DAITheme coralDanger];
    r29 = hook_or_fn_0x1a439c(@"未查到该抖音号/UID，请核对后重试", r28, &local_0x30, &local_0x70);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1a8494;
    return 0;

label_0x1a8494: ;

label_0x1a81f8: ;
label_0x1a823c: ;
label_0x1a827c: ;
label_0x1a82c8: ;
label_0x1a82cc: ;
label_0x1a83cc: ;
label_0x1a83ec: ;
label_0x1a840c: ;
label_0x1a8414: ;
label_0x1a842c: ;
label_0x1a8450: ;
label_0x1a8454: ;
label_0x1a8478: ;
    return (DYVal)DYVal();
}

// [0x1a8498..0x1a85fc] // Refs: DAITheme, NSDictionary, NSString
DYVal hook_or_fn_0x1a8498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    if (!*(arg0 + 0x20)) goto label_0x1a85ec;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1a85ec;
    r3 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r4 = hook_or_fn_0x1a2a8c(r3, r1, @"uid", arg3);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x1a85e8;
    r6 = [(id)*(arg0 + 0x20) selectedUIDs];
    r7 = [(id)r6 addObject:r4];
    r8 = [(id)*(arg0 + 0x20) ingestUserDict:arg1 forceMutual:1];
    r9 = [(id)*(arg0 + 0x20) friendByUID];
    r10 = [(id)r9 objectForKeyedSubscript:r4];
    if (!r10) goto label_0x1a8548;
    r11 = [(id)r10 setSelected:1];

label_0x1a8548: ;
    r12 = [(id)*(arg0 + 0x20) persistSelection];
    r13 = [(id)*(arg0 + 0x20) rebuildFilteredList];
    r14 = [(id)*(arg0 + 0x20) refreshBottomBar];
    r15 = [(id)*(arg0 + 0x20) tableView];
    r16 = [(id)r15 reloadData];
    if (!r10) goto label_0x1a8598;
    r17 = [(id)r10 displayTitle];
    goto label_0x1a859c;

label_0x1a8598: ;

label_0x1a859c: ;
    r18 = [NSString stringWithFormat:@"✅ 已添加并勾选：%@"];
    r19 = [DAITheme emeraldAccent];
    r20 = hook_or_fn_0x1a439c(r18, r19, @"✅ 已添加并勾选：%@");
    if (!r10) goto label_0x1a85e4;
    return arg1;

label_0x1a85e4: ;
label_0x1a85e8: ;
label_0x1a85ec: ;
    return (DYVal)DYVal();
}

// [0x1a85fc..0x1a8674]
DYVal hook_or_fn_0x1a85fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x1a8674..0x1a8738] // Refs: NSDictionary
DYVal hook_or_fn_0x1a8674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a86c0;
    r3 = [arg0[0x20] objectForKeyedSubscript:@"user"];
    goto label_0x1a86c4;

label_0x1a86c0: ;

label_0x1a86c4: ;
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x1a8718;
    r6 = [0 objectForKeyedSubscript:@"uid"];
    r7 = hook_or_fn_0x1a2a8c(r6, r4, @"uid");
    r8 = [(id)r7 length];
    if (!r8) goto label_0x1a8718;
    return (arg0[0x30][0x10])(arg0[0x30], 0, @"uid");
    goto label_0x1a872c;
    r9 = [(id)*(arg0 + 0x38) searchAndAddManualFriendByKeyword:@"uid" applyBlock:v3];

label_0x1a872c: ;
    return 0;

label_0x1a8718: ;
    return (DYVal)DYVal();
}

// [0x1a8738..0x1a87d8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1a8738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [((r3 == 0) ? @"" : r3) stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x1a87cc;
    r7 = [arg0[0x28] lookupAndAddManualFriend:r5];

label_0x1a87cc: ;
    return r5;
}

// [0x1a87d8..0x1a8804] // GlobalBlock struct @ 0x73f770
DYVal __global_block_invoke_0x1a87d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 setPlaceholder:@"输入抖音号或数字 UID"];
    r2 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x1a8804..0x1a88d8] // Refs: DAITheme
DYVal hook_or_fn_0x1a8804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [arg0[0x20] searchCardView];
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setBorderWidth:0.6];
    r4 = [DAITheme cardBorder];
    r5 = [(id)r4 CGColor];
    r6 = [arg0[0x20] searchCardView];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 setBorderColor:r5];
    r9 = [arg0[0x20] searchCardView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setShadowOpacity:r5];
    return r9;
}

// [0x1a88d8..0x1a89bc] // Refs: DAITheme
DYVal hook_or_fn_0x1a88d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [arg0[0x20] searchCardView];
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setBorderWidth:1];
    r4 = [DAITheme primaryText];
    r5 = [(id)r4 colorWithAlphaComponent:arg2];
    r6 = [(id)r5 CGColor];
    r7 = [arg0[0x20] searchCardView];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 setBorderColor:r6];
    r10 = [arg0[0x20] searchCardView];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setShadowOpacity:r6];
    return r10;
}

// [0x1a89bc..0x1a8af0] // Keys: dai_v104_spark_targets_by_uid | Refs: DAISparkFriend, NSArray, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x1a89bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 dictionaryForKey:@"dai_v104_spark_targets_by_uid"];
    r4 = [(id)r3 objectForKeyedSubscript:((r1 == 0) ? @"default" : arg0)];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, ((r1 == 0) ? @"default" : arg0), arg3);
    if (!(r6 & 1)) goto label_0x1a8a48;
    r7 = [(id)r3 objectForKeyedSubscript:((r1 == 0) ? @"default" : arg0)];
    goto label_0x1a8a4c;
    r8 = [NSMutableArray array];
    r9 = [NSArray0__struct countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r9) goto label_0x1a8ac4;

label_0x1a8a7c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1a8a8c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);
    r11 = [DAISparkFriend fromDictionary:(*v8)[0]];
    if (!r11) goto label_0x1a8aac;
    r12 = [(id)r8 addObject:r11];
    if ((0 + 1) < r9) goto label_0x1a8a80;
    r13 = [NSArray0__struct countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r13) goto label_0x1a8a7c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1a8aec;
    return r8;

label_0x1a8aec: ;

label_0x1a8a48: ;
label_0x1a8a4c: ;
label_0x1a8a80: ;
label_0x1a8a8c: ;
label_0x1a8aac: ;
label_0x1a8ac4: ;
    return (DYVal)DYVal();
}

// [0x1a95b0..0x1a95dc]
DYVal hook_or_fn_0x1a95b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] tableView];
    r2 = [(id)r1 reloadData];
    return r1;
}

#pragma mark - @implementation DAIAutoSparkStatusVC

@implementation DAIAutoSparkStatusVC

// [0x1a8af0..0x1a8ffc]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal stack_chk_guard, v29;
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [DAITheme makeTopBarPillButtonWithTitle:@"重置今日" target:self action:@selector(resetToday)];
    r6 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    r7 = [DAITheme buildDYinsTopBarForViewController:self title:@"今日发送进度" rightButtons:r6];
    r8 = [self view];
    r9 = [(id)r8 addSubview:r7];
    r10 = [[UITableView alloc] initWithFrame:2 style:@"今日发送进度"];
    r11 = [self setTableView:r10];
    r12 = [self tableView];
    r13 = [(id)r12 setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [self tableView];
    r15 = [(id)r14 setDataSource:self];
    r16 = [self tableView];
    r17 = [(id)r16 setDelegate:self];
    r18 = [self tableView];
    r19 = [DAITheme applyAmberStyleToTableView:r18];
    r20 = [self view];
    r21 = [self tableView];
    r22 = [(id)r20 addSubview:r21];
    r23 = [(id)r7 topAnchor];
    r24 = [self view];
    r25 = [(id)r24 topAnchor];
    r26 = [(id)r23 constraintEqualToAnchor:r25];
    r27 = [(id)r7 leadingAnchor];
    r28 = [self view];
    r29 = [(id)r28 leadingAnchor];
    r30 = [(id)r27 constraintEqualToAnchor:r29];
    r31 = [(id)r7 trailingAnchor];
    r32 = [self view];
    r33 = [(id)r32 trailingAnchor];
    r34 = [(id)r31 constraintEqualToAnchor:r33];
    r35 = [(id)r7 bottomAnchor];
    r36 = [self view];
    r37 = [(id)r36 safeAreaLayoutGuide];
    r38 = [(id)r37 topAnchor];
    r39 = [(id)r35 constraintEqualToAnchor:r38 constant:@"今日发送进度"];
    r40 = [self tableView];
    r41 = [(id)r40 topAnchor];
    r42 = [(id)r7 bottomAnchor];
    r43 = [(id)r41 constraintEqualToAnchor:r42];
    r44 = [self tableView];
    r45 = [(id)r44 leadingAnchor];
    r46 = [self view];
    r47 = [(id)r46 leadingAnchor];
    r48 = [(id)r45 constraintEqualToAnchor:r47];
    r49 = [self tableView];
    r50 = [(id)r49 trailingAnchor];
    r51 = [self view];
    r52 = [(id)r51 trailingAnchor];
    r53 = [(id)r50 constraintEqualToAnchor:r52];
    r54 = [self tableView];
    r55 = [(id)r54 bottomAnchor];
    r56 = [self view];
    r57 = [(id)r56 bottomAnchor];
    r58 = [(id)r55 constraintEqualToAnchor:r57];
    r59 = [NSArray arrayWithObjects:(v29 - 0xa8) count:8];
    r60 = [NSLayoutConstraint activateConstraints:r59];
    if ((*stack_chk_guard) != 0x404b000000000000) goto label_0x1a8ff8;
    return;

label_0x1a8ff8: ;
    return;
}

// [0x1a8ffc..0x1a9068]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self tableView];
    r5 = [(id)r4 reloadData];
    return;
}

// [0x1a9068..0x1a91a4] // Keys: dai_v104_spark_sent_ledger
- (void)resetToday {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x1a2440(self, v30);
    r2 = [(id)r1 length];
    r3 = hook_or_fn_0x1a268c(((r2 == 0) ? @"default" : r1), v30);
    r4 = [NSString stringWithFormat:@"%@|%@"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 dictionaryForKey:@"dai_v104_spark_sent_ledger"];
    r7 = [(id)r6 mutableCopy];
    if (!r7) goto label_0x1a9110;
    goto label_0x1a9128;

label_0x1a9110: ;
    r8 = [NSMutableDictionary dictionary];
    r9 = [(id)r8 removeObjectForKey:r4];
    r10 = [(id)r5 setObject:r8 forKey:@"dai_v104_spark_sent_ledger"];
    r11 = [(id)r5 synchronize];
    r12 = [DAITheme primaryText];
    r13 = hook_or_fn_0x1a439c(@"已重置今日火花发送记录", r12, r8, @"dai_v104_spark_sent_ledger");
    r14 = [self tableView];
    r15 = [(id)r14 reloadData];
    return;

label_0x1a9128: ;
    return;
}

// [0x1a91a4..0x1a91a8]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x1a91a8..0x1a9208]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2;
    if (!titleForHeaderInSection) goto label_0x1a91c8;
    goto label_0x1a91fc;

label_0x1a91c8: ;
    r1 = hook_or_fn_0x1a268c();
    r2 = [NSString stringWithFormat:@"今日勾选列表（%@）"];

label_0x1a91fc: ;
    return r2;
}

// [0x1a9208..0x1a925c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    if (numberOfRowsInSection != 1) goto label_0x1a9214;
    return 1;

label_0x1a9214: ;
    r1 = hook_or_fn_0x1a2440();
    r2 = hook_or_fn_0x1a89bc(r1);
    r3 = [(id)r2 count];
    return ((r3 hi 1) ? r3 : (0 + 1));
}

// [0x1a925c..0x1a9500]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v0;
    r1 = [[UITableViewCell alloc] initWithStyle:1 reuseIdentifier:0];
    r2 = [DAITheme styleCell:r1];
    r3 = [cellForRowAtIndexPath section];
    if (r3 != 1) goto label_0x1a932c;
    r4 = [(id)r1 textLabel];
    r5 = [(id)r4 setText:@"立即检测并补发今日未发好友"];
    r6 = [DAITheme primaryText];
    r7 = [(id)r1 textLabel];
    r8 = [(id)r7 setTextColor:r6];
    r9 = [UIFont systemFontOfSize:r6 weight:0];
    r10 = [(id)r1 textLabel];
    r11 = [(id)r10 setFont:r9];
    goto label_0x1a94ec;

label_0x1a932c: ;
    r12 = hook_or_fn_0x1a2440();
    r13 = hook_or_fn_0x1a89bc(r12);
    r14 = [(id)r13 count];
    if (!r14) goto label_0x1a9400;
    r15 = [cellForRowAtIndexPath row];
    r16 = [(id)r13 objectAtIndexedSubscript:r15];
    r17 = hook_or_fn_0x1a2494(r12, r15);
    r18 = [(id)r16 uid];
    r19 = [(id)r17 objectForKeyedSubscript:r18];
    r20 = [(id)r1 setSelectionStyle:0];
    r21 = [(id)r16 nickname];
    r22 = [(id)r1 textLabel];
    r23 = [(id)r22 setText:r21];
    r24 = [(id)r19 length];
    if (!r24) goto label_0x1a945c;
    r25 = [NSString stringWithFormat:@"已发 %@"];
    goto label_0x1a9464;
    r26 = [(id)r1 setSelectionStyle:0];
    r27 = [(id)r1 textLabel];
    r28 = [(id)r27 setText:@"暂未勾选发送对象"];
    r29 = [DAITheme secondaryText];
    r30 = [(id)r1 textLabel];
    r31 = [(id)r30 setTextColor:r29];
    goto label_0x1a94e4;

label_0x1a945c: ;

label_0x1a9464: ;
    r32 = [(id)r1 detailTextLabel];
    r33 = [(id)r32 setText:@"待发送"];
    if (!r24) goto label_0x1a9488;
    r34 = [(id)r19 length];
    if (!r34) goto label_0x1a94a8;
    r35 = [r30[0xd08] emeraldAccent];
    goto label_0x1a94b4;

label_0x1a94a8: ;
    r36 = [(id)v0 secondaryText];
    r37 = [(id)r1 detailTextLabel];
    r38 = [(id)r37 setTextColor:r36];
    return r1;

label_0x1a9400: ;
label_0x1a9488: ;
label_0x1a94b4: ;
label_0x1a94e4: ;
label_0x1a94ec: ;
    return (id)DYVal();
}

// [0x1a9500..0x1a956c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2 != 1) goto label_0x1a9564;
    r3 = [DAIAutoSpark checkAndSendNowForce:1];
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x77359400, 1, 1);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x8, 1);

label_0x1a9564: ;
    return;
}

// [0x1a956c..0x1a9578]
- (id)tableView {
    return self->_tableView;
}

// [0x1a9578..0x1a95a4]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1a95a4..0x1a95b0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
