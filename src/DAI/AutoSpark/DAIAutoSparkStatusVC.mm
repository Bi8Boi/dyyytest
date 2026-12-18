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
    if (!(*DYVal(0x88d4f0))) goto label_0x1a62e4;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1a6558;
    return (*DYVal(0x88d4f0));
    r1 = DYMsg(@[@"IESIMClient", @"TIMXSDKInstance", @"TIMXOSDKInstance", @"AWEIMClient", @"IESIMSDKManager", @"TIMXInstance", @"IESIMConversationDataManager", @"AWEIMManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1a6510;

label_0x1a6318: ;
    if ((*DYVal(v8)) == (*DYVal(r1))) goto label_0x1a6334;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"IESIMClient", @"TIMXSDKInstance", @"TIMXOSDKInstance", @"AWEIMClient", @"IESIMSDKManager", @"TIMXInstance", @"IESIMConversationDataManager", @"AWEIMManager"]);

label_0x1a6334: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1a64e4;
    r3 = DYMsg(@[@"rootObject", @"currentRootObject", @"sharedRootObject", @"defaultRootObject"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r3) goto label_0x1a63d0;

label_0x1a6360: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a6370;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"rootObject", @"currentRootObject", @"sharedRootObject", @"defaultRootObject"]);

label_0x1a6370: ;
    r5 = DYCallSDK(NSSelectorFromString, v8[0]);
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r5);
    if (!(r6 & 1)) goto label_0x1a63a0;
    r7 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r5, v2);
    if (r7) goto label_0x1a62c8;
    if ((0 + 1) < r3) goto label_0x1a6364;
    goto label_0x1a63c0;
    if (r5 != 1) goto label_0x1a655c;
    r8 = DYCallSDK(objc_begin_catch, r7, r5);
    r9 = DYCallSDK(objc_end_catch, r8, r5);
    goto label_0x1a63a0;
    r10 = DYMsg(@[@"rootObject", @"currentRootObject", @"sharedRootObject", @"defaultRootObject"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r10) goto label_0x1a6360;

label_0x1a63d0: ;
    r11 = hook_or_fn_0x1a6560(DYCallSDK(NSClassFromString, v8[0]));
    if (!r11) goto label_0x1a64e4;
    r12 = DYMsg(@[@"rootObject", @"timxRootObject", @"sdkRootObject", @"imRootObject", @"timRootObject", @"client", @"sdkInstance"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r12) goto label_0x1a64e0;

label_0x1a6408: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a6420;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"rootObject", @"timxRootObject", @"sdkRootObject", @"imRootObject", @"timRootObject", @"client", @"sdkInstance"]);
    r14 = hook_or_fn_0x1a2a24(r11, (*DYVal(v8))[0]);
    if (!r14) goto label_0x1a64c0;
    r15 = DYMsg(r14, @selector(class));
    r16 = DYCallSDK(NSStringFromClass, r15, (*DYVal(v8))[0]);
    r17 = DYMsg(((r16 == 0) ? DYVal(@"" ) : DYVal(r16)), @selector(containsString:), @"RootObject");
    if ((r17 & 1)) goto label_0x1a6548;
    r18 = hook_or_fn_0x1a2a24(r14, @"rootObject", @"RootObject");
    if (r18) goto label_0x1a653c;
    r19 = hook_or_fn_0x1a2a24(r14, @"timxRootObject", @"RootObject");
    if (r19) goto label_0x1a653c;
    if ((0 + 1) < r12) goto label_0x1a640c;
    r20 = DYMsg(@[@"rootObject", @"timxRootObject", @"sdkRootObject", @"imRootObject", @"timRootObject", @"client", @"sdkInstance"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r20) goto label_0x1a6408;

label_0x1a64e4: ;
    if ((0 + 1) < r1) goto label_0x1a631c;
    r21 = DYMsg(@[@"IESIMClient", @"TIMXSDKInstance", @"TIMXOSDKInstance", @"AWEIMClient", @"IESIMSDKManager", @"TIMXInstance", @"IESIMConversationDataManager", @"AWEIMManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r21) goto label_0x1a6318;

label_0x1a6510: ;
    if (!DYCallSDK(NSClassFromString, @"TIMXRootObject")) goto label_0x1a6534;
    r22 = hook_or_fn_0x1a6560(DYCallSDK(NSClassFromString, @"TIMXRootObject"));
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
    r1 = DYMsg(@[@"sharedInstance", @"sharedManager", @"sharedService", @"defaultManager", @"defaultService", @"sharedSender", @"shared"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1a6604;

label_0x1a65a4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1a65b4;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"sharedInstance", @"sharedManager", @"sharedService", @"defaultManager", @"defaultService", @"sharedSender", @"shared"]);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x1a65d8;
    r5 = DYMsg(arg0, r3, v2);
    if (r5) goto label_0x1a6608;
    if ((0 + 1) < r1) goto label_0x1a65a8;
    goto label_0x1a65f8;
    if (r3 != 1) goto label_0x1a661c;
    r6 = DYCallSDK(objc_begin_catch, r5, r3);
    r7 = DYCallSDK(objc_end_catch, r6, r3);
    goto label_0x1a65d8;
    r8 = DYMsg(@[@"sharedInstance", @"sharedManager", @"sharedService", @"defaultManager", @"defaultService", @"sharedSender", @"shared"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x1a65a4;

label_0x1a6604: ;
    if (stack_chk_guard != v8) goto label_0x1a6618;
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
    r1 = DYMsg(arg1, @selector(length));
    if (!arg2) goto label_0x1a66c0;
    if (!r1) goto label_0x1a66c0;
    r2 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r3 = DYMsg(r2, @selector(uppercaseString));
    r4 = DYMsg(arg1, @selector(substringFromIndex:), 1);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r6 = DYCallSDK(NSSelectorFromString, r5, arg1, @"set%@%@:", v30);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, @"set%@%@:", v30);
    if (!(r7 & 1)) goto label_0x1a66bc;
    r8 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    return arg0;
    if (r6 != 1) goto label_0x1a66e8;
    r9 = DYCallSDK(objc_begin_catch, arg0, r6, arg2, arg1);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg2, arg1);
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
    r1 = DYMsg(@[@"TIMXOMessageNewProperty", @"TIMXSendMessageModel", @"TIMXMessageNewProperty", @"IESIMSendMessageInput"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (!r1) goto label_0x1a6788;

label_0x1a6730: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1a6740;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"TIMXOMessageNewProperty", @"TIMXSendMessageModel", @"TIMXMessageNewProperty", @"IESIMSendMessageInput"]);
    if (!DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x1a6758;
    r3 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), @selector(alloc)), @selector(init));
    if (r3) goto label_0x1a6790;
    if ((0 + 1) < r1) goto label_0x1a6734;
    goto label_0x1a6778;
    if (w1 != 1) goto label_0x1a6854;
    r4 = DYCallSDK(objc_begin_catch, r3);
    r5 = DYCallSDK(objc_end_catch, r4);
    goto label_0x1a6758;
    r6 = DYMsg(@[@"TIMXOMessageNewProperty", @"TIMXSendMessageModel", @"TIMXMessageNewProperty", @"IESIMSendMessageInput"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (r6) goto label_0x1a6730;

label_0x1a6788: ;
    goto label_0x1a6824;

label_0x1a6790: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x48, 2);
    r8 = hook_or_fn_0x1a6620(0, @"content", r7, &local_0x48);
    r9 = hook_or_fn_0x1a6620(0, @"messageType", 0x8011e0, &local_0x48);
    r10 = hook_or_fn_0x1a6620(0, @"type", 0x8011e0, &local_0x48);
    r11 = DYMsg(arg1, @selector(length));
    if (!r11) goto label_0x1a6820;
    r12 = hook_or_fn_0x1a6620(0, @"belongingConversationIdentifier", arg1, &local_0x48);
    r13 = hook_or_fn_0x1a6620(0, @"conversationID", arg1, &local_0x48);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1a6850;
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
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a6888;

label_0x1a6880: ;
    goto label_0x1a69f0;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1a68ec;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (r7 < 4) goto label_0x1a694c;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"0");
    if ((r8 & 1)) goto label_0x1a694c;
    r9 = DYMsg(r6, @selector(isEqualToString:), @"(null)");
    goto label_0x1a69ec;

label_0x1a68ec: ;
    r10 = hook_or_fn_0x1a2a24(arg0, @"error");
    if (!r10) goto label_0x1a6920;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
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
    r17 = DYMsg(r16, @selector(length));
    if (r17 < 4) goto label_0x1a69e4;
    r18 = DYMsg(r16, @selector(isEqualToString:), @"0");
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
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1a6adc;
    if (g_data_0x88d518 != -1) goto label_0x1a6ae8;
    r2 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r3 = DYMsg(r2, @selector(setDateFormat:), @"HH:mm:ss");
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r2, @selector(stringFromDate:), r4);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] %@");
    r7 = DYCallSDK(os_unfair_lock_lock, 0x88bf9c, v30, @"[%@] %@", arg3);
    r8 = DYMsg(g_data_0x88d4e0, @selector(insertObject:atIndex:), r6, 0);

label_0x1a6aac: ;
    r9 = DYMsg(g_data_0x88d4e0, @selector(count));
    if (r9 < 19) goto label_0x1a6ac8;
    r10 = DYMsg(g_data_0x88d4e0, @selector(removeLastObject));
    goto label_0x1a6aac;

label_0x1a6ac8: ;
    r11 = DYCallSDK(os_unfair_lock_unlock, 0x88bf9c);

label_0x1a6adc: ;
    return arg0;

label_0x1a6ae8: ;
    r12 = DYCallSDK(dispatch_once, 0x88d518, __global_block_0x1a79c8);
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
    if (!DYCallSDK(NSClassFromString, @"AWEIMShareAndForwardMessageSender")) goto label_0x1a6d18;
    if (!DYCallSDK(NSClassFromString, @"AWEIMShareModel")) goto label_0x1a6d24;
    if (!DYCallSDK(NSClassFromString, @"AWEIMUser")) goto label_0x1a6d44;
    r1 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMUser"), @selector(alloc)), @selector(init));
    if (!r1) goto label_0x1a6d48;
    r2 = DYMsg(v21, @selector(uid));
    r3 = hook_or_fn_0x1a6620(r1, @"uid", r2, arg3);
    r4 = DYMsg(v21, @selector(uid));
    r5 = hook_or_fn_0x1a6620(r1, @"userID", r4, arg3);
    r6 = DYMsg(v21, @selector(secUid));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1a6c2c;
    r8 = DYMsg(v21, @selector(secUid));
    r9 = hook_or_fn_0x1a6620(r1, @"secUserID", r8, arg3);
    r10 = DYMsg(v21, @selector(secUid));
    r11 = hook_or_fn_0x1a6620(r1, @"secUid", r10, arg3);

label_0x1a6c2c: ;
    r12 = DYMsg(v21, @selector(nickname));
    r13 = hook_or_fn_0x1a6620(r1, @"nickname", r12);
    r14 = hook_or_fn_0x1a6620(r1, @"followStatus", @(9007199261256542));
    r15 = DYMsg(@[@"initWithIMUser:", @"initWithUser:"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf8), 16);
    if (!r15) goto label_0x1a6d10;

label_0x1a6c98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a6ca8;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"initWithIMUser:", @"initWithUser:"]);
    r17 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r18 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMShareModel"), @selector(instancesRespondToSelector:), r17);
    if (!r18) goto label_0x1a6ce0;
    r19 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMShareModel"), @selector(alloc)), r17, r1);
    if (r19) goto label_0x1a6d2c;
    if ((0 + 1) < r15) goto label_0x1a6c9c;
    goto label_0x1a6d00;
    if (r17 != 1) goto label_0x1a7290;
    r20 = DYCallSDK(objc_begin_catch, DYMsg(DYCallSDK(NSClassFromString, @"AWEIMShareModel"), @selector(alloc)), r17, r1);
    r21 = DYCallSDK(objc_end_catch, r20, r17, r1);
    goto label_0x1a6ce0;
    r22 = DYMsg(@[@"initWithIMUser:", @"initWithUser:"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf8), 16);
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
    r23 = DYCallSDK(objc_begin_catch, v0);
    r24 = DYCallSDK(objc_end_catch, r23);

label_0x1a6d44: ;

label_0x1a6d48: ;
    r25 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMShareModel"), @selector(alloc)), @selector(init));
    if (!r25) goto label_0x1a6e68;

label_0x1a6d58: ;
    r26 = DYMsg(v21, @selector(nickname));
    r27 = hook_or_fn_0x1a6620(r25, @"name", r26);
    r28 = DYMsg(v21, @selector(uid));
    r29 = hook_or_fn_0x1a6620(r25, @"toUserID", r28);
    r30 = DYMsg(v21, @selector(uid));
    r31 = hook_or_fn_0x1a6620(r25, @"toUid", r30);
    r32 = DYMsg(v21, @selector(secUid));
    r33 = DYMsg(r32, @selector(length));
    if (((r33 == 0) & 1)) goto label_0x1a6e18;
    r34 = DYMsg(v21, @selector(secUid));
    r35 = hook_or_fn_0x1a6620(r25, @"secUserID", r34);
    r36 = DYMsg(0, @selector(length));
    if (!r36) goto label_0x1a6e3c;
    r37 = hook_or_fn_0x1a6620(r25, @"toSessionID", 0);
    r38 = hook_or_fn_0x1a6620(r25, @"conversationID", 0);

label_0x1a6e3c: ;
    r39 = hook_or_fn_0x1a6620(r25, @"type", 0x801210);
    if ((1 & 1)) goto label_0x1a6e68;
    r40 = hook_or_fn_0x1a6620(r25, @"toUser", 0);
    r41 = hook_or_fn_0x1a6560(DYCallSDK(NSClassFromString, @"AWEIMShareAndForwardMessageSender"), @"toUser", 0);
    if (r41) goto label_0x1a6e9c;
    r42 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMShareAndForwardMessageSender"), @selector(alloc)), @selector(init));

label_0x1a6e9c: ;
    r43 = DYCallSDK(NSSelectorFromString, @"sendMessageToShareList:text:shareImpl:createGroup:completion:");
    if (!r42) goto label_0x1a6ecc;
    r44 = DYMsg(r42, @selector(class));
    r45 = DYCallSDK(class_getInstanceMethod, r44, r43);
    if (r42) goto label_0x1a6ed4;
    goto label_0x1a70f8;

label_0x1a6ecc: ;
    if (!v8) goto label_0x1a70f8;

label_0x1a6ed4: ;
    if (!r25) goto label_0x1a70f8;
    if (!v0) goto label_0x1a70f8;
    r46 = DYCallSDK(method_getNumberOfArguments);
    if (r46 != 7) goto label_0x1a70f8;
    if (DYCallSDK(NSClassFromString, @"AWEIMShareImpl")) goto label_0x1a6f08;
    if (!DYCallSDK(NSClassFromString, @"AWEShareImpl")) goto label_0x1a7094;

label_0x1a6f08: ;
    r47 = hook_or_fn_0x1a6560();

label_0x1a6f18: ;
    r48 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 1);
    r49 = DYMsg(r42, r43, r48);
    r50 = DYCallSDK(dispatch_time, 0, 0xee6b2800, r48, arg0[0x30]);
    r51 = DYCallSDK(dispatch_after, r50, dispatch_main_q, &local_0x48, arg0[0x30]);
    r52 = __Block_object_dispose((v29 - 0xf8), 8, &local_0x48, arg0[0x30]);
    goto label_0x1a725c;

label_0x1a7094: ;
    goto label_0x1a6f18;
    if (w1 != 1) goto label_0x1a7290;
    r53 = DYCallSDK(objc_begin_catch, v0);
    r54 = DYCallSDK(objc_end_catch, r53);
    goto label_0x1a6d1c;
    if (w1 != 1) goto label_0x1a7290;
    r55 = DYCallSDK(objc_begin_catch, r54);
    r56 = DYCallSDK(objc_end_catch, r55);
    goto label_0x1a6e68;
    if (w1 != 1) goto label_0x1a7280;
    r57 = DYCallSDK(objc_begin_catch, r56);
    r58 = DYCallSDK(objc_end_catch, r57);
    r59 = __Block_object_dispose((v29 - 0xf8), 8);
    if (!arg0[0x38]) goto label_0x1a7120;
    r60 = DYMsg(arg0[0x38], @selector(class));
    r61 = DYCallSDK(NSStringFromClass, r60, 8);
    goto label_0x1a7128;

label_0x1a7120: ;

label_0x1a7128: ;
    if (!v8[0x40]) goto label_0x1a7150;
    r62 = DYMsg(v8[0x40], @selector(class));
    r63 = DYCallSDK(NSStringFromClass, r62);
    goto label_0x1a7154;

label_0x1a7150: ;

label_0x1a7154: ;
    r64 = DYMsg(arg0[0x58], @selector(count));
    if (!r64) goto label_0x1a71a8;
    r65 = DYMsg(arg0[0x58], @selector(componentsJoinedByString:), @";");
    goto label_0x1a71b0;

label_0x1a71a8: ;

label_0x1a71b0: ;
    r66 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"未命中真实IM通道(root=%@,timx=%@,aweConv=%@,ctrl=%@ %@)");
    if (((r64 == 0) & 1)) goto label_0x1a71e8;

label_0x1a71e8: ;
    if (!v8[0x40]) goto label_0x1a71f0;

label_0x1a71f0: ;
    if (!arg0[0x38]) goto label_0x1a71f8;
    r67 = DYMsg(arg0[0x20], @selector(nickname));
    r68 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"❌ %@ -> %@");
    r69 = hook_or_fn_0x1a6a00(r68, @"❌ %@ -> %@");
    if (!arg0[0x60]) goto label_0x1a725c;
    r70 = (arg0[0x60][0x10])(arg0[0x60], 0, r66);
    if (stack_chk_guard != arg0[0x60][0x10]) goto label_0x1a727c;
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x18, arg2, arg3);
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.async超时");
    r2 = DYMsg(v20, @selector(addObject:), r1);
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
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x1a7510;
    r3 = hook_or_fn_0x1a2a24(arg0[0x20], @"error", arg2, arg3);
    if (r3) goto label_0x1a7510;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.asyncSendMessage:(%@)");
    r5 = DYMsg(arg0[0x30], @selector(nickname));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ %@ -> %@");
    r7 = hook_or_fn_0x1a6a00(r6, @"error", @"✅ %@ -> %@", arg3);
    if (!arg0[0x40]) goto label_0x1a7500;
    return (arg0[0x40][0x10])(arg0[0x40], 1, r4, arg3);

label_0x1a7500: ;
    return r4;

label_0x1a750c: ;

label_0x1a7510: ;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.async失败(%@)");
    r9 = DYMsg(arg0[0x38], @selector(addObject:), r8);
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ShareSender超时未回调(root=%@,timx=%@,ctrl=%@)");
    r2 = DYMsg(v0[0x38], @selector(nickname));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"❌ %@ -> %@");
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
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, v0[0x20], r1);
    if (!(r2 & 1)) goto label_0x1a790c;

label_0x1a784c: ;
    r3 = DYMsg(objc_getClass("NSError"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, v0[0x20], r3);
    if (!(r4 & 1)) goto label_0x1a7884;
    r5 = DYMsg(v0[0x20], @selector(localizedDescription));
    goto label_0x1a788c;

label_0x1a7884: ;

label_0x1a788c: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ShareSender未发出(%@)");
    r7 = DYMsg(v0[0x28], @selector(nickname));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"❌ %@ -> %@");
    r9 = hook_or_fn_0x1a6a00(r8, @"❌ %@ -> %@");
    if (!v0[0x30]) goto label_0x1a78fc;
    return (v0[0x30][0x10])(v0[0x30], 0, r6);

label_0x1a7900: ;
    return @"回调返回失败/空";

label_0x1a790c: ;
    r10 = DYCallSDK(objc_opt_respondsToSelector, @"回调返回失败/空", @selector(boolValue));
    if (!(r10 & 1)) goto label_0x1a793c;
    r11 = DYMsg(r8[0xb88], @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v0[0x20], r11);
    if ((r12 & 1)) goto label_0x1a793c;
    r13 = DYMsg(v0[0x20], @selector(boolValue));
    if (!(r13 & 1)) goto label_0x1a79c0;

label_0x1a793c: ;
    r14 = DYMsg(v0[0x20], @selector(class));
    r15 = DYCallSDK(NSStringFromClass, r14);
    r16 = DYMsg(r8[0xb88], @selector(stringWithFormat:), @"ShareSender(%@)");
    r17 = DYMsg(v0[0x28], @selector(nickname));
    r18 = DYMsg(r8[0xb88], @selector(stringWithFormat:), @"✅ %@ -> %@");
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d4d8 = r1;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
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
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    if (!(arg0[0x50] & 1)) goto label_0x1a7a60;
    if (!(arg0[0x51] & 1)) goto label_0x1a7b58;
    goto label_0x1a7a94;

label_0x1a7a60: ;
    r2 = DYMsg(r1, @selector(autoSparkHideAllToast));
    if (!(r2 & 1)) goto label_0x1a7a80;
    if (arg0[0x51] != 1) goto label_0x1a7dc4;
    goto label_0x1a7a94;

label_0x1a7a80: ;
    r3 = DYMsg(r1, @selector(autoSparkShowToast));
    if (!(arg0[0x51] & 1)) goto label_0x1a7b54;

label_0x1a7a94: ;
    if ((arg0[0x50] & 1)) goto label_0x1a7d40;
    r4 = DYMsg(v0, @selector(uid));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1a7d34;
    r6 = DYMsg(v22, @selector(length));
    r7 = hook_or_fn_0x1a268c(((r6 == 0) ? DYVal(@"default" ) : DYVal(v22)));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(dictionaryForKey:), @"dai_v104_spark_sent_ledger");
    r11 = DYMsg(r10, @selector(mutableCopy));
    if (!r11) goto label_0x1a7ba0;
    goto label_0x1a7bb4;

label_0x1a7b54: ;
    if (!r3) goto label_0x1a7dc4;
    r12 = DYMsg(arg0[0x28], @selector(displayTitle));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"⚠️ 向「%@」发送失败（点自检查看）");
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    goto label_0x1a7db0;

label_0x1a7ba0: ;
    r15 = DYMsg(r13[0xcf8], @selector(dictionary));
    r16 = DYMsg(r15, @selector(count));
    if (r16 < 15) goto label_0x1a7c5c;
    r17 = DYMsg(r15, @selector(allKeys));
    r18 = DYMsg(r17, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r19 = DYMsg(r18, @selector(count));
    if (r19 < 11) goto label_0x1a7c58;
    r20 = DYMsg(r15, @selector(count));
    if (r20 < 11) goto label_0x1a7c58;
    r21 = DYMsg(r18, @selector(firstObject));
    r22 = DYMsg(r21, @selector(isEqualToString:), r8);
    if ((r22 & 1)) goto label_0x1a7c34;
    r23 = DYMsg(r15, @selector(removeObjectForKey:), r21);
    r24 = DYMsg(r18, @selector(count));
    r25 = DYMsg(r18, @selector(subarrayWithRange:), 1);
    goto label_0x1a7bf4;
    r26 = DYMsg(r15, @selector(objectForKeyedSubscript:), r8);
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, r8, (r24 - 1));
    if (!(r28 & 1)) goto label_0x1a7c98;
    r29 = DYMsg(r15, @selector(objectForKeyedSubscript:), r8);
    r30 = DYMsg(r29, @selector(mutableCopy));
    goto label_0x1a7cac;

label_0x1a7c98: ;
    r31 = DYMsg(r13[0xcf8], @selector(dictionary));
    r32 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r33 = DYMsg(r32, @selector(setDateFormat:), @"HH:mm");
    r34 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r35 = DYMsg(r32, @selector(stringFromDate:), r34);
    r36 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r35, r4);
    r37 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r31, r8);
    r38 = DYMsg(r9, @selector(setObject:forKey:), r15, @"dai_v104_spark_sent_ledger");
    r39 = DYMsg(r9, @selector(synchronize));

label_0x1a7d40: ;
    if (!r12) goto label_0x1a7dc4;
    r40 = DYMsg(arg0[0x28], @selector(displayTitle));
    r41 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ → %@");
    r42 = DYMsg(objc_getClass("DAITheme"), @selector(emeraldAccent));
    r43 = hook_or_fn_0x1a439c(r41, r42, @"%@ → %@");

label_0x1a7dc4: ;
    if (!(arg0[0x50] & 1)) goto label_0x1a7dd8;
    goto label_0x1a7e04;

label_0x1a7dd8: ;
    r44 = DYCallSDK(arc4random_uniform, 50);
    r45 = DYCallSDK(dispatch_time, 0);
    r46 = DYCallSDK(dispatch_after, r45, dispatch_main_q, &local_0x40);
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
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(arg0[0x20], @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(@[@"🔥 ", @"🔥", @"✅ ", @"✅", @"⚠️ ", @"⚠️"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x1a7fbc;

label_0x1a7f34: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1a7f44;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"🔥 ", @"🔥", @"✅ ", @"✅", @"⚠️ ", @"⚠️"]);

label_0x1a7f44: ;
    r8 = DYMsg(r5, @selector(hasPrefix:), v8[0]);
    if (r8) goto label_0x1a7f70;
    if ((0 + 1) < r6) goto label_0x1a7f38;
    r9 = DYMsg(@[@"🔥 ", @"🔥", @"✅ ", @"✅", @"⚠️ ", @"⚠️"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x1a7f34;
    goto label_0x1a7fb8;
    r10 = DYMsg(v8[0], @selector(length));
    r11 = DYMsg(r5, @selector(substringFromIndex:), r10);
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r13 = DYMsg(r11, @selector(stringByTrimmingCharactersInSet:), r12);

label_0x1a7fb8: ;
    r14 = DYMsg(r13, @selector(length));
    if (r14) goto label_0x1a7fcc;
    r15 = DYMsg(r3, @selector(setTitle:), arg0[0x20]);
    r16 = DYMsg(arg0[0x20], @selector(containsString:), @"失败");
    if ((r16 & 1)) goto label_0x1a8048;
    r17 = DYMsg(arg0[0x20], @selector(containsString:), @"异常");
    if ((r17 & 1)) goto label_0x1a8048;
    r18 = DYMsg(arg0[0x20], @selector(containsString:), @"未查到");
    if ((r18 & 1)) goto label_0x1a8048;
    r19 = DYMsg(arg0[0x20], @selector(containsString:), @"无法");
    if ((r19 & 1)) goto label_0x1a8048;
    if (!arg0[0x28]) goto label_0x1a808c;
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    r21 = DYMsg(arg0[0x28], @selector(isEqual:), r20);
    if (!(r21 & 1)) goto label_0x1a808c;

label_0x1a8048: ;

label_0x1a804c: ;
    r22 = DYMsg(r3, @selector(setTone:), v2);
    r23 = hook_or_fn_0x02e570(r3, r2, @"dyins.autospark");
    if (stack_chk_guard != v8) goto label_0x1a8158;
    return r1;

label_0x1a808c: ;
    r24 = DYMsg(arg0[0x20], @selector(containsString:), @"成功");
    if ((r24 & 1)) goto label_0x1a80ec;
    r25 = DYMsg(arg0[0x20], @selector(containsString:), @"完毕");
    if ((r25 & 1)) goto label_0x1a80ec;
    r26 = DYMsg(arg0[0x20], @selector(containsString:), @"已添加");
    if ((r26 & 1)) goto label_0x1a80ec;
    if (!arg0[0x28]) goto label_0x1a80f4;
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(emeraldAccent));
    r28 = DYMsg(arg0[0x28], @selector(isEqual:), r27);
    if (!(r28 & 1)) goto label_0x1a80f4;

label_0x1a80ec: ;
    goto label_0x1a804c;

label_0x1a80f4: ;
    r29 = DYMsg(arg0[0x20], @selector(containsString:), @"请先");
    if ((r29 & 1)) goto label_0x1a811c;
    r30 = DYMsg(arg0[0x20], @selector(containsString:), @"⚠");
    if (!(r30 & 1)) goto label_0x1a8124;

label_0x1a811c: ;
    goto label_0x1a804c;

label_0x1a8124: ;
    r31 = DYMsg(arg0[0x20], @selector(containsString:), @"开始向");
    if (!(r31 & 1)) goto label_0x1a8140;
    goto label_0x1a804c;

label_0x1a8140: ;
    r32 = DYMsg(arg0[0x20], @selector(containsString:), @"正在发送");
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x1a81c0..0x1a8498] // Refs: DAITheme, NSArray, NSDictionary
DYVal hook_or_fn_0x1a81c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a81f4;
    goto label_0x1a81f8;

label_0x1a81f4: ;
    r3 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"user_list");
    if (!(r5 & 1)) goto label_0x1a8238;
    r6 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    goto label_0x1a823c;

label_0x1a8238: ;
    r7 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r7) goto label_0x1a8450;

label_0x1a8274: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a8288;
    r8 = DYCallSDK(objc_enumerationMutation, 0);

label_0x1a8288: ;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"user_info");
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"user_info");
    if (!(r11 & 1)) goto label_0x1a82c8;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"user_info");
    goto label_0x1a82cc;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"user_info");
    if (!(r14 & 1)) goto label_0x1a83ec;
    r15 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"unique_id");
    r16 = hook_or_fn_0x1a2a8c(r15, r13, @"unique_id");
    r17 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"short_id");
    r18 = hook_or_fn_0x1a2a8c(r17, r13, @"short_id");
    r19 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"uid");
    r20 = hook_or_fn_0x1a2a8c(r19, r13, @"uid");
    r21 = DYMsg(r16, @selector(lowercaseString));
    r22 = DYMsg(arg0[0x28], @selector(lowercaseString));
    r23 = DYMsg(r21, @selector(isEqualToString:), r22);
    if ((r23 & 1)) goto label_0x1a840c;
    r24 = DYMsg(r18, @selector(isEqualToString:), arg0[0x28]);
    if ((r24 & 1)) goto label_0x1a840c;
    r25 = DYMsg(r20, @selector(isEqualToString:), arg0[0x28]);
    if ((r25 & 1)) goto label_0x1a8414;
    if (0) goto label_0x1a83cc;
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x1a827c;
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r26) goto label_0x1a8274;
    goto label_0x1a842c;
    if (!r12) goto label_0x1a8454;
    r27 = (arg0[0x30][0x10])(arg0[0x30], r12, &local_0x30, &local_0x70);
    goto label_0x1a8478;
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    r29 = hook_or_fn_0x1a439c(@"未查到该抖音号/UID，请核对后重试", r28, &local_0x30, &local_0x70);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1a8494;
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1a85ec;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r4 = hook_or_fn_0x1a2a8c(r3, r1, @"uid", arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1a85e8;
    r6 = DYMsg(*(arg0 + 0x20), @selector(selectedUIDs));
    r7 = DYMsg(r6, @selector(addObject:), r4);
    r8 = DYMsg(*(arg0 + 0x20), @selector(ingestUserDict:forceMutual:), arg1, 1);
    r9 = DYMsg(*(arg0 + 0x20), @selector(friendByUID));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), r4);
    if (!r10) goto label_0x1a8548;
    r11 = DYMsg(r10, @selector(setSelected:), 1);

label_0x1a8548: ;
    r12 = DYMsg(*(arg0 + 0x20), @selector(persistSelection));
    r13 = DYMsg(*(arg0 + 0x20), @selector(rebuildFilteredList));
    r14 = DYMsg(*(arg0 + 0x20), @selector(refreshBottomBar));
    r15 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r16 = DYMsg(r15, @selector(reloadData));
    if (!r10) goto label_0x1a8598;
    r17 = DYMsg(r10, @selector(displayTitle));
    goto label_0x1a859c;

label_0x1a8598: ;

label_0x1a859c: ;
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ 已添加并勾选：%@");
    r19 = DYMsg(objc_getClass("DAITheme"), @selector(emeraldAccent));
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x1a8674..0x1a8738] // Refs: NSDictionary
DYVal hook_or_fn_0x1a8674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a86c0;
    r3 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"user");
    goto label_0x1a86c4;

label_0x1a86c0: ;

label_0x1a86c4: ;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x1a8718;
    r6 = DYMsg(0, @selector(objectForKeyedSubscript:), @"uid");
    r7 = hook_or_fn_0x1a2a8c(r6, r4, @"uid");
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1a8718;
    return (arg0[0x30][0x10])(arg0[0x30], 0, @"uid");
    goto label_0x1a872c;
    r9 = DYMsg(*(arg0 + 0x38), @selector(searchAndAddManualFriendByKeyword:applyBlock:), @"uid", v3);

label_0x1a872c: ;
    return 0;

label_0x1a8718: ;
    return (DYVal)DYVal();
}

// [0x1a8738..0x1a87d8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1a8738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1a87cc;
    r7 = DYMsg(arg0[0x28], @selector(lookupAndAddManualFriend:), r5);

label_0x1a87cc: ;
    return r5;
}

// [0x1a87d8..0x1a8804] // GlobalBlock struct @ 0x73f770
DYVal __global_block_invoke_0x1a87d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"输入抖音号或数字 UID");
    r2 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x1a8804..0x1a88d8] // Refs: DAITheme
DYVal hook_or_fn_0x1a8804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0[0x20], @selector(searchCardView));
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 0.6);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg0[0x20], @selector(searchCardView));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderColor:), r5);
    r9 = DYMsg(arg0[0x20], @selector(searchCardView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowOpacity:), r5);
    return r9;
}

// [0x1a88d8..0x1a89bc] // Refs: DAITheme
DYVal hook_or_fn_0x1a88d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(arg0[0x20], @selector(searchCardView));
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 1);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r5 = DYMsg(r4, @selector(colorWithAlphaComponent:), arg2);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(arg0[0x20], @selector(searchCardView));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderColor:), r6);
    r10 = DYMsg(arg0[0x20], @selector(searchCardView));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowOpacity:), r6);
    return r10;
}

// [0x1a89bc..0x1a8af0] // Keys: dai_v104_spark_targets_by_uid | Refs: DAISparkFriend, NSArray, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x1a89bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(length));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(dictionaryForKey:), @"dai_v104_spark_targets_by_uid");
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), ((r1 == 0) ? DYVal(@"default" ) : DYVal(arg0)));
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, ((r1 == 0) ? DYVal(@"default" ) : DYVal(arg0)), arg3);
    if (!(r6 & 1)) goto label_0x1a8a48;
    r7 = DYMsg(r3, @selector(objectForKeyedSubscript:), ((r1 == 0) ? DYVal(@"default" ) : DYVal(arg0)));
    goto label_0x1a8a4c;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r9) goto label_0x1a8ac4;

label_0x1a8a7c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1a8a8c;
    r10 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);
    r11 = DYMsg(objc_getClass("DAISparkFriend"), @selector(fromDictionary:), (*DYVal(v8))[0]);
    if (!r11) goto label_0x1a8aac;
    r12 = DYMsg(r8, @selector(addObject:), r11);
    if ((0 + 1) < r9) goto label_0x1a8a80;
    r13 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x1a8a7c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1a8aec;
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
    r1 = DYMsg(arg0[0x20], @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIAutoSparkStatusVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"重置今日", self, @selector(resetToday));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"今日发送进度", r6);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(addSubview:), r7);
    r10 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @"今日发送进度");
    r11 = DYMsg(self, @selector(setTableView:), r10);
    r12 = DYMsg(self, @selector(tableView));
    r13 = DYMsg(r12, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(setDataSource:), self);
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(self, @selector(tableView));
    r19 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), r18);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(self, @selector(tableView));
    r22 = DYMsg(r20, @selector(addSubview:), r21);
    r23 = DYMsg(r7, @selector(topAnchor));
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(r24, @selector(topAnchor));
    r26 = DYMsg(r23, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(r7, @selector(leadingAnchor));
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(leadingAnchor));
    r30 = DYMsg(r27, @selector(constraintEqualToAnchor:), r29);
    r31 = DYMsg(r7, @selector(trailingAnchor));
    r32 = DYMsg(self, @selector(view));
    r33 = DYMsg(r32, @selector(trailingAnchor));
    r34 = DYMsg(r31, @selector(constraintEqualToAnchor:), r33);
    r35 = DYMsg(r7, @selector(bottomAnchor));
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(safeAreaLayoutGuide));
    r38 = DYMsg(r37, @selector(topAnchor));
    r39 = DYMsg(r35, @selector(constraintEqualToAnchor:constant:), r38, @"今日发送进度");
    r40 = DYMsg(self, @selector(tableView));
    r41 = DYMsg(r40, @selector(topAnchor));
    r42 = DYMsg(r7, @selector(bottomAnchor));
    r43 = DYMsg(r41, @selector(constraintEqualToAnchor:), r42);
    r44 = DYMsg(self, @selector(tableView));
    r45 = DYMsg(r44, @selector(leadingAnchor));
    r46 = DYMsg(self, @selector(view));
    r47 = DYMsg(r46, @selector(leadingAnchor));
    r48 = DYMsg(r45, @selector(constraintEqualToAnchor:), r47);
    r49 = DYMsg(self, @selector(tableView));
    r50 = DYMsg(r49, @selector(trailingAnchor));
    r51 = DYMsg(self, @selector(view));
    r52 = DYMsg(r51, @selector(trailingAnchor));
    r53 = DYMsg(r50, @selector(constraintEqualToAnchor:), r52);
    r54 = DYMsg(self, @selector(tableView));
    r55 = DYMsg(r54, @selector(bottomAnchor));
    r56 = DYMsg(self, @selector(view));
    r57 = DYMsg(r56, @selector(bottomAnchor));
    r58 = DYMsg(r55, @selector(constraintEqualToAnchor:), r57);
    r59 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 8);
    r60 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r59);
    if (stack_chk_guard != 0x404b000000000000) goto label_0x1a8ff8;
    return;

label_0x1a8ff8: ;
    return;
}

// [0x1a8ffc..0x1a9068]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIAutoSparkStatusVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(reloadData));
    return;
}

// [0x1a9068..0x1a91a4] // Keys: dai_v104_spark_sent_ledger
- (void)resetToday {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x1a2440(self, v30);
    r2 = DYMsg(r1, @selector(length));
    r3 = hook_or_fn_0x1a268c(((r2 == 0) ? DYVal(@"default" ) : DYVal(r1)), v30);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(dictionaryForKey:), @"dai_v104_spark_sent_ledger");
    r7 = DYMsg(r6, @selector(mutableCopy));
    if (!r7) goto label_0x1a9110;
    goto label_0x1a9128;

label_0x1a9110: ;
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r9 = DYMsg(r8, @selector(removeObjectForKey:), r4);
    r10 = DYMsg(r5, @selector(setObject:forKey:), r8, @"dai_v104_spark_sent_ledger");
    r11 = DYMsg(r5, @selector(synchronize));
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r13 = hook_or_fn_0x1a439c(@"已重置今日火花发送记录", r12, r8, @"dai_v104_spark_sent_ledger");
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(reloadData));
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
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"今日勾选列表（%@）");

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
    r3 = DYMsg(r2, @selector(count));
    return ((r3 > 1) ? r3 : (0 + 1));
}

// [0x1a925c..0x1a9500]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v0;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 1, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r1);
    r3 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r3 != 1) goto label_0x1a932c;
    r4 = DYMsg(r1, @selector(textLabel));
    r5 = DYMsg(r4, @selector(setText:), @"立即检测并补发今日未发好友");
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r7 = DYMsg(r1, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setTextColor:), r6);
    r9 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r6, 0);
    r10 = DYMsg(r1, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setFont:), r9);
    goto label_0x1a94ec;

label_0x1a932c: ;
    r12 = hook_or_fn_0x1a2440();
    r13 = hook_or_fn_0x1a89bc(r12);
    r14 = DYMsg(r13, @selector(count));
    if (!r14) goto label_0x1a9400;
    r15 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r16 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r15);
    r17 = hook_or_fn_0x1a2494(r12, r15);
    r18 = DYMsg(r16, @selector(uid));
    r19 = DYMsg(r17, @selector(objectForKeyedSubscript:), r18);
    r20 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r21 = DYMsg(r16, @selector(nickname));
    r22 = DYMsg(r1, @selector(textLabel));
    r23 = DYMsg(r22, @selector(setText:), r21);
    r24 = DYMsg(r19, @selector(length));
    if (!r24) goto label_0x1a945c;
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已发 %@");
    goto label_0x1a9464;
    r26 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r27 = DYMsg(r1, @selector(textLabel));
    r28 = DYMsg(r27, @selector(setText:), @"暂未勾选发送对象");
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r30 = DYMsg(r1, @selector(textLabel));
    r31 = DYMsg(r30, @selector(setTextColor:), r29);
    goto label_0x1a94e4;

label_0x1a945c: ;

label_0x1a9464: ;
    r32 = DYMsg(r1, @selector(detailTextLabel));
    r33 = DYMsg(r32, @selector(setText:), @"待发送");
    if (!r24) goto label_0x1a9488;
    r34 = DYMsg(r19, @selector(length));
    if (!r34) goto label_0x1a94a8;
    r35 = DYMsg(r30[0xd08], @selector(emeraldAccent));
    goto label_0x1a94b4;

label_0x1a94a8: ;
    r36 = DYMsg(v0, @selector(secondaryText));
    r37 = DYMsg(r1, @selector(detailTextLabel));
    r38 = DYMsg(r37, @selector(setTextColor:), r36);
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2 != 1) goto label_0x1a9564;
    r3 = DYMsg(objc_getClass("DAIAutoSpark"), @selector(checkAndSendNowForce:), 1);
    r4 = DYCallSDK(dispatch_time, 0, 0x77359400, 1, 1);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x8, 1);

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


@end
