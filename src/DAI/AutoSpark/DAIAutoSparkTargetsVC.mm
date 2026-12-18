// ============================================================================
//  DAIAutoSparkTargetsVC.mm
//  Subsystem : DAI / AutoSpark
//  Hierarchy : DAIAutoSparkTargetsVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>
//  Layout    : Binary Class @ 0x8831d0 | Instance Size: 152 bytes
//  Members   : 19 ivars, 23 properties, 72 methods, 34 helper/hook funcs
//  Pref Keys : dai_v104_spark_sent_ledger, dai_v104_spark_targets_by_uid
//  Class Refs: AWEIMMessageConversation, AWEIMSendMessageController, AWEIMTextMessage, AWENetworkService, AWEUserFollowingManager, DAIConfig, DAISparkFriend, DAISparkFriendRowCell (+42 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1a2440..0x1a2494]
DYVal hook_or_fn_0x1a2440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1a26e4(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1a2a24(r1, @"userID", arg2, arg3);
    r3 = hook_or_fn_0x1a2a8c(r2, @"userID", arg2, arg3);
    return r3;
}

// [0x1a2494..0x1a2578] // Keys: dai_v104_spark_sent_ledger | Refs: NSDictionary, NSString, NSUserDefaults
DYVal hook_or_fn_0x1a2494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(length));
    r2 = hook_or_fn_0x1a268c(((r1 == 0) ? DYVal(@"default" ) : DYVal(arg0)), v30, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(dictionaryForKey:), @"dai_v104_spark_sent_ledger");
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), r3);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, r3, arg3);
    if (!(r8 & 1)) goto label_0x1a2558;
    r9 = DYMsg(r5, @selector(objectForKeyedSubscript:), r3);
    goto label_0x1a255c;
    return NSDictionary0__struct;

label_0x1a2558: ;
label_0x1a255c: ;
    return (DYVal)DYVal();
}

// [0x1a2578..0x1a2628] // Refs: UIImage
DYVal hook_or_fn_0x1a2578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1a261c;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x1a2618;
    r3 = DYMsg(*(arg0 + 0x30), @selector(avatarCache));
    r4 = DYMsg(r3, @selector(setObject:forKey:), r2, arg0[0x20]);
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r2, arg0[0x20]);
    return arg1;

label_0x1a2618: ;
label_0x1a261c: ;
    return (DYVal)DYVal();
}

// [0x1a2628..0x1a268c] // Refs: DAISparkFriendRowCell
DYVal hook_or_fn_0x1a2628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x30), @selector(tableView));
    r2 = DYMsg(r1, @selector(cellForRowAtIndexPath:), arg0[0x20]);
    r3 = DYMsg(objc_getClass("DAISparkFriendRowCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0[0x20], arg3);
    if (!(r4 & 1)) goto label_0x1a2680;
    r5 = DYMsg(r2, @selector(setAvatarImageSmooth:), arg0[0x28]);

label_0x1a2680: ;
    return r2;
}

// [0x1a268c..0x1a26e4] // Refs: NSDate, NSDateFormatter
DYVal hook_or_fn_0x1a268c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setDateFormat:), @"yyyy-MM-dd");
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r4 = DYMsg(r1, @selector(stringFromDate:), r3);
    return r4;
}

// [0x1a26e4..0x1a2a24] // Refs: DAIVideoExtractor, TKKSChatBackingState
DYVal hook_or_fn_0x1a26e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v2, v29, v8, w1;
    r1 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1a2900;

label_0x1a2728: ;

label_0x1a272c: ;
    if ((*DYVal(v8)) == (*DYVal(r1))) goto label_0x1a274c;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"]);

label_0x1a274c: ;
    if (!DYCallSDK(NSClassFromString, v8[v10])) goto label_0x1a28d8;
    r3 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r3) goto label_0x1a28d8;

label_0x1a278c: ;

label_0x1a2790: ;
    if ((*DYVal(v8)) == (*DYVal(r3))) goto label_0x1a27a8;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"]);

label_0x1a27a8: ;
    r5 = DYCallSDK(NSSelectorFromString, v8[0]);
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[v10]), r5);
    if (!(r6 & 1)) goto label_0x1a2894;
    r7 = DYMsg(DYCallSDK(NSClassFromString, v8[v10]), r5, v2);
    if (!r7) goto label_0x1a2894;
    r8 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r8) goto label_0x1a2890;

label_0x1a27f4: ;

label_0x1a27f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a2810;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x1a2810: ;
    r10 = hook_or_fn_0x1a2a24(r7, v8[0]);
    if (!r10) goto label_0x1a286c;
    r11 = hook_or_fn_0x1a2a24(r10, @"userID");
    r12 = hook_or_fn_0x1a2a8c(r11, @"userID");
    r13 = DYMsg(r12, @selector(length));
    if (!(r13 == 0)) goto label_0x1a2a00;
    if ((0 + 1) < r8) goto label_0x1a27f8;
    r14 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r14) goto label_0x1a27f4;

label_0x1a2894: ;
    if ((0 + 1) < r3) goto label_0x1a2790;
    goto label_0x1a28bc;
    if (w1 != 1) goto label_0x1a2a20;
    r15 = DYCallSDK(objc_begin_catch);
    r16 = DYCallSDK(objc_end_catch, r15);
    goto label_0x1a2894;
    r17 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r17) goto label_0x1a278c;

label_0x1a28d8: ;
    if ((v10 + 1) < v8) goto label_0x1a272c;
    r18 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r18) goto label_0x1a2728;

label_0x1a2900: ;
    r19 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r20 = DYMsg(r19, @selector(rootViewController));
    r21 = hook_or_fn_0x1a2af8(r20);
    if (!r21) goto label_0x1a29f8;
    r22 = DYMsg(@[@"user", @"userModel", @"userForTabVC"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r22) goto label_0x1a29f8;

label_0x1a2964: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1a297c;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"user", @"userModel", @"userForTabVC"]);

label_0x1a297c: ;
    r24 = hook_or_fn_0x1a2a24(r21, v8[0]);
    if (!r24) goto label_0x1a29d4;
    r25 = hook_or_fn_0x1a2a24(r24, @"userID");
    r26 = hook_or_fn_0x1a2a8c(r25, @"userID");
    r27 = DYMsg(r26, @selector(length));
    if (!((r27 == 0) & 1)) goto label_0x1a29fc;
    if ((0 + 1) < r22) goto label_0x1a2968;
    r28 = DYMsg(@[@"user", @"userModel", @"userForTabVC"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r28) goto label_0x1a2964;

label_0x1a29f8: ;
    if (stack_chk_guard != v8) goto label_0x1a2a1c;
    return 0;

label_0x1a2a1c: ;

label_0x1a2a20: ;
    r29 = __Unwind_Resume();

label_0x1a286c: ;
label_0x1a2890: ;
label_0x1a28bc: ;
label_0x1a2968: ;
label_0x1a29d4: ;
label_0x1a29fc: ;
label_0x1a2a00: ;
    return (DYVal)DYVal();
}

// [0x1a2a24..0x1a2a8c]
DYVal hook_or_fn_0x1a2a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1a2a74;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1a2a74;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1a2a74;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1a2a78;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1a2a74: ;
    return 0;

label_0x1a2a78: ;
    return (DYVal)DYVal();
}

// [0x1a2a8c..0x1a2af8] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1a2a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a2ab8;
    goto label_0x1a2ae8;

label_0x1a2ab8: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1a2ae4;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x1a2ae8;
    return @"";

label_0x1a2ae4: ;
label_0x1a2ae8: ;
    return (DYVal)DYVal();
}

// [0x1a2af8..0x1a2cdc] // Refs: TKKSChatBackingState, UINavigationController, UITabBarController
DYVal hook_or_fn_0x1a2af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1a2b48;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"UserHomeViewController");
    if (!r3) goto label_0x1a2b50;
    goto label_0x1a2cb8;

label_0x1a2b48: ;
    goto label_0x1a2cbc;

label_0x1a2b50: ;
    r4 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x1a2bd4;
    r6 = DYMsg(arg0, @selector(viewControllers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r7) goto label_0x1a2bd0;

label_0x1a2b8c: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1a2b9c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x1a2b9c: ;
    r9 = hook_or_fn_0x1a2af8(v8[0]);
    if (r9) goto label_0x1a2cb4;
    if ((0 + 1) < r7) goto label_0x1a2b90;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r10) goto label_0x1a2b8c;

label_0x1a2bd4: ;
    r11 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0, r11);
    if (!(r12 & 1)) goto label_0x1a2c4c;
    r13 = DYMsg(arg0, @selector(viewControllers));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r14) goto label_0x1a2c48;

label_0x1a2c0c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1a2c1c;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x1a2af8((*DYVal(v8))[0]);
    if (r16) goto label_0x1a2cb4;
    if ((0 + 1) < r14) goto label_0x1a2c10;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r17) goto label_0x1a2c0c;
    r18 = DYMsg(arg0, @selector(childViewControllers));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r19) goto label_0x1a2ca8;

label_0x1a2c6c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x1a2c7c;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = hook_or_fn_0x1a2af8((*DYVal(v8))[0]);
    if (r21) goto label_0x1a2cb4;
    if ((0 + 1) < r19) goto label_0x1a2c70;
    r22 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r22) goto label_0x1a2c6c;
    goto label_0x1a2cb8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1a2cd8;
    return r18;

label_0x1a2cd8: ;

label_0x1a2b90: ;
label_0x1a2bd0: ;
label_0x1a2c10: ;
label_0x1a2c1c: ;
label_0x1a2c48: ;
label_0x1a2c4c: ;
label_0x1a2c70: ;
label_0x1a2c7c: ;
label_0x1a2ca8: ;
label_0x1a2cb4: ;
label_0x1a2cb8: ;
label_0x1a2cbc: ;
    return (DYVal)DYVal();
}

// [0x1a2cdc..0x1a2d68] // Refs: NSString
DYVal hook_or_fn_0x1a2cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x1a2d5c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a2d5c;
    r2 = DYMsg(*(arg0 + 0x28), @selector(scanGeneration));
    if (r2 != arg0[0x30]) goto label_0x1a2d5c;
    if ((arg0[0x20][0x8][0x18] & 1)) goto label_0x1a2d5c;
    *(arg0[0x20][0x8] + 0x18) = 1;
    r3 = DYMsg(*(arg0 + 0x28), @selector(friends));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r6 = DYMsg(*(arg0 + 0x28), @selector(finishMutualScanWithNote:), r5);

label_0x1a2d5c: ;
    return *(arg0 + 0x28);
}

// [0x1a2d68..0x1a2dfc]
DYVal hook_or_fn_0x1a2d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, v30);
    return (&local_0x0 + 0x48);
}

// [0x1a2dfc..0x1a2e20]
DYVal hook_or_fn_0x1a2dfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
}

// [0x1a2e20..0x1a2e44]
DYVal hook_or_fn_0x1a2e20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1a2e44..0x1a3358] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1a2e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x18, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v21, v8;
    if (!*(arg0 + 0x48)) goto label_0x1a3304;
    r1 = DYMsg(*(arg0 + 0x48), @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a3304;
    r2 = DYMsg(*(arg0 + 0x48), @selector(scanGeneration));
    if (r2 != arg0[0x50]) goto label_0x1a3304;
    if ((arg0[0x40][0x8][0x18] & 1)) goto label_0x1a3304;
    *(arg0[0x40][0x8] + 0x18) = 1;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, v21, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x1a2f00;
    r5 = hook_or_fn_0x1a2a24((*DYVal(arg0)), @"userList", arg2, arg3);
    if (!r5) goto label_0x1a2ecc;

label_0x1a2ec4: ;
    goto label_0x1a2f00;

label_0x1a2ecc: ;
    r6 = hook_or_fn_0x1a2a24((*DYVal(arg0)), @"followings");
    if (r6) goto label_0x1a2f00;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x1a3318;

label_0x1a2f00: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(arg0)), r9);
    if (!(r10 & 1)) goto label_0x1a2f20;
    goto label_0x1a2f68;
    r11 = hook_or_fn_0x1a2a24((*DYVal(arg0)), @"userList");
    if (!r11) goto label_0x1a2f48;
    goto label_0x1a2f64;

label_0x1a2f48: ;
    r12 = hook_or_fn_0x1a2a24((*DYVal(arg0)), @"followings");
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x1a2f7c;
    r15 = DYMsg(r12, @selector(count));
    if (r15) goto label_0x1a3050;

label_0x1a2f7c: ;
    r16 = DYMsg(*(arg0 + 0x48), @selector(followingManager));
    r17 = hook_or_fn_0x1a2a24(r16, @"userList");
    if (!r17) goto label_0x1a2fb4;
    goto label_0x1a302c;

label_0x1a2fb4: ;
    r18 = DYMsg(*(arg0 + 0x48), @selector(followingManager));
    r19 = hook_or_fn_0x1a2a24(r18, @"followingList");
    if (!r19) goto label_0x1a2ff0;
    goto label_0x1a3024;

label_0x1a2ff0: ;
    r20 = DYMsg(*(arg0 + 0x48), @selector(followingManager));
    r21 = hook_or_fn_0x1a2a24(r20, @"dataSource");
    r22 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x1a304c;
    r24 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r21, r24);
    if ((r25 & 1)) goto label_0x1a3064;

label_0x1a3064: ;
    r26 = DYMsg(*(arg0 + 0x48), @selector(friends));
    r27 = DYMsg(r26, @selector(count));
    r28 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r28) goto label_0x1a30f8;

label_0x1a309c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a30ac;
    r29 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x1a30ac: ;
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r30);
    if (!(r31 & 1)) goto label_0x1a30d4;
    r32 = DYMsg(*(arg0 + 0x48), @selector(ingestUserDict:forceMutual:), v8[0], 0);
    goto label_0x1a30e0;
    r33 = DYMsg(*(arg0 + 0x48), @selector(ingestUserObj:forceMutual:), v8[0], 0);
    if ((0 + 1) < r28) goto label_0x1a30a0;
    r34 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r34) goto label_0x1a309c;
    r35 = hook_or_fn_0x1a2a24((*DYVal(arg0)), @"hasMore", &local_0x60, &local_0xa0);
    r36 = DYMsg(r35, @selector(boolValue));
    if (!(r36 & 1)) goto label_0x1a3124;
    goto label_0x1a31a0;

label_0x1a3124: ;
    r37 = DYMsg(*(arg0 + 0x48), @selector(followingManager));
    r38 = hook_or_fn_0x1a2a24(r37, @"hasMore");
    r39 = DYMsg(r38, @selector(boolValue));
    if (!(r39 & 1)) goto label_0x1a315c;
    goto label_0x1a3198;

label_0x1a315c: ;
    r40 = DYMsg(*(arg0 + 0x48), @selector(followingManager));
    r41 = hook_or_fn_0x1a2a24(r40, @"loadmoreHasMore");
    r42 = DYMsg(r41, @selector(boolValue));
    r43 = DYMsg(*(arg0 + 0x48), @selector(friends));
    r44 = DYMsg(r43, @selector(count));
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"原生扫描第 %ld 页… 找到 %lu 位互关好友");
    r46 = DYMsg(*(arg0 + 0x48), @selector(statusLabel));
    r47 = DYMsg(r46, @selector(setText:), r45);
    r48 = DYMsg(*(arg0 + 0x48), @selector(friends));
    r49 = DYMsg(r48, @selector(count));
    if (r49 == r27) goto label_0x1a3244;
    r50 = DYMsg(*(arg0 + 0x48), @selector(rebuildFilteredList));
    r51 = DYMsg(*(arg0 + 0x48), @selector(refreshBottomBar));
    r52 = DYMsg(*(arg0 + 0x48), @selector(tableView));
    r53 = DYMsg(r52, @selector(reloadData));

label_0x1a3244: ;
    if (!r42) goto label_0x1a32bc;
    r54 = NSArray0__struct.count;
    if (!r54) goto label_0x1a32bc;
    if (arg0[0x58] > 0x77) goto label_0x1a32bc;
    r55 = DYCallSDK(dispatch_time, 0, 0x11e1a300);
    r56 = DYCallSDK(dispatch_after, r55, dispatch_main_q, &local_0x18);
    goto label_0x1a32f8;

label_0x1a32bc: ;
    r57 = DYMsg(*(arg0 + 0x48), @selector(friends));
    r58 = DYMsg(r57, @selector(count));
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r60 = DYMsg(*(arg0 + 0x48), @selector(finishMutualScanWithNote:), r59);

label_0x1a32f8: ;
    if (stack_chk_guard != v8) goto label_0x1a3354;
    return *(arg0 + 0x48);

label_0x1a3318: ;
    r61 = hook_or_fn_0x1a2a24(DYVal(NSArray0__struct), @"userList");
    if (r61) goto label_0x1a2ec4;
    r62 = hook_or_fn_0x1a2a24(DYVal(NSArray0__struct), @"followings");
    if (r62) goto label_0x1a2f00;
    goto label_0x1a2f08;

label_0x1a3354: ;

label_0x1a2f08: ;
label_0x1a2f20: ;
label_0x1a2f64: ;
label_0x1a2f68: ;
label_0x1a3024: ;
label_0x1a302c: ;
label_0x1a304c: ;
label_0x1a3050: ;
label_0x1a30a0: ;
label_0x1a30d4: ;
label_0x1a30e0: ;
label_0x1a30f8: ;
label_0x1a3198: ;
label_0x1a31a0: ;
label_0x1a3304: ;
    return (DYVal)DYVal();
}

// [0x1a3358..0x1a3384]
DYVal hook_or_fn_0x1a3358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 8, arg3);
}

// [0x1a3384..0x1a33b4]
DYVal hook_or_fn_0x1a3384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1a33b4..0x1a33cc]
DYVal hook_or_fn_0x1a33b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v8, v9;
    return DYMsg(v8, @selector(fetchNextNativePage:gen:myUID:mySecUID:), (v9 + 1), arg3, v4, arg0[0x30]);
}

// [0x1a33cc..0x1a345c]
DYVal hook_or_fn_0x1a33cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x38);
}

// [0x1a345c..0x1a38a0] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1a345c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x40, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v3, v4, v8;
    if (!*(arg0 + 0x38)) goto label_0x1a3874;
    r1 = DYMsg(*(arg0 + 0x38), @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a3874;
    r2 = DYMsg(*(arg0 + 0x38), @selector(scanGeneration));
    if (r2 != arg0[0x40]) goto label_0x1a3874;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1a34b4;
    goto label_0x1a34b8;

label_0x1a34b4: ;
    r5 = DYMsg(0, @selector(objectForKeyedSubscript:), @"followings");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"followings");
    if (!(r7 & 1)) goto label_0x1a3500;
    r8 = DYMsg(0, @selector(objectForKeyedSubscript:), @"followings");
    goto label_0x1a3550;

label_0x1a3500: ;
    r9 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    r10 = DYMsg(r8[0xc48], @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"user_list");
    if (!(r11 & 1)) goto label_0x1a3548;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    goto label_0x1a354c;
    r13 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r14 = DYMsg(r13, @selector(count));
    r15 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (!r15) goto label_0x1a35c8;

label_0x1a358c: ;

label_0x1a3590: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a35a0;
    r16 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x1a35a0: ;
    r17 = DYMsg(*(arg0 + 0x38), @selector(ingestUserDict:forceMutual:), v8[0], 0);
    if ((0 + 1) < r15) goto label_0x1a3590;
    r18 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (r18) goto label_0x1a358c;
    r19 = DYMsg(0, @selector(objectForKeyedSubscript:), @"has_more");
    r20 = DYMsg(r19, @selector(boolValue));
    r21 = DYMsg(0, @selector(objectForKeyedSubscript:), @"min_time");
    r22 = DYMsg(r21, @selector(longLongValue));
    r23 = DYMsg(0, @selector(objectForKeyedSubscript:), @"offset");
    r24 = DYMsg(r23, @selector(longLongValue));
    if (r22 > 0) goto label_0x1a3640;

label_0x1a3640: ;
    if (r24 > arg0[0x50]) goto label_0x1a365c;
    r25 = NSArray0__struct.count;

label_0x1a365c: ;
    if (r22 < 1) goto label_0x1a3674;
    if (r22 != arg0[0x48]) goto label_0x1a3680;

label_0x1a3674: ;
    if (r24 <= arg0[0x50]) goto label_0x1a3688;

label_0x1a3680: ;
    goto label_0x1a3698;
    r26 = NSArray0__struct.count;
    r27 = NSArray0__struct.count;
    if (!r27) goto label_0x1a36a8;
    goto label_0x1a36b0;

label_0x1a36a8: ;

label_0x1a36b0: ;
    r28 = DYMsg(*(arg0 + 0x38), @selector(scannedFollowingTotal));
    r29 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r30 = DYMsg(r29, @selector(count));
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"阶段 3/3 · 关注分页第 %ld 页（已扫 %ld 条），找到 %lu 位互关…");
    r32 = DYMsg(*(arg0 + 0x38), @selector(statusLabel));
    r33 = DYMsg(r32, @selector(setText:), r31);
    r34 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r35 = DYMsg(r34, @selector(count));
    if (r35 == r14) goto label_0x1a375c;
    r36 = DYMsg(*(arg0 + 0x38), @selector(rebuildFilteredList));
    r37 = DYMsg(*(arg0 + 0x38), @selector(refreshBottomBar));
    r38 = DYMsg(*(arg0 + 0x38), @selector(tableView));
    r39 = DYMsg(r38, @selector(reloadData));

label_0x1a375c: ;
    if (!r20) goto label_0x1a37fc;
    r40 = NSArray0__struct.count;
    if ((r40 != 0) > 1) goto label_0x1a37fc;
    if (arg0[0x60] > 0x95) goto label_0x1a37fc;
    r41 = DYCallSDK(dispatch_time, 0, 0x10b07600);
    r42 = DYCallSDK(dispatch_after, r41, dispatch_main_q, &local_0x40);
    goto label_0x1a3868;

label_0x1a37fc: ;
    r43 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r44 = DYMsg(r43, @selector(count));
    if (!r44) goto label_0x1a381c;
    goto label_0x1a382c;

label_0x1a381c: ;
    r45 = DYMsg(*(arg0 + 0x38), @selector(scannedFollowingTotal));
    if (!r45) goto label_0x1a3888;
    r46 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r47 = DYMsg(r46, @selector(count));
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r49 = DYMsg(*(arg0 + 0x38), @selector(finishMutualScanWithNote:), r48);

label_0x1a3868: ;
    if (stack_chk_guard != v8) goto label_0x1a389c;
    return *(arg0 + 0x38);

label_0x1a3888: ;
    r50 = DYMsg(*(arg0 + 0x38), @selector(startNativeFollowingFallbackGen:myUID:mySecUID:), r48[0x40], v3, v4);
    goto label_0x1a386c;

label_0x1a389c: ;

label_0x1a34b8: ;
label_0x1a3548: ;
label_0x1a354c: ;
label_0x1a3550: ;
label_0x1a35c8: ;
label_0x1a3688: ;
label_0x1a3698: ;
label_0x1a382c: ;
label_0x1a386c: ;
label_0x1a3874: ;
    return (DYVal)DYVal();
}

// [0x1a38a0..0x1a38d4]
DYVal hook_or_fn_0x1a38a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v5, v6, v7, v8, v9;
    r1 = DYMsg(v8, @selector(fetchNetworkFollowingMaxTime:offset:pageIdx:stalePages:gen:myUID:mySecUID:), arg2, arg3, (v9 + 1), v5, v6, v7, v8);
    return r1;
}

// [0x1a38d4..0x1a3958]
DYVal hook_or_fn_0x1a38d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x38);
}

// [0x1a3958..0x1a3c4c] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1a3958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x18, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v7, v8;
    if (!*(arg0 + 0x38)) goto label_0x1a3c34;
    r1 = DYMsg(*(arg0 + 0x38), @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a3c34;
    r2 = DYMsg(*(arg0 + 0x38), @selector(scanGeneration));
    if (r2 != arg0[0x40]) goto label_0x1a3c34;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1a39a8;
    goto label_0x1a39ac;

label_0x1a39a8: ;
    r5 = DYMsg(0, @selector(objectForKeyedSubscript:), @"friends");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"friends");
    if (!(r7 & 1)) goto label_0x1a39fc;
    r8 = DYMsg(0, @selector(objectForKeyedSubscript:), @"friends");
    goto label_0x1a3a3c;
    r9 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    r10 = DYMsg(r8[0xc48], @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"user_list");
    if (!(r11 & 1)) goto label_0x1a3a34;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    goto label_0x1a3a38;
    r13 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r13) goto label_0x1a3aa4;

label_0x1a3a5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a3a6c;
    r14 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x1a3a6c: ;
    r15 = DYMsg(*(arg0 + 0x38), @selector(ingestUserDict:forceMutual:), v8[0], 1);
    if ((0 + 1) < r13) goto label_0x1a3a60;
    r16 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r16) goto label_0x1a3a5c;
    goto label_0x1a3aa8;

label_0x1a3aa4: ;
    r17 = DYMsg(0, @selector(objectForKeyedSubscript:), @"has_more");
    r18 = DYMsg(r17, @selector(boolValue));
    r19 = DYMsg(0, @selector(objectForKeyedSubscript:), @"cursor");
    r20 = DYMsg(r19, @selector(longLongValue));
    if (!1) goto label_0x1a3afc;
    goto label_0x1a3b00;

label_0x1a3afc: ;

label_0x1a3b00: ;
    r21 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r22 = DYMsg(r21, @selector(count));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"阶段 2/3 · 互关好友表第 %ld 页，已发现 %lu 位互关…");
    r24 = DYMsg(*(arg0 + 0x38), @selector(statusLabel));
    r25 = DYMsg(r24, @selector(setText:), r23);
    r26 = DYMsg(*(arg0 + 0x38), @selector(rebuildFilteredList));
    r27 = DYMsg(*(arg0 + 0x38), @selector(refreshBottomBar));
    r28 = DYMsg(*(arg0 + 0x38), @selector(tableView));
    r29 = DYMsg(r28, @selector(reloadData));
    if (!r18) goto label_0x1a3c10;
    r30 = NSArray0__struct.count;
    if (!r30) goto label_0x1a3c10;
    if (r20 > arg0[0x58]) goto label_0x1a3c10;
    if (arg0[0x50] > 0x63) goto label_0x1a3c10;
    r31 = DYCallSDK(dispatch_time, 0, 0xee6b280, r23);
    r32 = DYCallSDK(dispatch_after, r31, dispatch_main_q, &local_0x18);
    goto label_0x1a3c2c;

label_0x1a3c10: ;
    r33 = DYMsg(*(arg0 + 0x38), @selector(fetchNetworkFollowingMaxTime:offset:pageIdx:stalePages:gen:myUID:mySecUID:), 0, 0, 1, 0, arg0[0x30][0x40], v7, v8);
    if (stack_chk_guard != v8) goto label_0x1a3c48;
    return *(arg0 + 0x38);

label_0x1a3c48: ;

label_0x1a39ac: ;
label_0x1a39fc: ;
label_0x1a3a34: ;
label_0x1a3a38: ;
label_0x1a3a3c: ;
label_0x1a3a60: ;
label_0x1a3aa8: ;
label_0x1a3c2c: ;
label_0x1a3c34: ;
    return (DYVal)DYVal();
}

// [0x1a3c4c..0x1a3c68]
DYVal hook_or_fn_0x1a3c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v6, v7, v8, v9;
    return DYMsg(v8, @selector(fetchFriendListCursor:pageIdx:emptyStreak:gen:myUID:mySecUID:), arg2, (v9 + 1), v4, arg0[0x50], v6, v7);
}

// [0x1a3c68..0x1a3cf0]
DYVal hook_or_fn_0x1a3c68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x38);
}

// [0x1a3cf0..0x1a406c] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1a3cf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x30, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v6, v7, v8;
    if (!*(arg0 + 0x38)) goto label_0x1a4054;
    r1 = DYMsg(*(arg0 + 0x38), @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a4054;
    r2 = DYMsg(*(arg0 + 0x38), @selector(scanGeneration));
    if (r2 != arg0[0x40]) goto label_0x1a4054;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1a3d40;
    goto label_0x1a3d44;

label_0x1a3d40: ;
    r5 = DYMsg(0, @selector(objectForKeyedSubscript:), @"followings");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"followings");
    if (!(r7 & 1)) goto label_0x1a3d94;
    r8 = DYMsg(0, @selector(objectForKeyedSubscript:), @"followings");
    goto label_0x1a3dd8;
    r9 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"user_list");
    if (!(r11 & 1)) goto label_0x1a3dd0;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    goto label_0x1a3dd4;
    r13 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r13) goto label_0x1a3eb0;

label_0x1a3e0c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a3e1c;
    r14 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x1a3e1c: ;
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"follow_status");
    r16 = DYMsg(r15, @selector(integerValue));
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"follower_status");
    r18 = DYMsg(r17, @selector(integerValue));
    if (r18 != 1) goto label_0x1a3e7c;
    r19 = DYMsg(*(arg0 + 0x38), @selector(ingestUserDict:forceMutual:), v8[0], 1);
    if ((0 + 1) < r13) goto label_0x1a3e10;
    goto label_0x1a3e9c;

label_0x1a3e7c: ;
    if (r16) goto label_0x1a3e70;
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"follow_status");
    if (!r20) goto label_0x1a3e64;
    goto label_0x1a3e70;
    r21 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r21) goto label_0x1a3e0c;
    r22 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"has_more");
    r23 = DYMsg(r22, @selector(boolValue));
    r24 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"min_time");
    r25 = DYMsg(r24, @selector(longLongValue));
    if (r25 > 0) goto label_0x1a3f20;
    r26 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"max_time");
    r27 = DYMsg(r26, @selector(longLongValue));
    r28 = DYMsg(*(arg0 + 0x38), @selector(friends));
    r29 = DYMsg(r28, @selector(count));
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"阶段 1/3 · IM 关系链第 %ld 页，已发现 %lu 位互关…");
    r31 = DYMsg(*(arg0 + 0x38), @selector(statusLabel));
    r32 = DYMsg(r31, @selector(setText:), r30);
    r33 = DYMsg(*(arg0 + 0x38), @selector(rebuildFilteredList));
    r34 = DYMsg(*(arg0 + 0x38), @selector(refreshBottomBar));
    r35 = DYMsg(*(arg0 + 0x38), @selector(tableView));
    r36 = DYMsg(r35, @selector(reloadData));
    if (!r23) goto label_0x1a4038;
    r37 = NSArray0__struct.count;
    if (!r37) goto label_0x1a4038;
    if (r27 < 1) goto label_0x1a4038;
    if (r27 == NSArray0__struct[0x50]) goto label_0x1a4038;
    if (NSArray0__struct[0x48] > 39) goto label_0x1a4038;
    r38 = DYCallSDK(dispatch_time, 0, 0xee6b280, r30, &local_0xc0);
    r39 = DYCallSDK(dispatch_after, r38, dispatch_main_q, &local_0x30, &local_0xc0);
    goto label_0x1a404c;

label_0x1a4038: ;
    r40 = DYMsg(*(arg0 + 0x38), @selector(fetchFriendListCursor:pageIdx:emptyStreak:gen:myUID:mySecUID:), 0, 1, 0, NSArray0__struct[0x40], v6, v7);
    if (stack_chk_guard != v8) goto label_0x1a4068;
    return *(arg0 + 0x38);

label_0x1a4068: ;

label_0x1a3d44: ;
label_0x1a3d94: ;
label_0x1a3dd0: ;
label_0x1a3dd4: ;
label_0x1a3dd8: ;
label_0x1a3e10: ;
label_0x1a3e64: ;
label_0x1a3e70: ;
label_0x1a3e9c: ;
label_0x1a3eb0: ;
label_0x1a3f20: ;
label_0x1a404c: ;
label_0x1a4054: ;
    return (DYVal)DYVal();
}

// [0x1a406c..0x1a4084]
DYVal hook_or_fn_0x1a406c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5, v6, v8, v9;
    return DYMsg(v8, @selector(fetchIMSpotlightRelationMaxTime:pageIdx:gen:myUID:mySecUID:), arg2, (v9 + 1), v4, v5, v6);
}

// [0x1a4084..0x1a42b8] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1a4084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x1a4298;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a40d8;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"http");
    goto label_0x1a4298;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, @"http", arg3);
    if (!(r5 & 1)) goto label_0x1a415c;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"url_list");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"url_list", arg3);
    if (!(r8 & 1)) goto label_0x1a4158;
    r9 = DYMsg(r6, @selector(count));
    if (!r9) goto label_0x1a4158;
    r10 = DYMsg(r6, @selector(firstObject));
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"url_list", arg3);
    if (!(r12 & 1)) goto label_0x1a4158;
    r13 = DYMsg(r6, @selector(firstObject));
    goto label_0x1a4298;
    r14 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r14) goto label_0x1a4294;

label_0x1a4184: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1a41a0;
    r15 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x1a41a0: ;
    r16 = hook_or_fn_0x1a2a24(arg0, v8[0]);
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17);
    if (!(r18 & 1)) goto label_0x1a4240;
    r19 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r19) goto label_0x1a4260;

label_0x1a41f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a4200;
    r20 = DYCallSDK(objc_enumerationMutation, r16);
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r21);
    if (!(r22 & 1)) goto label_0x1a421c;
    r23 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"http");
    if (r23) goto label_0x1a4248;
    if ((0 + 1) < r19) goto label_0x1a41f4;
    r24 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r24) goto label_0x1a41f0;
    goto label_0x1a4258;
    goto label_0x1a4274;

label_0x1a4258: ;
    goto label_0x1a4264;

label_0x1a4260: ;
    if (!1) goto label_0x1a4298;
    if ((0 + 1) < r14) goto label_0x1a418c;
    r25 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r25) goto label_0x1a4184;
    if (stack_chk_guard != v8) goto label_0x1a42b4;
    return @"";

label_0x1a42b4: ;

label_0x1a40d8: ;
label_0x1a4158: ;
label_0x1a415c: ;
label_0x1a418c: ;
label_0x1a41f4: ;
label_0x1a4200: ;
label_0x1a421c: ;
label_0x1a4240: ;
label_0x1a4248: ;
label_0x1a4264: ;
label_0x1a4274: ;
label_0x1a4294: ;
label_0x1a4298: ;
    return (DYVal)DYVal();
}

// [0x1a42b8..0x1a4348] // GlobalBlock struct @ 0x73f7b0
DYVal __global_block_invoke_0x1a42b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(selected));
    r2 = DYMsg(arg2, @selector(selected));
    if (r1 == r2) goto label_0x1a4304;
    r3 = DYMsg(arg1, @selector(selected));
    goto label_0x1a4338;

label_0x1a4304: ;
    r4 = DYMsg(((r3 != 0) ? -1 : (-1 + 1)), @selector(displayTitle));
    r5 = DYMsg(arg2, @selector(displayTitle));
    r6 = DYMsg(r4, @selector(localizedStandardCompare:), r5);
    return r6;

label_0x1a4338: ;
    return (DYVal)DYVal();
}

// [0x1a4348..0x1a439c]
DYVal hook_or_fn_0x1a4348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1a26e4(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1a2a24(r1, @"secUserID", arg2, arg3);
    r3 = hook_or_fn_0x1a2a8c(r2, @"secUserID", arg2, arg3);
    return r3;
}

// [0x1a439c..0x1a43fc]
DYVal hook_or_fn_0x1a439c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1a43ec;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x1a43ec: ;
    return (DYVal)DYVal();
}

// [0x1a43fc..0x1a44ac] // Refs: DAITheme, NSString
DYVal hook_or_fn_0x1a43fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    g_data_0x88ba31 = 1;
    r1 = DYMsg(arg0[0x20], @selector(count));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"🔥 开始向 %lu 位好友测试发送「%@」…");
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(amberAccent));
    r4 = hook_or_fn_0x1a439c(r2, r3, @"🔥 开始向 %lu 位好友测试发送「%@」…", arg3);
    r5 = hook_or_fn_0x1a2440(r2, r3, @"🔥 开始向 %lu 位好友测试发送「%@」…", arg3);
    r6 = DYMsg(arg0[0x20], @selector(count));
    r7 = hook_or_fn_0x1a44ac(arg0[0x20], 0, 1, r5);
    return r5;
}

// [0x1a44ac..0x1a4660] // Refs: DAIConfig, DAITheme, NSString
DYVal hook_or_fn_0x1a44ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x18;
    DYVal v0, v5;
    r1 = DYMsg(arg0, @selector(count));
    if (arg1 >= r1) goto label_0x1a4584;
    r2 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), arg1);
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(autoSparkMessageText));
    r5 = hook_or_fn_0x1a46e4(r2, r4, &local_0x18, arg3);
    goto label_0x1a464c;

label_0x1a4584: ;
    g_data_0x88ba31 = 0;
    r6 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    if (!(arg2 & 1)) goto label_0x1a45e8;
    r7 = DYMsg(arg0, @selector(count));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"🔥 测试发送结束：成功 %ld / %lu 位");
    if (v5 >= 1) goto label_0x1a462c;
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    goto label_0x1a4638;

label_0x1a45e8: ;
    r10 = DYMsg(r6, @selector(autoSparkHideAllToast));
    if ((r10 & 1)) goto label_0x1a4648;
    r11 = DYMsg(r6, @selector(autoSparkShowAllDoneToast));
    if (v5 < 1) goto label_0x1a4648;
    if (!r11) goto label_0x1a4648;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ 今日火花已全部发送完毕（共 %ld 位）");

label_0x1a462c: ;
    r13 = DYMsg(v0, @selector(emeraldAccent));
    r14 = hook_or_fn_0x1a439c(r12, r13);

label_0x1a4648: ;

label_0x1a464c: ;
    return arg0;

label_0x1a4638: ;
    return (DYVal)DYVal();
}

// [0x1a4660..0x1a46e4]
DYVal hook_or_fn_0x1a4660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0[0x20];
}

// [0x1a46e4..0x1a6290] // Refs: AWEIMMessageConversation, AWEIMSendMessageController, AWEIMTextMessage, IESIMSendMessageModel
DYVal hook_or_fn_0x1a46e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271;
    DYVal local_0x140, local_0x180, local_0x1e8, local_0x1f0, local_0x230, local_0x270, local_0x2b0, local_0x2f0, local_0x330, local_0x370, local_0x3b0, local_0x430;
    DYVal local_0x4b0, local_0x530, local_0x5b0, local_0x630, local_0x6b0, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v29, v8, v9, w1, w8;
    if (g_data_0x88d4e8) goto label_0x1a4afc;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@[@"AWEIMSendMessageController", @"AWEIMShareAndForwardMessageSender", @"AWEIMShareModel", @"AWEIMMessageConversation", @"AWEIMTextMessage", @"TIMXOConversation", @"TIMXMessageSender", @"TIMXConversationORMCacheServiceIMPL", @"IESIMClient", @"IESIMConversationDataManager", @"TIMXSDKInstance", @"TIMXOSDKInstance"], @selector(countByEnumeratingWithState:objects:count:), &local_0x6b0, (v29 - 0xf0), 16);
    if (!r2) goto label_0x1a4aa0;

label_0x1a477c: ;

label_0x1a4780: ;
    if ((*DYVal(v8)) == (*DYVal(r2))) goto label_0x1a47a0;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMSendMessageController", @"AWEIMShareAndForwardMessageSender", @"AWEIMShareModel", @"AWEIMMessageConversation", @"AWEIMTextMessage", @"TIMXOConversation", @"TIMXMessageSender", @"TIMXConversationORMCacheServiceIMPL", @"IESIMClient", @"IESIMConversationDataManager", @"TIMXSDKInstance", @"TIMXOSDKInstance"]);

label_0x1a47a0: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1a4a70;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, v8[0]));
    r6 = DYCallSDK(class_copyMethodList, r5, &local_0x630);

label_0x1a47e0: ;
    if (0 >= 0) goto label_0x1a48f4;
    r7 = DYMsg(r4, @selector(count));
    if (r7 >= 8) goto label_0x1a48f4;
    r8 = DYCallSDK(method_getName, r6[0]);
    r9 = DYCallSDK(NSStringFromSelector, r8);
    r10 = DYMsg(r9, @selector(lowercaseString));
    r11 = DYMsg(r10, @selector(containsString:), @"share");
    if ((r11 & 1)) goto label_0x1a48bc;
    r12 = DYMsg(r10, @selector(containsString:), @"inst");
    if ((r12 & 1)) goto label_0x1a48bc;
    r13 = DYMsg(r10, @selector(containsString:), @"conv");
    if ((r13 & 1)) goto label_0x1a48bc;
    r14 = DYMsg(r10, @selector(containsString:), @"root");
    if ((r14 & 1)) goto label_0x1a48bc;
    r15 = DYMsg(r10, @selector(containsString:), @"send");
    if ((r15 & 1)) goto label_0x1a48bc;
    r16 = DYMsg(r10, @selector(containsString:), @"default");
    if ((r16 & 1)) goto label_0x1a48bc;
    r17 = DYMsg(r10, @selector(containsString:), @"model");
    if ((r17 & 1)) goto label_0x1a48bc;
    r18 = DYMsg(r10, @selector(containsString:), @"create");
    if (!r18) goto label_0x1a48e4;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%@");
    r20 = DYMsg(r4, @selector(addObject:), r19);
    goto label_0x1a47e0;
    r21 = DYCallSDK(free, r6, r19);
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r23 = DYCallSDK(class_copyMethodList, DYCallSDK(NSClassFromString, v8[0]), &local_0x5b0, r19);

label_0x1a4924: ;
    if (0 >= 0) goto label_0x1a49f0;
    r24 = DYMsg(r22, @selector(count));
    if (r24 >= 8) goto label_0x1a49f0;
    r25 = DYCallSDK(method_getName, r23[0]);
    r26 = DYCallSDK(NSStringFromSelector, r25);
    r27 = DYMsg(r26, @selector(lowercaseString));
    r28 = DYMsg(r27, @selector(containsString:), @"initwith");
    if ((r28 & 1)) goto label_0x1a49bc;
    r29 = DYMsg(r27, @selector(containsString:), @"sendmessage");
    if ((r29 & 1)) goto label_0x1a49bc;
    r30 = DYMsg(r27, @selector(containsString:), @"rootobject");
    if ((r30 & 1)) goto label_0x1a49bc;
    r31 = DYMsg(r27, @selector(containsString:), @"conversationwith");
    if ((r31 & 1)) goto label_0x1a49bc;
    r32 = DYMsg(r27, @selector(containsString:), @"sendtext");
    if (!r32) goto label_0x1a49e0;
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"-%@");
    r34 = DYMsg(r22, @selector(addObject:), r33);
    goto label_0x1a4924;
    r35 = DYCallSDK(free, r23, r33);
    r36 = DYMsg(r4, @selector(componentsJoinedByString:), @",");
    r37 = DYMsg(r22, @selector(componentsJoinedByString:), @",");
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ [%@ | %@]");
    r39 = DYMsg(r1, @selector(addObject:), r38);

label_0x1a4a70: ;
    if ((0 + 1) < r2) goto label_0x1a4780;
    r40 = DYMsg(@[@"AWEIMSendMessageController", @"AWEIMShareAndForwardMessageSender", @"AWEIMShareModel", @"AWEIMMessageConversation", @"AWEIMTextMessage", @"TIMXOConversation", @"TIMXMessageSender", @"TIMXConversationORMCacheServiceIMPL", @"IESIMClient", @"IESIMConversationDataManager", @"TIMXSDKInstance", @"TIMXOSDKInstance"], @selector(countByEnumeratingWithState:objects:count:), &local_0x6b0, (v29 - 0xf0), 16);
    if (r40) goto label_0x1a477c;
    r41 = DYMsg(r1, @selector(count));
    if (!r41) goto label_0x1a4acc;
    r42 = DYMsg(r1, @selector(componentsJoinedByString:), @"\n");
    goto label_0x1a4ad4;

label_0x1a4acc: ;

label_0x1a4ad4: ;
    g_data_0x88d4e8 = @"(未探测到关键 IM 类)";
    if (((r41 == 0) & 1)) goto label_0x1a4af8;

label_0x1a4afc: ;
    r43 = hook_or_fn_0x1a2440();
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x1a4bb8;
    r45 = DYMsg(arg0, @selector(uid));
    r46 = DYMsg(r45, @selector(length));
    if ((r46 == 0)) goto label_0x1a4bb8;
    r47 = DYMsg(arg0, @selector(uid));
    r48 = DYMsg(r43, @selector(length));
    if (!r48) goto label_0x1a4bd0;
    r49 = DYMsg(r47, @selector(length));
    if (!r49) goto label_0x1a4bd0;
    r50 = DYMsg(r43, @selector(longLongValue));
    r51 = DYMsg(r47, @selector(longLongValue));
    if (r50 >= 1) goto label_0x1a4bdc;
    r52 = DYMsg(r43, @selector(compare:), r47);
    r53 = DYMsg(r43, @selector(compare:), r47);
    goto label_0x1a4bf0;
    r54 = (arg2[0x10])(arg2, 0, @"未获取到登录账号或好友 UID");
    goto label_0x1a6180;
    goto label_0x1a4c14;

label_0x1a4bdc: ;
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"0:1:%@:%@");
    r56 = DYMsg(arg1, @selector(length));
    r57 = hook_or_fn_0x1a6290(((r56 == 0) ? DYVal(@"🔥" ) : DYVal(arg1)), @"0:1:%@:%@");
    r58 = DYMsg(arg0, @selector(uid));
    r59 = DYMsg(arg0, @selector(secUid));
    r60 = DYMsg(r55, @selector(length));
    if (!r60) goto label_0x1a51cc;
    r61 = hook_or_fn_0x1a6290(r60, @"0:1:%@:%@");
    if (!r61) goto label_0x1a4f80;
    r62 = DYMsg(@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"], @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xf0), 16);
    if (!r62) goto label_0x1a4e80;

label_0x1a4ce4: ;

label_0x1a4ce8: ;
    if ((*DYVal(v8)) == v9) goto label_0x1a4d04;
    r63 = DYCallSDK(objc_enumerationMutation, @[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"]);

label_0x1a4d04: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1a4e50;
    r64 = DYMsg(@[@"instanceWithRootObject:identifier:", @"conversationWithRootObject:identifier:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x6b0, 16);
    if (!r64) goto label_0x1a4db4;

label_0x1a4d38: ;

label_0x1a4d3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a4d4c;
    r65 = DYCallSDK(objc_enumerationMutation, @[@"instanceWithRootObject:identifier:", @"conversationWithRootObject:identifier:"]);

label_0x1a4d4c: ;
    r66 = DYCallSDK(NSSelectorFromString, v8[0]);
    r67 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r66);
    if (!(r67 & 1)) goto label_0x1a4d80;
    r68 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r66, r61);
    if (r68) goto label_0x1a51e0;
    if ((0 + 1) < r64) goto label_0x1a4d3c;
    goto label_0x1a4da0;
    if (r66 != 1) goto label_0x1a61b8;
    r69 = DYCallSDK(objc_begin_catch, r68, r66, r61, r55);
    r70 = DYCallSDK(objc_end_catch, r69, r66, r61, r55);
    goto label_0x1a4d80;

label_0x1a4da0: ;
    r71 = DYMsg(@[@"instanceWithRootObject:identifier:", @"conversationWithRootObject:identifier:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x6b0, 16);
    if (r71) goto label_0x1a4d38;
    r72 = DYMsg(@[@"conversationWithIdentifier:rootObject:", @"conversationWithIdentifier:inRootObject:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2f0, &local_0x630, 16);
    if (!r72) goto label_0x1a4e50;

label_0x1a4dd4: ;

label_0x1a4dd8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a4de8;
    r73 = DYCallSDK(objc_enumerationMutation, @[@"conversationWithIdentifier:rootObject:", @"conversationWithIdentifier:inRootObject:"]);

label_0x1a4de8: ;
    r74 = DYCallSDK(NSSelectorFromString, v8[0]);
    r75 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r74);
    if (!(r75 & 1)) goto label_0x1a4e1c;
    r76 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r74, r55);
    if (r76) goto label_0x1a51e0;
    if ((0 + 1) < r72) goto label_0x1a4dd8;
    goto label_0x1a4e3c;
    if (r74 != 1) goto label_0x1a61b8;
    r77 = DYCallSDK(objc_begin_catch, r76, r74, r55, r61);
    r78 = DYCallSDK(objc_end_catch, r77, r74, r55, r61);
    goto label_0x1a4e1c;

label_0x1a4e3c: ;
    r79 = DYMsg(@[@"conversationWithIdentifier:rootObject:", @"conversationWithIdentifier:inRootObject:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2f0, &local_0x630, 16);
    if (r79) goto label_0x1a4dd4;

label_0x1a4e50: ;
    if ((0 + 1) < v8) goto label_0x1a4ce8;
    r80 = DYMsg(@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"], @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xf0), 16);
    if (v8) goto label_0x1a4ce4;

label_0x1a4e80: ;
    if (!DYCallSDK(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL")) goto label_0x1a4f80;
    r81 = DYCallSDK(NSSelectorFromString, @"instanceWithRootObject:");
    r82 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL"), r81);
    if (!(r82 & 1)) goto label_0x1a4ec0;
    r83 = DYMsg(DYCallSDK(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL"), r81, r61);
    if (r83) goto label_0x1a4ed8;

label_0x1a4ec0: ;
    r84 = hook_or_fn_0x1a6560(DYCallSDK(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL"));
    if (!r84) goto label_0x1a4f80;
    r85 = DYMsg(@[@"conversationWithIdentifier_QueryFromCache:", @"conversationWithIdentifier_QueryFromDB:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x5b0, 16);
    if (!r85) goto label_0x1a4f7c;

label_0x1a4f08: ;

label_0x1a4f0c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a4f1c;
    r86 = DYCallSDK(objc_enumerationMutation, @[@"conversationWithIdentifier_QueryFromCache:", @"conversationWithIdentifier_QueryFromDB:"]);

label_0x1a4f1c: ;
    r87 = DYCallSDK(NSSelectorFromString, v8[0]);
    r88 = DYCallSDK(objc_opt_respondsToSelector, r84, r87);
    if (!(r88 & 1)) goto label_0x1a4f48;
    r89 = DYMsg(r84, r87, r55);
    if (r89) goto label_0x1a51d4;
    if ((0 + 1) < r85) goto label_0x1a4f0c;
    goto label_0x1a4f68;
    if (r87 != 1) goto label_0x1a61b8;
    r90 = DYCallSDK(objc_begin_catch, r89, r87, r55);
    r91 = DYCallSDK(objc_end_catch, r90, r87, r55);
    goto label_0x1a4f48;

label_0x1a4f68: ;
    r92 = DYMsg(@[@"conversationWithIdentifier_QueryFromCache:", @"conversationWithIdentifier_QueryFromDB:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x5b0, 16);
    if (r92) goto label_0x1a4f08;
    r93 = DYMsg(@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"], @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x530, 16);
    if (!r93) goto label_0x1a5038;

label_0x1a4fb8: ;

label_0x1a4fbc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a4fcc;
    r94 = DYCallSDK(objc_enumerationMutation, @[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"]);

label_0x1a4fcc: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1a5004;
    r95 = DYCallSDK(NSSelectorFromString, @"conversationWithIdentifier:");
    r96 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r95);
    if (!(r96 & 1)) goto label_0x1a5004;
    r97 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r95, r55);
    if (r97) goto label_0x1a51e0;
    if ((0 + 1) < r93) goto label_0x1a4fbc;
    goto label_0x1a5024;
    if (r95 != 1) goto label_0x1a61b8;
    r98 = DYCallSDK(objc_begin_catch, r97, r95, r55);
    r99 = DYCallSDK(objc_end_catch, r98, r95, r55);
    goto label_0x1a5004;

label_0x1a5024: ;
    r100 = DYMsg(@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"], @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x530, 16);
    if (r100) goto label_0x1a4fb8;
    r101 = DYMsg(@[@"TIMXOConversationManager", @"IESIMConversationDataManager", @"AWEIMConversationManager", @"IESIMConversationService"], @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x4b0, 16);
    if (!r101) goto label_0x1a51c4;

label_0x1a5064: ;

label_0x1a5068: ;
    if ((*DYVal(v8)) == (*DYVal(r101))) goto label_0x1a5080;
    r102 = DYCallSDK(objc_enumerationMutation, @[@"TIMXOConversationManager", @"IESIMConversationDataManager", @"AWEIMConversationManager", @"IESIMConversationService"]);

label_0x1a5080: ;
    r103 = hook_or_fn_0x1a6560(DYCallSDK(NSClassFromString, v8[0]));
    if (!r103) goto label_0x1a5190;
    r104 = DYMsg(@[@"conversationWithIdentifier:", @"conversationWithID:", @"conversationWithOtherUserID:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x430, 16);
    if (!r104) goto label_0x1a518c;

label_0x1a50c8: ;

label_0x1a50cc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a50e4;
    r105 = DYCallSDK(objc_enumerationMutation, @[@"conversationWithIdentifier:", @"conversationWithID:", @"conversationWithOtherUserID:"]);

label_0x1a50e4: ;
    r106 = DYCallSDK(NSSelectorFromString, v8[0]);
    r107 = DYCallSDK(objc_opt_respondsToSelector, r103, r106);
    if (!(r107 & 1)) goto label_0x1a5150;
    r108 = DYMsg(v8[0], @selector(containsString:), @"OtherUser");
    r109 = DYMsg(r103, r106, ((r108 != 0) ? DYVal(r58 ) : DYVal(r55)));
    if (!r109) goto label_0x1a513c;

label_0x1a513c: ;
    if (!(r109 == 0)) goto label_0x1a51d8;
    if ((0 + 1) < r104) goto label_0x1a50cc;
    goto label_0x1a5174;
    if (w1 != 1) goto label_0x1a61b8;
    r110 = DYCallSDK(objc_begin_catch, ((r108 != 0) ? DYVal(r58 ) : DYVal(r55)));
    r111 = DYCallSDK(objc_end_catch, r110);
    goto label_0x1a5150;
    r112 = DYMsg(@[@"conversationWithIdentifier:", @"conversationWithID:", @"conversationWithOtherUserID:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x430, 16);
    if (r112) goto label_0x1a50c8;

label_0x1a5190: ;
    if ((v9 + 1) < v8) goto label_0x1a5068;
    r113 = DYMsg(@[@"TIMXOConversationManager", @"IESIMConversationDataManager", @"AWEIMConversationManager", @"IESIMConversationService"], @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x4b0, 16);
    if (r113) goto label_0x1a5064;

label_0x1a51c4: ;
    goto label_0x1a51e0;

label_0x1a51cc: ;
    goto label_0x1a51e8;

label_0x1a51d4: ;

label_0x1a51e0: ;
    r114 = DYMsg(arg0, @selector(uid));
    r115 = DYMsg(arg0, @selector(secUid));
    r116 = DYMsg(r55, @selector(length));
    if (!r116) goto label_0x1a53bc;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageConversation")) goto label_0x1a53b8;
    r117 = DYMsg(@[@"conversationWithIdentifier:", @"conversationWithConversationID:", @"conversationWithID:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x630, (v29 - 0xf0), 16);
    if (!r117) goto label_0x1a52f4;

label_0x1a5284: ;

label_0x1a5288: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a5298;
    r118 = DYCallSDK(objc_enumerationMutation, @[@"conversationWithIdentifier:", @"conversationWithConversationID:", @"conversationWithID:"]);

label_0x1a5298: ;
    r119 = DYCallSDK(NSSelectorFromString, v8[0]);
    r120 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEIMMessageConversation"), r119);
    if (!(r120 & 1)) goto label_0x1a52c4;
    r121 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageConversation"), r119, r55);
    if (r121) goto label_0x1a53bc;
    if ((0 + 1) < r117) goto label_0x1a5288;
    goto label_0x1a52e4;
    if (r119 != 1) goto label_0x1a61b8;
    r122 = DYCallSDK(objc_begin_catch, r121, r119, r55);
    r123 = DYCallSDK(objc_end_catch, r122, r119, r55);
    goto label_0x1a52c4;

label_0x1a52e4: ;
    r124 = DYMsg(@[@"conversationWithIdentifier:", @"conversationWithConversationID:", @"conversationWithID:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x630, (v29 - 0xf0), 16);
    if (r124) goto label_0x1a5284;

label_0x1a52f4: ;
    r125 = DYMsg(@[@"initWithConversationID:", @"initWithConversationId:", @"initWithIdentifier:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x5b0, &local_0x6b0, 16);
    if (!r125) goto label_0x1a53b8;

label_0x1a5334: ;

label_0x1a5338: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1a5348;
    r126 = DYCallSDK(objc_enumerationMutation, @[@"initWithConversationID:", @"initWithConversationId:", @"initWithIdentifier:"]);

label_0x1a5348: ;
    r127 = DYCallSDK(NSSelectorFromString, v8[0]);
    r128 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageConversation"), @selector(instancesRespondToSelector:), r127);
    if (!r128) goto label_0x1a5384;
    r129 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageConversation"), @selector(alloc)), r127, r55);
    if (r129) goto label_0x1a53bc;
    if ((0 + 1) < r125) goto label_0x1a5338;
    goto label_0x1a53a4;
    if (r127 != 1) goto label_0x1a61b8;
    r130 = DYCallSDK(objc_begin_catch, r129, r127, r55);
    r131 = DYCallSDK(objc_end_catch, r130, r127, r55);
    goto label_0x1a5384;

label_0x1a53a4: ;
    r132 = DYMsg(@[@"initWithConversationID:", @"initWithConversationId:", @"initWithIdentifier:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x5b0, &local_0x6b0, 16);
    if (r132) goto label_0x1a5334;

label_0x1a53b8: ;

label_0x1a53bc: ;
    r133 = DYMsg(arg0, @selector(uid));
    r134 = DYMsg(arg0, @selector(secUid));
    if (!DYCallSDK(NSClassFromString, @"AWEIMTextMessage")) goto label_0x1a55e8;
    r135 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x6b0, 2);
    r136 = DYCallSDK(NSSelectorFromString, @"initWithContentDict:", (v29 - 0xf0), &local_0x6b0);
    r137 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMTextMessage"), @selector(instancesRespondToSelector:), r136);
    if (!r137) goto label_0x1a54bc;
    r138 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMTextMessage"), @selector(alloc)), r136, r135);
    if (r138) goto label_0x1a54d8;
    r139 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEIMTextMessage"), @selector(alloc)), @selector(init));
    if (!r139) goto label_0x1a5614;
    r140 = hook_or_fn_0x1a6620(r139, @"content", ((((r56 == 0) ? DYVal(@"🔥" ) : DYVal(arg1)) == 0) ? @"🔥" : ((r56 == 0) ? DYVal(@"🔥" ) : DYVal(arg1))), &local_0x6b0);

label_0x1a54d8: ;
    r141 = hook_or_fn_0x1a2440();
    r142 = hook_or_fn_0x1a4348(r141);
    r143 = hook_or_fn_0x1a6620(r139, @"aweType", @(9007199261256542));
    r144 = hook_or_fn_0x1a6620(r139, @"messageType", 0x8011e0);
    r145 = DYMsg(r141, @selector(length));
    if (!r145) goto label_0x1a5550;
    r146 = hook_or_fn_0x1a6620(r139, @"fromUid", r141);
    r147 = hook_or_fn_0x1a6620(r139, @"sender", r141);
    r148 = DYMsg(r142, @selector(length));
    if (!r148) goto label_0x1a556c;
    r149 = hook_or_fn_0x1a6620(r139, @"secFromUid", r142);
    r150 = DYMsg(r133, @selector(length));
    if (!r150) goto label_0x1a558c;
    r151 = hook_or_fn_0x1a6620(r139, @"toUid", r133);
    r152 = hook_or_fn_0x1a6620(r139, @"toUserID", r133);
    r153 = DYMsg(r134, @selector(length));
    if (!r153) goto label_0x1a55a8;
    r154 = hook_or_fn_0x1a6620(r139, @"secToUid", r134);

label_0x1a55a8: ;
    r155 = DYMsg(r55, @selector(length));
    if (!r155) goto label_0x1a55d0;
    r156 = hook_or_fn_0x1a6620(r139, @"conversationID", r55);
    r157 = hook_or_fn_0x1a6620(r139, @"belongingConversationIdentifier", r55);

label_0x1a55d0: ;
    goto label_0x1a5618;

label_0x1a55e8: ;
    goto label_0x1a561c;
    if (w1 != 1) goto label_0x1a61b8;
    r158 = DYCallSDK(objc_begin_catch, v0);
    r159 = DYCallSDK(objc_end_catch, r158);
    goto label_0x1a4ec0;
    if (w1 != 1) goto label_0x1a61b8;
    r160 = DYCallSDK(objc_begin_catch, r159);
    r161 = DYCallSDK(objc_end_catch, r160);

label_0x1a5614: ;
    r162 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!v0) goto label_0x1a572c;
    r163 = hook_or_fn_0x1a66ec(((r56 == 0) ? DYVal(@"🔥" ) : DYVal(arg1)), r55);
    if (!r163) goto label_0x1a573c;
    r164 = DYCallSDK(NSSelectorFromString, @"sendMessage:isSaveDB:error:", r55);
    r165 = DYMsg(v0, @selector(class));
    r166 = DYCallSDK(class_getInstanceMethod, r165, r164);
    if (!r166) goto label_0x1a5734;
    r167 = DYCallSDK(method_getNumberOfArguments, r166, r164);
    if (r167 != 5) goto label_0x1a5734;
    r168 = DYMsg(v0, r164, r163);
    if (!0) goto label_0x1a5748;
    r169 = DYMsg(0, @selector(localizedDescription));
    r170 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"TIMXConv1:%@");
    goto label_0x1a57a8;

label_0x1a572c: ;
    goto label_0x1a5978;

label_0x1a5734: ;
    goto label_0x1a57b0;

label_0x1a573c: ;
    goto label_0x1a58e8;
    r171 = hook_or_fn_0x1a6858(r168);
    if (!r171) goto label_0x1a57a4;
    r172 = DYMsg(v0, @selector(class));
    r173 = DYCallSDK(NSStringFromClass, r172);
    r174 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.sendMessage:isSaveDB:error:(%@)");
    goto label_0x1a58cc;

label_0x1a57a4: ;

label_0x1a57b0: ;
    r175 = DYCallSDK(NSSelectorFromString, @"sendMessage:error:");
    r176 = DYMsg(v0, @selector(class));
    r177 = DYCallSDK(class_getInstanceMethod, r176, r175);
    if (!r177) goto label_0x1a58e4;
    r178 = DYCallSDK(method_getNumberOfArguments, r177, r175);
    if (r178 != 4) goto label_0x1a58e4;
    r179 = DYCallSDK(method_getArgumentType, r177, 3, (v29 - 0xf0), 16);
    if (w8 != 0x5e) goto label_0x1a58e4;
    r180 = DYMsg(v0, r175, r163);
    if (!0) goto label_0x1a5878;
    r181 = DYMsg(0, @selector(localizedDescription));
    r182 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"TIMXConv2:%@");
    goto label_0x1a58d8;
    r183 = hook_or_fn_0x1a6858(r180, r175, @"TIMXConv2:%@", &local_0x630);
    if (!r183) goto label_0x1a58d4;
    r184 = DYMsg(v0, @selector(class));
    r185 = DYCallSDK(NSStringFromClass, r184, r175, @"TIMXConv2:%@", &local_0x630);
    r186 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.sendMessage:error:(%@)");

label_0x1a58cc: ;
    goto label_0x1a58ec;

label_0x1a58d4: ;

label_0x1a58e4: ;

label_0x1a58e8: ;
    if (!0) goto label_0x1a5968;
    r187 = DYMsg(arg0, @selector(nickname));
    r188 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ %@ -> %@");
    r189 = hook_or_fn_0x1a6a00(r188, @"✅ %@ -> %@");
    r190 = (arg2[0x10])(arg2, 1, 0);
    goto label_0x1a615c;

label_0x1a5968: ;
    if (!r188) goto label_0x1a5978;
    r191 = DYMsg(r162, @selector(addObject:), r188);
    goto label_0x1a597c;

label_0x1a5978: ;

label_0x1a597c: ;
    if ((*DYVal(0x88d4f8))) goto label_0x1a59d0;
    if (!r57) goto label_0x1a59d0;
    r192 = DYCallSDK(NSSelectorFromString, @"instanceWithRootObject:");
    if (!DYCallSDK(NSClassFromString, @"TIMXMessageSender")) goto label_0x1a5b54;
    r193 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"TIMXMessageSender"), r192);
    if (!(r193 & 1)) goto label_0x1a5b54;
    r194 = DYMsg(DYCallSDK(NSClassFromString, @"TIMXMessageSender"), r192, r57);

label_0x1a59d0: ;
    if (!v0) goto label_0x1a5b54;
    r195 = hook_or_fn_0x1a66ec(((r56 == 0) ? DYVal(@"🔥" ) : DYVal(arg1)), r55);
    r196 = DYCallSDK(NSSelectorFromString, @"sendMessageWithTemplate_refactor:error:", r55);
    if (!r195) goto label_0x1a5b28;
    r197 = DYCallSDK(objc_opt_respondsToSelector, v0, r196);
    if (!(r197 & 1)) goto label_0x1a5b28;
    r198 = DYMsg(v0, r196, r195);
    if (0) goto label_0x1a5abc;
    r199 = hook_or_fn_0x1a6858(r198, r196, r195, &local_0x1e8);
    if (!r199) goto label_0x1a5abc;
    r200 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"TIMXMessageSender.sendMessageWithTemplate_refactor:(%@)");
    r201 = DYMsg(arg0, @selector(nickname));
    r202 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ %@ -> %@");
    r203 = hook_or_fn_0x1a6a00(r202, r196, @"✅ %@ -> %@", &local_0x1e8);
    return (arg2[0x10])(arg2, 1, r200, &local_0x1e8);
    goto label_0x1a6150;
    r204 = DYMsg(r200, @selector(localizedDescription));
    r205 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"TIMXSender(res=%@,err=%@)");
    r206 = DYMsg(r162, @selector(addObject:), r205);
    goto label_0x1a5b58;
    goto label_0x1a6240;
    if (1 != 1) goto label_0x1a61b8;
    r207 = DYCallSDK(objc_begin_catch, r195, 1, r205, &local_0x1e8);
    r208 = DYCallSDK(objc_end_catch, r207, 1, r205, &local_0x1e8);

label_0x1a5b54: ;
    if ((*DYVal(0x88d500))) goto label_0x1a5b90;
    if (!DYCallSDK(NSClassFromString, @"AWEIMSendMessageController")) goto label_0x1a5b90;
    r209 = hook_or_fn_0x1a6560(DYCallSDK(NSClassFromString, @"AWEIMSendMessageController"));
    goto label_0x1a5b98;
    if (!(*DYVal(0x88d500))) goto label_0x1a5d90;
    if (!0) goto label_0x1a5d90;
    if (!v0) goto label_0x1a5cac;
    r210 = DYCallSDK(NSSelectorFromString, @"sendMessage:conversation:forwardMessage:mentionUsers:");
    r211 = DYMsg((*DYVal(0x88d500)), @selector(class));
    r212 = DYCallSDK(class_getInstanceMethod, r211, r210);
    if (!r212) goto label_0x1a5cac;
    r213 = DYCallSDK(method_getNumberOfArguments, r212, r210);
    if (r213 != 6) goto label_0x1a5cac;
    r214 = DYMsg((*DYVal(0x88d500)), r210, 0);
    r215 = hook_or_fn_0x1a6858(r214, r210, 0, v0);
    if (!r215) goto label_0x1a5c7c;
    r216 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"AWEIMSendMessageController.sendMessage:conv:(%@)");
    r217 = DYMsg(arg0, @selector(nickname));
    r218 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ %@ -> %@");
    r219 = hook_or_fn_0x1a6a00(r218, r210, @"✅ %@ -> %@", v0);
    return (arg2[0x10])(arg2, 1, r216, v0);
    goto label_0x1a6150;

label_0x1a5c7c: ;
    r220 = DYMsg(v0, @selector(stringWithFormat:), @"CtrlFull(res=%@)");
    r221 = DYMsg(r162, @selector(addObject:), r220);
    r222 = DYCallSDK(NSSelectorFromString, @"sendMessage:", r220);
    r223 = DYMsg((*DYVal(0x88d500)), @selector(class));
    r224 = DYCallSDK(class_getInstanceMethod, r223, r222, r220);
    if (!r224) goto label_0x1a5d90;
    r225 = DYCallSDK(method_getNumberOfArguments, r224, r222, r220);
    if (r225 != 3) goto label_0x1a5d90;
    r226 = DYMsg((*DYVal(0x88d500)), r222, 0);
    r227 = hook_or_fn_0x1a6858(r226, r222, 0);
    if (!r227) goto label_0x1a5d60;
    r228 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"AWEIMSendMessageController.sendMessage:(%@)");
    r229 = DYMsg(arg0, @selector(nickname));
    r230 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✅ %@ -> %@");
    r231 = hook_or_fn_0x1a6a00(r230, r222, @"✅ %@ -> %@");
    return (arg2[0x10])(arg2, 1, r228);
    goto label_0x1a6150;

label_0x1a5d60: ;
    r232 = DYMsg(v0, @selector(stringWithFormat:), @"CtrlSimple(res=%@)");
    r233 = DYMsg(r162, @selector(addObject:), r232);

label_0x1a5d90: ;
    if ((DYCallSDK(NSClassFromString, @"IESIMSendMessageModel") != 0) != 1) goto label_0x1a60fc;
    r234 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"IESIMSendMessageModel"), @selector(alloc)), @selector(init));
    if (!r234) goto label_0x1a60fc;
    r235 = hook_or_fn_0x1a6620(r234, @"originSendMessage", 0);
    r236 = hook_or_fn_0x1a6620(r234, @"message", 0);
    r237 = hook_or_fn_0x1a6620(r234, @"conversationID", r55);
    r238 = hook_or_fn_0x1a6620(r234, @"scene", @"AutoMessage");
    r239 = DYMsg(@[@"AWEIMSendMessageController", @"IESIMSendMessageService", @"IESIMMessageSender", @"AWEIMMessageSender"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x3b0, 16);
    if (!r239) goto label_0x1a60f8;

label_0x1a5ec8: ;

label_0x1a5ecc: ;
    if ((*DYVal(v8)) == (*(DYCallSDK(NSClassFromString, @"IESIMSendMessageModel") != 0))) goto label_0x1a5ee4;
    r240 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMSendMessageController", @"IESIMSendMessageService", @"IESIMMessageSender", @"AWEIMMessageSender"]);

label_0x1a5ee4: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1a60b0;
    r241 = DYMsg(v8[0], @selector(isEqualToString:), @"AWEIMSendMessageController");
    if (!r241) goto label_0x1a5f30;
    if (!(*DYVal(0x88d500))) goto label_0x1a5f30;
    goto label_0x1a5f4c;

label_0x1a5f30: ;
    r242 = hook_or_fn_0x1a6560((*DYVal(0x88d500)));
    if (!r241) goto label_0x1a5f50;

label_0x1a5f50: ;
    r243 = DYCallSDK(NSSelectorFromString, @"asyncSendMessage:completion:");
    if (!r242) goto label_0x1a60ac;
    r244 = DYMsg(r242, @selector(class));
    r245 = DYCallSDK(class_getInstanceMethod, r244, r243);
    if (!r245) goto label_0x1a60ac;
    r246 = DYCallSDK(method_getNumberOfArguments, r245, r243);
    if (r246 != 4) goto label_0x1a60ac;
    r247 = DYMsg(r242, r243, r234);
    r248 = DYCallSDK(dispatch_time, 0, 0xd09dc300, r234, &local_0xf0);
    r249 = DYCallSDK(dispatch_after, r248, dispatch_main_q, &local_0xb0, &local_0xf0);
    r250 = __Block_object_dispose((v29 - 0xf0), 8, &local_0xb0, &local_0xf0);
    if (!(0 & 1)) goto label_0x1a61a4;
    if ((0 + 1) < r239) goto label_0x1a5ecc;
    goto label_0x1a60dc;
    if (8 != 1) goto label_0x1a61b4;
    r251 = DYCallSDK(objc_begin_catch, r242, 8, &local_0xb0, &local_0xf0);
    r252 = DYCallSDK(objc_end_catch, r251, 8, &local_0xb0, &local_0xf0);
    goto label_0x1a6080;

label_0x1a60dc: ;
    r253 = DYMsg(@[@"AWEIMSendMessageController", @"IESIMSendMessageService", @"IESIMMessageSender", @"AWEIMMessageSender"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x3b0, 16);
    if (r253) goto label_0x1a5ec8;

label_0x1a60fc: ;
    r254 = (DYVal(&local_0x180[0x10]))(&local_0x180);
    if (stack_chk_guard != &local_0x180[0x10]) goto label_0x1a61b0;
    return arg0;
    goto label_0x1a6108;

label_0x1a61b0: ;
    r255 = __Block_object_dispose((v29 - 0xf0), 8);

label_0x1a61b8: ;
    r256 = __Unwind_Resume(r242);
    goto label_0x1a61e0;
    if (w1 != 1) goto label_0x1a61b8;
    r257 = DYCallSDK(objc_begin_catch, r256);
    r258 = DYCallSDK(objc_end_catch, r257);
    goto label_0x1a58dc;
    if (w1 != 1) goto label_0x1a61b8;
    r259 = DYCallSDK(objc_begin_catch, r258);
    r260 = DYCallSDK(objc_end_catch, r259);
    goto label_0x1a5cac;
    goto label_0x1a6200;
    if (w1 != 1) goto label_0x1a61b8;
    r261 = DYCallSDK(objc_begin_catch, r260);
    r262 = DYCallSDK(objc_end_catch, r261);
    goto label_0x1a5d90;
    if (w1 != 1) goto label_0x1a61b8;
    r263 = DYCallSDK(objc_begin_catch, r262);
    r264 = DYCallSDK(objc_end_catch, r263);
    goto label_0x1a60fc;

label_0x1a6240: ;
    if (w1 != 1) goto label_0x1a61b8;
    r265 = DYCallSDK(objc_begin_catch, r264);
    r266 = DYCallSDK(objc_end_catch, r265);
    goto label_0x1a5b24;
    if (w1 != 1) goto label_0x1a61b8;
    r267 = DYCallSDK(objc_begin_catch, r266);
    r268 = DYCallSDK(objc_end_catch, r267);
    goto label_0x1a57ac;
    if (w1 != 1) goto label_0x1a61b8;
    r269 = DYCallSDK(objc_begin_catch, r268);
    r270 = DYCallSDK(objc_end_catch, r269);
    goto label_0x1a54bc;
    r271 = __Unwind_Resume(r270);

label_0x1a48bc: ;
label_0x1a48e4: ;
label_0x1a48f4: ;
label_0x1a49bc: ;
label_0x1a49e0: ;
label_0x1a49f0: ;
label_0x1a4aa0: ;
label_0x1a4af8: ;
label_0x1a4bb8: ;
label_0x1a4bd0: ;
label_0x1a4bf0: ;
label_0x1a4c14: ;
label_0x1a4d80: ;
label_0x1a4db4: ;
label_0x1a4e1c: ;
label_0x1a4ed8: ;
label_0x1a4f48: ;
label_0x1a4f7c: ;
label_0x1a4f80: ;
label_0x1a5004: ;
label_0x1a5038: ;
label_0x1a5150: ;
label_0x1a5174: ;
label_0x1a518c: ;
label_0x1a51d8: ;
label_0x1a51e8: ;
label_0x1a52c4: ;
label_0x1a5384: ;
label_0x1a54bc: ;
label_0x1a5550: ;
label_0x1a556c: ;
label_0x1a558c: ;
label_0x1a5618: ;
label_0x1a561c: ;
label_0x1a5748: ;
label_0x1a57a8: ;
label_0x1a57ac: ;
label_0x1a5878: ;
label_0x1a58d8: ;
label_0x1a58dc: ;
label_0x1a58ec: ;
label_0x1a5abc: ;
label_0x1a5b24: ;
label_0x1a5b28: ;
label_0x1a5b58: ;
label_0x1a5b90: ;
label_0x1a5b98: ;
label_0x1a5cac: ;
label_0x1a5f4c: ;
label_0x1a6080: ;
label_0x1a60ac: ;
label_0x1a60b0: ;
label_0x1a60f8: ;
label_0x1a6108: ;
label_0x1a6150: ;
label_0x1a615c: ;
label_0x1a6180: ;
label_0x1a61a4: ;
label_0x1a61b4: ;
label_0x1a61e0: ;
label_0x1a6200: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIAutoSparkTargetsVC

@implementation DAIAutoSparkTargetsVC

// [0x19ccb4..0x19ceb0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIAutoSparkTargetsVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(self, @selector(setFriends:), r5);
    r7 = DYMsg(self, @selector(setFilteredFriends:), NSArray0__struct);
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r9 = DYMsg(self, @selector(setFriendByUID:), r8);
    r10 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r11 = DYMsg(self, @selector(setSelectedUIDs:), r10);
    r12 = DYMsg(DYMsg(objc_getClass("NSCache"), @selector(alloc)), @selector(init));
    r13 = DYMsg(self, @selector(setAvatarCache:), r12);
    r14 = DYMsg(self, @selector(avatarCache));
    r15 = DYMsg(r14, @selector(setCountLimit:), 300);
    r16 = hook_or_fn_0x1a2440(r14, @selector(viewDidLoad), 300);
    r17 = hook_or_fn_0x1a89bc(r16, @selector(viewDidLoad), 300);
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r18) goto label_0x19ce7c;

label_0x19cddc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19cdec;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYMsg(self, @selector(selectedUIDs));
    r21 = DYMsg((*DYVal(v8))[0], @selector(uid));
    r22 = DYMsg(r20, @selector(addObject:), r21);
    r23 = DYMsg(self, @selector(friendByUID));
    r24 = DYMsg((*DYVal(v8))[0], @selector(uid));
    r25 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), (*DYVal(v8))[0], r24);
    r26 = DYMsg(self, @selector(friends));
    r27 = DYMsg(r26, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r18) goto label_0x19cde0;
    r28 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r28) goto label_0x19cddc;

label_0x19ce7c: ;
    r29 = DYMsg(self, @selector(buildUI));
    r30 = DYMsg(self, @selector(rebuildFilteredList));
    r31 = DYMsg(self, @selector(refreshBottomBar));
    r32 = DYMsg(self, @selector(startScanMutualFriends));
    if (stack_chk_guard != v8) goto label_0x19ceac;
    return;

label_0x19ceac: ;

label_0x19cde0: ;
label_0x19cdec: ;
    return;
}

// [0x19ceb0..0x19cefc]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIAutoSparkTargetsVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x19cefc..0x19cf40]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAIAutoSparkTargetsVC")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(setCancelRequested:), 1);
    r3 = DYMsg(self, @selector(persistSelection));
    return;
}

// [0x19cf40..0x19d140]
- (id)makeTopBarCircleIconButton:(id)makeTopBarCircleIconButton action:(SEL)action accessibility:(id)accessibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(r1, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r6 = DYMsg(r1, @selector(setTintColor:), r5);
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), 18);
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 0.6);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderColor:), r12);
    r15 = DYMsg(r1, @selector(setAccessibilityLabel:), accessibility);
    r16 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, action);
    r17 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), makeTopBarCircleIconButton, r16);
    r18 = DYMsg(r1, @selector(setImage:forState:), r17, 0);
    r19 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, action, 64);
    r20 = DYMsg(r1, @selector(widthAnchor));
    r21 = DYMsg(r20, @selector(constraintEqualToConstant:), self);
    r22 = DYMsg(r1, @selector(heightAnchor));
    r23 = DYMsg(r22, @selector(constraintEqualToConstant:), self);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r25 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r24);
    if (stack_chk_guard != stack_chk_guard) goto label_0x19d13c;
    return r1;

label_0x19d13c: ;
    return (id)DYVal();
}

// [0x19d140..0x19f338]
- (void)buildUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401;
    DYVal local_0x638;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(self, @selector(makeTopBarCircleIconButton:action:accessibility:), @"arrow.clockwise", @selector(startScanMutualFriends), @"重新扫描");
    r2 = DYMsg(self, @selector(makeTopBarCircleIconButton:action:accessibility:), @"plus", @selector(promptAddFriendManually), @"手动添加");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"发送对象", r3);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(addSubview:), r4);
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r8 = DYMsg(r7, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r10 = DYMsg(r7, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(r7, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 21);
    r13 = DYMsg(r7, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r15 = DYMsg(r7, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderWidth:), 0.6);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(r7, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderColor:), r18);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(r7, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowColor:), r22);
    r25 = DYMsg(r7, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOpacity:), r22);
    r27 = DYMsg(r7, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowRadius:), r22);
    r29 = DYMsg(r7, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowOffset:), r22);
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), r7);
    r33 = DYMsg(self, @selector(setSearchCardView:), r7);
    r34 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @"发送对象");
    r35 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r34);
    r36 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r35);
    r37 = DYMsg(r36, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r39 = DYMsg(r36, @selector(setTintColor:), r38);
    r40 = DYMsg(r36, @selector(setContentMode:), 1);
    r41 = DYMsg(r7, @selector(addSubview:), r36);
    r42 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(init));
    r43 = DYMsg(r42, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r44 = DYMsg(r42, @selector(setDelegate:), self);
    r45 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self, r34);
    r46 = DYMsg(r42, @selector(setFont:), r45);
    r47 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r48 = DYMsg(r42, @selector(setTextColor:), r47);
    r49 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r50 = DYMsg(r42, @selector(setTintColor:), r49);
    r51 = DYMsg(r42, @selector(setReturnKeyType:), 6);
    r52 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r53 = DYMsg(r52, @selector(colorWithAlphaComponent:), 6);
    r54 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 6, r34);
    r55 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xa0), 2);
    r56 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"搜索昵称、备注或抖音号", r55);
    r57 = DYMsg(r42, @selector(setAttributedPlaceholder:), r56);
    r58 = DYMsg(r42, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchTextChanged), 0x20000);
    r59 = DYMsg(r7, @selector(addSubview:), r42);
    r60 = DYMsg(self, @selector(setSearchField:), r42);
    r61 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r62 = DYMsg(r61, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r63 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"xmark.circle.fill", r34);
    r64 = DYMsg(r61, @selector(setImage:forState:), r63, 0);
    r65 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r66 = DYMsg(r65, @selector(colorWithAlphaComponent:), r63);
    r67 = DYMsg(r61, @selector(setTintColor:), r66);
    r68 = DYMsg(r61, @selector(setHidden:), 1);
    r69 = DYMsg(r61, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchClearTap), 64);
    r70 = DYMsg(r7, @selector(addSubview:), r61);
    r71 = DYMsg(self, @selector(setSearchClearBtn:), r61);
    r72 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r73 = DYMsg(r72, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r74 = DYMsg(self, @selector(view));
    r75 = DYMsg(r74, @selector(addSubview:), r72);
    r76 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r77 = DYMsg(self, @selector(setStatusDot:), r76);
    r78 = DYMsg(self, @selector(statusDot));
    r79 = DYMsg(r78, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r80 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r81 = DYMsg(self, @selector(statusDot));
    r82 = DYMsg(r81, @selector(setBackgroundColor:), r80);
    r83 = DYMsg(self, @selector(statusDot));
    r84 = DYMsg(r83, @selector(layer));
    r85 = DYMsg(r84, @selector(setCornerRadius:), 3.5);
    r86 = DYMsg(self, @selector(statusDot));
    r87 = DYMsg(r72, @selector(addSubview:), r86);
    r88 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r89 = DYMsg(self, @selector(setStatusLabel:), r88);
    r90 = DYMsg(self, @selector(statusLabel));
    r91 = DYMsg(r90, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r92 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleSearchClearTap));
    r93 = DYMsg(self, @selector(statusLabel));
    r94 = DYMsg(r93, @selector(setFont:), r92);
    r95 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r96 = DYMsg(self, @selector(statusLabel));
    r97 = DYMsg(r96, @selector(setTextColor:), r95);
    r98 = DYMsg(self, @selector(statusLabel));
    r99 = DYMsg(r98, @selector(setLineBreakMode:), 4);
    r100 = DYMsg(self, @selector(statusLabel));
    r101 = DYMsg(r100, @selector(setText:), @"正在扫描互关好友…");
    r102 = DYMsg(self, @selector(statusLabel));
    r103 = DYMsg(r72, @selector(addSubview:), r102);
    r104 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r105 = DYMsg(self, @selector(setSelectAllButton:), r104);
    r106 = DYMsg(self, @selector(selectAllButton));
    r107 = DYMsg(r106, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r108 = DYMsg(self, @selector(selectAllButton));
    r109 = DYMsg(r108, @selector(setTag:), 0x251d);
    r110 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r111 = DYMsg(self, @selector(selectAllButton));
    r112 = DYMsg(r111, @selector(setBackgroundColor:), r110);
    r113 = DYMsg(self, @selector(selectAllButton));
    r114 = DYMsg(r113, @selector(setTitle:forState:), @"全选", 0);
    r115 = DYMsg(self, @selector(selectAllButton));
    r116 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r117 = DYMsg(r115, @selector(setTitleColor:forState:), r116, 0);
    r118 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r116, 0);
    r119 = DYMsg(self, @selector(selectAllButton));
    r120 = DYMsg(r119, @selector(titleLabel));
    r121 = DYMsg(r120, @selector(setFont:), r118);
    r122 = DYMsg(self, @selector(selectAllButton));
    r123 = DYMsg(r122, @selector(layer));
    r124 = DYMsg(r123, @selector(setCornerRadius:), 13);
    r125 = DYMsg(self, @selector(selectAllButton));
    r126 = DYMsg(r125, @selector(layer));
    r127 = DYMsg(r126, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r128 = DYMsg(self, @selector(selectAllButton));
    r129 = DYMsg(r128, @selector(setContentEdgeInsets:), DYVal(kCACornerCurveContinuous));
    r130 = DYMsg(self, @selector(selectAllButton));
    r131 = DYMsg(r130, @selector(addTarget:action:forControlEvents:), self, @selector(toggleSelectAll), 64);
    r132 = DYMsg(self, @selector(selectAllButton));
    r133 = DYMsg(r72, @selector(addSubview:), r132);
    r134 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 1, @selector(toggleSelectAll));
    r135 = DYMsg(self, @selector(setTableView:), r134);
    r136 = DYMsg(self, @selector(tableView));
    r137 = DYMsg(r136, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r138 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r139 = DYMsg(self, @selector(tableView));
    r140 = DYMsg(r139, @selector(setBackgroundColor:), r138);
    r141 = DYMsg(self, @selector(tableView));
    r142 = DYMsg(r141, @selector(setSeparatorStyle:), 0);
    r143 = DYMsg(self, @selector(tableView));
    r144 = DYMsg(r143, @selector(setShowsVerticalScrollIndicator:), 0);
    r145 = DYMsg(self, @selector(tableView));
    r146 = DYMsg(r145, @selector(setDataSource:), self);
    r147 = DYMsg(self, @selector(tableView));
    r148 = DYMsg(r147, @selector(setDelegate:), self);
    r149 = DYMsg(self, @selector(tableView));
    r150 = DYMsg(r149, @selector(setRowHeight:), self);
    r151 = DYMsg(self, @selector(tableView));
    r152 = DYMsg(r151, @selector(setContentInset:), self);
    r153 = DYMsg(self, @selector(tableView));
    r154 = DYMsg(r153, @selector(setKeyboardDismissMode:), 1);
    r155 = hook_or_fn_0x038560(r153, 15, 0, 0);
    if (!r155) goto label_0x19db20;
    r156 = DYMsg(self, @selector(tableView));
    r157 = DYMsg(r156, @selector(setSectionHeaderTopPadding:), 0);

label_0x19db20: ;
    r158 = DYMsg(self, @selector(tableView));
    r159 = DYMsg(objc_getClass("DAISparkFriendRowCell"), @selector(class));
    r160 = DYMsg(r158, @selector(registerClass:forCellReuseIdentifier:), r159, @"spark_friend_row");
    r161 = DYMsg(self, @selector(view));
    r162 = DYMsg(self, @selector(tableView));
    r163 = DYMsg(r161, @selector(addSubview:), r162);
    r164 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 10);
    r165 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r164);
    r166 = DYMsg(r165, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r167 = DYMsg(self, @selector(view));
    r168 = DYMsg(r167, @selector(addSubview:), r165);
    r169 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r170 = DYMsg(r169, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r171 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r172 = DYMsg(r169, @selector(setBackgroundColor:), r171);
    r173 = DYMsg(r165, @selector(contentView));
    r174 = DYMsg(r173, @selector(addSubview:), r169);
    r175 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r176 = DYMsg(self, @selector(setSelectedCountLabel:), r175);
    r177 = DYMsg(self, @selector(selectedCountLabel));
    r178 = DYMsg(r177, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r179 = DYMsg(r165, @selector(contentView));
    r180 = DYMsg(self, @selector(selectedCountLabel));
    r181 = DYMsg(r179, @selector(addSubview:), r180);
    r182 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r183 = DYMsg(self, @selector(setTestSendButton:), r182);
    r184 = DYMsg(self, @selector(testSendButton));
    r185 = DYMsg(r184, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r186 = DYMsg(self, @selector(testSendButton));
    r187 = DYMsg(r186, @selector(setTitle:forState:), @"测试发送", 0);
    r188 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"测试发送", 0);
    r189 = DYMsg(self, @selector(testSendButton));
    r190 = DYMsg(r189, @selector(titleLabel));
    r191 = DYMsg(r190, @selector(setFont:), r188);
    r192 = DYMsg(self, @selector(testSendButton));
    r193 = DYMsg(r192, @selector(layer));
    r194 = DYMsg(r193, @selector(setCornerRadius:), 20);
    r195 = DYMsg(self, @selector(testSendButton));
    r196 = DYMsg(r195, @selector(layer));
    r197 = DYMsg(r196, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r198 = DYMsg(self, @selector(testSendButton));
    r199 = DYMsg(r198, @selector(addTarget:action:forControlEvents:), self, @selector(testSendTapped), 64);
    r200 = DYMsg(r165, @selector(contentView));
    r201 = DYMsg(self, @selector(testSendButton));
    r202 = DYMsg(r200, @selector(addSubview:), r201);
    r203 = DYMsg(r4, @selector(topAnchor));
    r204 = DYMsg(self, @selector(view));
    r205 = DYMsg(r204, @selector(topAnchor));
    r206 = DYMsg(r203, @selector(constraintEqualToAnchor:), r205);
    r207 = DYMsg(r4, @selector(leadingAnchor));
    r208 = DYMsg(self, @selector(view));
    r209 = DYMsg(r208, @selector(leadingAnchor));
    r210 = DYMsg(r207, @selector(constraintEqualToAnchor:), r209);
    r211 = DYMsg(r4, @selector(trailingAnchor));
    r212 = DYMsg(self, @selector(view));
    r213 = DYMsg(r212, @selector(trailingAnchor));
    r214 = DYMsg(r211, @selector(constraintEqualToAnchor:), r213);
    r215 = DYMsg(r4, @selector(bottomAnchor));
    r216 = DYMsg(self, @selector(view));
    r217 = DYMsg(r216, @selector(safeAreaLayoutGuide));
    r218 = DYMsg(r217, @selector(topAnchor));
    r219 = DYMsg(r215, @selector(constraintEqualToAnchor:constant:), r218, @selector(testSendTapped));
    r220 = DYMsg(r7, @selector(topAnchor));
    r221 = DYMsg(r4, @selector(bottomAnchor));
    r222 = DYMsg(r220, @selector(constraintEqualToAnchor:constant:), r221, @selector(testSendTapped));
    r223 = DYMsg(r7, @selector(leadingAnchor));
    r224 = DYMsg(self, @selector(view));
    r225 = DYMsg(r224, @selector(leadingAnchor));
    r226 = DYMsg(r223, @selector(constraintEqualToAnchor:constant:), r225, @selector(testSendTapped));
    r227 = DYMsg(r7, @selector(trailingAnchor));
    r228 = DYMsg(self, @selector(view));
    r229 = DYMsg(r228, @selector(trailingAnchor));
    r230 = DYMsg(r227, @selector(constraintEqualToAnchor:constant:), r229, @selector(testSendTapped));
    r231 = DYMsg(r7, @selector(heightAnchor));
    r232 = DYMsg(r231, @selector(constraintEqualToConstant:), r229);
    r233 = DYMsg(r36, @selector(leadingAnchor));
    r234 = DYMsg(r7, @selector(leadingAnchor));
    r235 = DYMsg(r233, @selector(constraintEqualToAnchor:constant:), r234, @selector(testSendTapped));
    r236 = DYMsg(r36, @selector(centerYAnchor));
    r237 = DYMsg(r7, @selector(centerYAnchor));
    r238 = DYMsg(r236, @selector(constraintEqualToAnchor:), r237);
    r239 = DYMsg(r36, @selector(widthAnchor));
    r240 = DYMsg(r239, @selector(constraintEqualToConstant:), r237);
    r241 = DYMsg(r36, @selector(heightAnchor));
    r242 = DYMsg(r241, @selector(constraintEqualToConstant:), r237);
    r243 = DYMsg(r42, @selector(leadingAnchor));
    r244 = DYMsg(r36, @selector(trailingAnchor));
    r245 = DYMsg(r243, @selector(constraintEqualToAnchor:constant:), r244, @selector(testSendTapped));
    r246 = DYMsg(r42, @selector(trailingAnchor));
    r247 = DYMsg(r61, @selector(leadingAnchor));
    r248 = DYMsg(r246, @selector(constraintEqualToAnchor:constant:), r247, @selector(testSendTapped));
    r249 = DYMsg(r42, @selector(topAnchor));
    r250 = DYMsg(r7, @selector(topAnchor));
    r251 = DYMsg(r249, @selector(constraintEqualToAnchor:), r250);
    r252 = DYMsg(r42, @selector(bottomAnchor));
    r253 = DYMsg(r7, @selector(bottomAnchor));
    r254 = DYMsg(r252, @selector(constraintEqualToAnchor:), r253);
    r255 = DYMsg(r61, @selector(trailingAnchor));
    r256 = DYMsg(r7, @selector(trailingAnchor));
    r257 = DYMsg(r255, @selector(constraintEqualToAnchor:constant:), r256, @selector(testSendTapped));
    r258 = DYMsg(r61, @selector(centerYAnchor));
    r259 = DYMsg(r7, @selector(centerYAnchor));
    r260 = DYMsg(r258, @selector(constraintEqualToAnchor:), r259);
    r261 = DYMsg(r61, @selector(widthAnchor));
    r262 = DYMsg(r261, @selector(constraintEqualToConstant:), r259);
    r263 = DYMsg(r61, @selector(heightAnchor));
    r264 = DYMsg(r263, @selector(constraintEqualToConstant:), r259);
    r265 = DYMsg(r72, @selector(topAnchor));
    r266 = DYMsg(r7, @selector(bottomAnchor));
    r267 = DYMsg(r265, @selector(constraintEqualToAnchor:constant:), r266, @selector(testSendTapped));
    r268 = DYMsg(r72, @selector(leadingAnchor));
    r269 = DYMsg(self, @selector(view));
    r270 = DYMsg(r269, @selector(leadingAnchor));
    r271 = DYMsg(r268, @selector(constraintEqualToAnchor:constant:), r270, @selector(testSendTapped));
    r272 = DYMsg(r72, @selector(trailingAnchor));
    r273 = DYMsg(self, @selector(view));
    r274 = DYMsg(r273, @selector(trailingAnchor));
    r275 = DYMsg(r272, @selector(constraintEqualToAnchor:constant:), r274, @selector(testSendTapped));
    r276 = DYMsg(r72, @selector(heightAnchor));
    r277 = DYMsg(r276, @selector(constraintEqualToConstant:), r274);
    r278 = DYMsg(self, @selector(statusDot));
    r279 = DYMsg(r278, @selector(leadingAnchor));
    r280 = DYMsg(r72, @selector(leadingAnchor));
    r281 = DYMsg(r279, @selector(constraintEqualToAnchor:constant:), r280, @selector(testSendTapped));
    r282 = DYMsg(self, @selector(statusDot));
    r283 = DYMsg(r282, @selector(centerYAnchor));
    r284 = DYMsg(r72, @selector(centerYAnchor));
    r285 = DYMsg(r283, @selector(constraintEqualToAnchor:), r284);
    r286 = DYMsg(self, @selector(statusDot));
    r287 = DYMsg(r286, @selector(widthAnchor));
    r288 = DYMsg(r287, @selector(constraintEqualToConstant:), r284);
    r289 = DYMsg(self, @selector(statusDot));
    r290 = DYMsg(r289, @selector(heightAnchor));
    r291 = DYMsg(r290, @selector(constraintEqualToConstant:), r284);
    r292 = DYMsg(self, @selector(statusLabel));
    r293 = DYMsg(r292, @selector(leadingAnchor));
    r294 = DYMsg(self, @selector(statusDot));
    r295 = DYMsg(r294, @selector(trailingAnchor));
    r296 = DYMsg(r293, @selector(constraintEqualToAnchor:constant:), r295, @selector(testSendTapped));
    r297 = DYMsg(self, @selector(statusLabel));
    r298 = DYMsg(r297, @selector(centerYAnchor));
    r299 = DYMsg(r72, @selector(centerYAnchor));
    r300 = DYMsg(r298, @selector(constraintEqualToAnchor:), r299);
    r301 = DYMsg(self, @selector(statusLabel));
    r302 = DYMsg(r301, @selector(trailingAnchor));
    r303 = DYMsg(self, @selector(selectAllButton));
    r304 = DYMsg(r303, @selector(leadingAnchor));
    r305 = DYMsg(r302, @selector(constraintLessThanOrEqualToAnchor:constant:), r304, @selector(testSendTapped));
    r306 = DYMsg(self, @selector(selectAllButton));
    r307 = DYMsg(r306, @selector(trailingAnchor));
    r308 = DYMsg(r72, @selector(trailingAnchor));
    r309 = DYMsg(r307, @selector(constraintEqualToAnchor:), r308);
    r310 = DYMsg(self, @selector(selectAllButton));
    r311 = DYMsg(r310, @selector(centerYAnchor));
    r312 = DYMsg(r72, @selector(centerYAnchor));
    r313 = DYMsg(r311, @selector(constraintEqualToAnchor:), r312);
    r314 = DYMsg(self, @selector(selectAllButton));
    r315 = DYMsg(r314, @selector(heightAnchor));
    r316 = DYMsg(r315, @selector(constraintEqualToConstant:), r312);
    r317 = DYMsg(self, @selector(tableView));
    r318 = DYMsg(r317, @selector(topAnchor));
    r319 = DYMsg(r72, @selector(bottomAnchor));
    r320 = DYMsg(r318, @selector(constraintEqualToAnchor:constant:), r319, @selector(testSendTapped));
    r321 = DYMsg(self, @selector(tableView));
    r322 = DYMsg(r321, @selector(leadingAnchor));
    r323 = DYMsg(self, @selector(view));
    r324 = DYMsg(r323, @selector(leadingAnchor));
    r325 = DYMsg(r322, @selector(constraintEqualToAnchor:), r324);
    r326 = DYMsg(self, @selector(tableView));
    r327 = DYMsg(r326, @selector(trailingAnchor));
    r328 = DYMsg(self, @selector(view));
    r329 = DYMsg(r328, @selector(trailingAnchor));
    r330 = DYMsg(r327, @selector(constraintEqualToAnchor:), r329);
    r331 = DYMsg(self, @selector(tableView));
    r332 = DYMsg(r331, @selector(bottomAnchor));
    r333 = DYMsg(r165, @selector(topAnchor));
    r334 = DYMsg(r332, @selector(constraintEqualToAnchor:), r333);
    r335 = DYMsg(r165, @selector(leadingAnchor));
    r336 = DYMsg(self, @selector(view));
    r337 = DYMsg(r336, @selector(leadingAnchor));
    r338 = DYMsg(r335, @selector(constraintEqualToAnchor:), r337);
    r339 = DYMsg(r165, @selector(trailingAnchor));
    r340 = DYMsg(self, @selector(view));
    r341 = DYMsg(r340, @selector(trailingAnchor));
    r342 = DYMsg(r339, @selector(constraintEqualToAnchor:), r341);
    r343 = DYMsg(r165, @selector(bottomAnchor));
    r344 = DYMsg(self, @selector(view));
    r345 = DYMsg(r344, @selector(bottomAnchor));
    r346 = DYMsg(r343, @selector(constraintEqualToAnchor:), r345);
    r347 = DYMsg(r169, @selector(topAnchor));
    r348 = DYMsg(r165, @selector(contentView));
    r349 = DYMsg(r348, @selector(topAnchor));
    r350 = DYMsg(r347, @selector(constraintEqualToAnchor:), r349);
    r351 = DYMsg(r169, @selector(leadingAnchor));
    r352 = DYMsg(r165, @selector(contentView));
    r353 = DYMsg(r352, @selector(leadingAnchor));
    r354 = DYMsg(r351, @selector(constraintEqualToAnchor:), r353);
    r355 = DYMsg(r169, @selector(trailingAnchor));
    r356 = DYMsg(r165, @selector(contentView));
    r357 = DYMsg(r356, @selector(trailingAnchor));
    r358 = DYMsg(r355, @selector(constraintEqualToAnchor:), r357);
    r359 = DYMsg(r169, @selector(heightAnchor));
    r360 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r361 = DYMsg(r360, @selector(scale));
    r362 = DYMsg(r359, @selector(constraintEqualToConstant:), r357);
    r363 = DYMsg(self, @selector(selectedCountLabel));
    r364 = DYMsg(r363, @selector(leadingAnchor));
    r365 = DYMsg(r165, @selector(contentView));
    r366 = DYMsg(r365, @selector(leadingAnchor));
    r367 = DYMsg(r364, @selector(constraintEqualToAnchor:constant:), r366, @selector(testSendTapped));
    r368 = DYMsg(self, @selector(selectedCountLabel));
    r369 = DYMsg(r368, @selector(centerYAnchor));
    r370 = DYMsg(self, @selector(testSendButton));
    r371 = DYMsg(r370, @selector(centerYAnchor));
    r372 = DYMsg(r369, @selector(constraintEqualToAnchor:), r371);
    r373 = DYMsg(self, @selector(selectedCountLabel));
    r374 = DYMsg(r373, @selector(trailingAnchor));
    r375 = DYMsg(self, @selector(testSendButton));
    r376 = DYMsg(r375, @selector(leadingAnchor));
    r377 = DYMsg(r374, @selector(constraintLessThanOrEqualToAnchor:constant:), r376, @selector(testSendTapped));
    r378 = DYMsg(self, @selector(testSendButton));
    r379 = DYMsg(r378, @selector(topAnchor));
    r380 = DYMsg(r165, @selector(contentView));
    r381 = DYMsg(r380, @selector(topAnchor));
    r382 = DYMsg(r379, @selector(constraintEqualToAnchor:constant:), r381, @selector(testSendTapped));
    r383 = DYMsg(self, @selector(testSendButton));
    r384 = DYMsg(r383, @selector(trailingAnchor));
    r385 = DYMsg(r165, @selector(contentView));
    r386 = DYMsg(r385, @selector(trailingAnchor));
    r387 = DYMsg(r384, @selector(constraintEqualToAnchor:constant:), r386, @selector(testSendTapped));
    r388 = DYMsg(self, @selector(testSendButton));
    r389 = DYMsg(r388, @selector(bottomAnchor));
    r390 = DYMsg(self, @selector(view));
    r391 = DYMsg(r390, @selector(safeAreaLayoutGuide));
    r392 = DYMsg(r391, @selector(bottomAnchor));
    r393 = DYMsg(r389, @selector(constraintEqualToAnchor:constant:), r392, @selector(testSendTapped));
    r394 = DYMsg(self, @selector(testSendButton));
    r395 = DYMsg(r394, @selector(widthAnchor));
    r396 = DYMsg(r395, @selector(constraintEqualToConstant:), r392);
    r397 = DYMsg(self, @selector(testSendButton));
    r398 = DYMsg(r397, @selector(heightAnchor));
    r399 = DYMsg(r398, @selector(constraintEqualToConstant:), r392);
    r400 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x638, 53);
    r401 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r400);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x19f334;
    return;

label_0x19f334: ;
    return;
}

// [0x19f338..0x19f5b8]
- (void)rebuildFilteredList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(lowercaseString));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x19f578;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(self, @selector(friends));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r9) goto label_0x19f560;

label_0x19f418: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19f42c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x19f42c: ;
    r11 = DYMsg(v8[0], @selector(nickname));
    r12 = DYMsg(r11, @selector(lowercaseString));
    r13 = DYMsg(r12, @selector(containsString:), r5);
    if ((r13 & 1)) goto label_0x19f4cc;
    r14 = DYMsg(v8[0], @selector(remarkName));
    r15 = DYMsg(r14, @selector(lowercaseString));
    r16 = DYMsg(r15, @selector(containsString:), r5);
    if ((r16 & 1)) goto label_0x19f4c0;
    r17 = DYMsg(v8[0], @selector(uniqueId));
    r18 = DYMsg(r17, @selector(lowercaseString));
    r19 = DYMsg(r18, @selector(containsString:), r5);
    if (!(r19 & 1)) goto label_0x19f4e4;
    r20 = DYMsg(r7, @selector(addObject:), v8[0]);
    if ((0 + 1) < r9) goto label_0x19f420;
    goto label_0x19f550;

label_0x19f4e4: ;
    r21 = DYMsg(v8[0], @selector(uid));
    r22 = DYMsg(r21, @selector(lowercaseString));
    r23 = DYMsg(r22, @selector(containsString:), r5);
    if ((r23 & 1)) goto label_0x19f4d4;
    goto label_0x19f4d8;

label_0x19f550: ;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r24) goto label_0x19f418;
    r25 = DYMsg(self, @selector(setFilteredFriends:), r7);
    goto label_0x19f59c;

label_0x19f578: ;
    r26 = DYMsg(v8[0], @selector(friends));
    r27 = DYMsg(r26, @selector(copy));
    r28 = DYMsg(v8[0], @selector(setFilteredFriends:), r27);

label_0x19f59c: ;
    if (stack_chk_guard != v8) goto label_0x19f5b4;
    return;

label_0x19f5b4: ;

label_0x19f420: ;
label_0x19f4c0: ;
label_0x19f4cc: ;
label_0x19f4d4: ;
label_0x19f4d8: ;
label_0x19f560: ;
    return;
}

// [0x19f5b8..0x19f638]
- (void)handleSearchTextChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(self, @selector(searchClearBtn));
    r5 = DYMsg(r4, @selector(setHidden:), (r3 == 0));
    r6 = DYMsg(self, @selector(rebuildFilteredList));
    r7 = DYMsg(self, @selector(tableView));
    r8 = DYMsg(r7, @selector(reloadData));
    return;
}

// [0x19f638..0x19f6a4]
- (void)handleSearchClearTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(setText:), @"");
    r3 = DYMsg(self, @selector(searchClearBtn));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    r5 = DYMsg(self, @selector(rebuildFilteredList));
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(reloadData));
    return;
}

// [0x19f6a4..0x19f6bc]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x19f6bc..0x19f700]
- (void)textFieldDidBeginEditing:(id)textFieldDidBeginEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x19f700..0x19f744]
- (void)textFieldDidEndEditing:(id)textFieldDidEndEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x19f744..0x19f964] // Keys: dai_v104_spark_targets_by_uid
- (void)persistSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x1a2440(self, v30);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(friends));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r4) goto label_0x19f7f0;

label_0x19f7b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x19f7c0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x19f7c0: ;
    r6 = DYMsg(v8[0], @selector(selected));
    if (!r6) goto label_0x19f7d8;
    r7 = DYMsg(r2, @selector(addObject:), v8[0]);
    if ((0 + 1) < r4) goto label_0x19f7b4;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r8) goto label_0x19f7b0;
    r9 = DYMsg(r1, @selector(length));
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r10, @selector(dictionaryForKey:), @"dai_v104_spark_targets_by_uid");
    r12 = DYMsg(r11, @selector(mutableCopy));
    if (!r12) goto label_0x19f850;
    goto label_0x19f868;

label_0x19f850: ;
    r13 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r15) goto label_0x19f908;

label_0x19f8a0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x19f8b0;
    r16 = DYCallSDK(objc_enumerationMutation, r2);

label_0x19f8b0: ;
    r17 = DYMsg(v8[0], @selector(uid));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x19f8f0;
    r19 = DYMsg(v8[0], @selector(toDictionary));
    r20 = DYMsg(r14, @selector(addObject:), r19);
    if ((0 + 1) < r15) goto label_0x19f8a4;
    r21 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r21) goto label_0x19f8a0;
    r22 = DYMsg(r13, @selector(setObject:forKeyedSubscript:), r14, @selector(iconOnlyMode));
    r23 = DYMsg(r10, @selector(setObject:forKey:), r13, @"dai_v104_spark_targets_by_uid");
    r24 = DYMsg(r10, @selector(synchronize));
    if (stack_chk_guard != v8) goto label_0x19f960;
    return;

label_0x19f960: ;

label_0x19f7b4: ;
label_0x19f7d8: ;
label_0x19f7f0: ;
label_0x19f868: ;
label_0x19f8a4: ;
label_0x19f8f0: ;
label_0x19f908: ;
    return;
}

// [0x19f964..0x19fce8]
- (void)refreshBottomBar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x50, local_0x60, local_0x70, local_0x80, local_0x90;
    DYVal stack_chk_guard, v0, v3, v8;
    r1 = DYMsg(self, @selector(friends));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r2) goto label_0x19f9d4;

label_0x19f9a0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x19f9b0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(selected));
    if ((0 + 1) < r2) goto label_0x19f9a4;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r5) goto label_0x19f9a0;
    goto label_0x19f9d8;

label_0x19f9d4: ;
    r6 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(init));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已选 %ld ");
    r8 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"已选 %ld ", v3);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x70, 2);
    r11 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r7, r10);
    r12 = DYMsg(r6, @selector(appendAttributedString:), r11);
    r13 = DYMsg(self, @selector(friends));
    r14 = DYMsg(r13, @selector(count));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"/ %lu 位互关");
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"/ %lu 位互关", r10);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x50, 2);
    r19 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r15, r18);
    r20 = DYMsg(r6, @selector(appendAttributedString:), r19);
    r21 = DYMsg(self, @selector(selectedCountLabel));
    r22 = DYMsg(r21, @selector(setAttributedText:), r6);
    r23 = DYMsg(self, @selector(testSendButton));
    r24 = DYMsg(r23, @selector(setAlpha:), 1);
    if (0 < 1) goto label_0x19fba8;
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    goto label_0x19fbb4;

label_0x19fba8: ;
    r26 = DYMsg(v0, @selector(monoSoftBg));
    r27 = DYMsg(self, @selector(testSendButton));
    r28 = DYMsg(r27, @selector(setBackgroundColor:), r26);
    r29 = DYMsg(self, @selector(testSendButton));
    if (0 < 1) goto label_0x19fc00;
    r30 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    goto label_0x19fc0c;

label_0x19fc00: ;
    r31 = DYMsg(v0, @selector(secondaryText));
    r32 = DYMsg(r29, @selector(setTitleColor:forState:), r31, 0);
    if (0 <= 0) goto label_0x19fc54;
    r33 = DYMsg(self, @selector(friends));
    r34 = DYMsg(r33, @selector(count));
    goto label_0x19fc60;

label_0x19fc54: ;
    r35 = DYMsg(self, @selector(selectAllButton));
    r36 = DYMsg(r35, @selector(setTitle:forState:), @"全选", 0);
    r37 = DYMsg(self, @selector(isScanning));
    if (!r37) goto label_0x19fca4;
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x19fcb0;

label_0x19fca4: ;
    r39 = DYMsg(v0, @selector(emeraldAccent));
    r40 = DYMsg(self, @selector(statusDot));
    r41 = DYMsg(r40, @selector(setBackgroundColor:), r39);
    if (stack_chk_guard != v8) goto label_0x19fce4;
    return;

label_0x19fce4: ;

label_0x19f9a4: ;
label_0x19f9b0: ;
label_0x19f9d8: ;
label_0x19fbb4: ;
label_0x19fc0c: ;
label_0x19fc60: ;
label_0x19fcb0: ;
    return;
}

// [0x19fce8..0x19fe4c]
- (void)toggleSelectAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = DYMsg(self, @selector(friends));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x19fe38;
    r3 = DYMsg(self, @selector(friends));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r4) goto label_0x19fd74;

label_0x19fd3c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x19fd4c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(selected));
    if (!r6) goto label_0x19fd70;
    if ((0 + 1) < r4) goto label_0x19fd40;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r7) goto label_0x19fd3c;
    goto label_0x19fd74;

label_0x19fd70: ;
    r8 = DYMsg(self, @selector(friends));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r9) goto label_0x19fe10;

label_0x19fd98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x19fda8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg((*DYVal(v8))[0], @selector(setSelected:), 1);
    r12 = DYMsg((*DYVal(v8))[0], @selector(selected));
    r13 = DYMsg(self, @selector(selectedUIDs));
    r14 = DYMsg((*DYVal(v8))[0], @selector(uid));
    if (!r12) goto label_0x19fdf0;
    r15 = DYMsg(r13, @selector(addObject:), r14);
    goto label_0x19fdf4;

label_0x19fdf0: ;
    r16 = DYMsg(v0, @selector(removeObject:), v2);
    if ((0 + 1) < r9) goto label_0x19fd9c;
    r17 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r17) goto label_0x19fd98;
    r18 = DYMsg(self, @selector(persistSelection));
    r19 = DYMsg(self, @selector(refreshBottomBar));
    r20 = DYMsg(self, @selector(tableView));
    r21 = DYMsg(r20, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x19fe48;
    return;

label_0x19fe48: ;

label_0x19fd40: ;
label_0x19fd4c: ;
label_0x19fd74: ;
label_0x19fd9c: ;
label_0x19fda8: ;
label_0x19fdf4: ;
label_0x19fe10: ;
label_0x19fe38: ;
    return;
}

// [0x19fe4c..0x19ff20]
- (void)promptAddFriendManually {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"手动添加发送对象", @"如果个别好友未出现在列表，可直接输入对方抖音号或数字 UID 添加并勾选：", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x1a87d8);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"查找并添加", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
}

// [0x19ff20..0x1a0128]
- (void)lookupAndAddManualFriend:(id)lookupAndAddManualFriend {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x38, local_0x60, local_0x68, local_0x78;
    DYVal stack_chk_guard, v1, v30;
    r1 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", v30, lookupAndAddManualFriend);
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x19ff98;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r1, lookupAndAddManualFriend);
    if (!(r2 & 1)) goto label_0x19ff98;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r4 = DYMsg(r3, @selector(invertedSet));
    r5 = DYMsg(lookupAndAddManualFriend, @selector(length));
    if (r5 < 6) goto label_0x19ffc4;
    r6 = DYMsg(lookupAndAddManualFriend, @selector(rangeOfCharacterFromSet:), r4);
    goto label_0x19ffc8;
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    r8 = hook_or_fn_0x1a439c(@"未找到抖音网络服务，无法查询", r7, r4);
    goto label_0x1a00f4;

label_0x19ffc4: ;

label_0x19ffc8: ;
    *&local_0x60 = /* weak */ self;
    if (!0) goto label_0x1a00d8;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x68, 2);
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r1, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");
    goto label_0x1a00e4;
    if (r1 != 1) goto label_0x1a0114;
    r11 = DYCallSDK(objc_begin_catch, r9, r1, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r9);
    r12 = DYCallSDK(objc_end_catch, r11, r1, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r9);
    r13 = DYMsg(self, @selector(searchAndAddManualFriendByKeyword:applyBlock:), lookupAndAddManualFriend, &local_0x38);
    if (stack_chk_guard != &hook_or_fn_0x1a85fc) goto label_0x1a0108;
    return;

label_0x1a0108: ;
    goto label_0x1a0110;

label_0x1a0110: ;
    goto label_0x1a0124;
    r14 = __Unwind_Resume(&local_0x60);

label_0x19ff98: ;
label_0x1a00d8: ;
label_0x1a00e4: ;
label_0x1a00f4: ;
label_0x1a0114: ;
label_0x1a0124: ;
    return;
}

// [0x1a0128..0x1a02ac]
- (void)searchAndAddManualFriendByKeyword:(id)searchAndAddManualFriendByKeyword applyBlock:(id /* block */)applyBlock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x38, local_0x60;
    DYVal stack_chk_guard, v0, v1, w1;
    r1 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", searchAndAddManualFriendByKeyword, applyBlock);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x38, 5);
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r1, @"https://aweme.snssdk.com/aweme/v1/discover/search/");
    if (stack_chk_guard != &hook_or_fn_0x1a815c) goto label_0x1a0254;
    return;

label_0x1a0254: ;
    if (w1 != 1) goto label_0x1a02a8;
    r4 = DYCallSDK(objc_begin_catch, v0);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    r6 = hook_or_fn_0x1a439c(@"查询异常，请稍后重试", r5);
    r7 = DYCallSDK(objc_end_catch, r4, r5);
    goto label_0x1a0238;
    r8 = DYCallSDK(objc_end_catch, r7, r5);
    goto label_0x1a02a8;
    r9 = __Unwind_Resume(r8, r5);

label_0x1a0238: ;
label_0x1a02a8: ;
    return;
}

// [0x1a02ac..0x1a048c]
- (void)testSendTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x40, local_0x88;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(persistSelection));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(friends));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (!r4) goto label_0x1a0344;

label_0x1a0308: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1a0318;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x1a0318: ;
    r6 = DYMsg(v8[0], @selector(selected));
    if (!r6) goto label_0x1a032c;
    r7 = DYMsg(r2, @selector(addObject:), v8[0]);
    if ((0 + 1) < r4) goto label_0x1a030c;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (r8) goto label_0x1a0308;
    r9 = DYMsg(r2, @selector(count));
    if (!r9) goto label_0x1a0380;
    if (g_data_0x88ba31 != 1) goto label_0x1a03a8;
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(amberAccent));
    goto label_0x1a039c;
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(amberAccent));

label_0x1a039c: ;
    r12 = hook_or_fn_0x1a439c(r11);
    goto label_0x1a0464;
    r13 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r14 = DYMsg(r13, @selector(autoSparkMessageText));
    r15 = DYMsg(r2, @selector(count));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"将立即向已勾选的 %lu 位互关好友各发送 1 条「%@」（测试发送不受今日次数和时段限制）。");
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), self, @"flame", @"确认测试发送火花", r16, @"立即测试发送", @"取消", &local_0x10, 0x751610);
    if (stack_chk_guard != &local_0x10) goto label_0x1a0488;
    return;

label_0x1a0488: ;

label_0x1a030c: ;
label_0x1a032c: ;
label_0x1a0344: ;
label_0x1a0380: ;
label_0x1a03a8: ;
label_0x1a0464: ;
    return;
}

// [0x1a048c..0x1a057c]
- (void)startScanMutualFriends {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x1a2440(self, v30);
    r2 = hook_or_fn_0x1a4348(r1, v30);
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x1a0548;
    r4 = DYMsg(self, @selector(scanGeneration));
    r5 = DYMsg(self, @selector(setScanGeneration:), (r4 + 1));
    r6 = DYMsg(self, @selector(scanGeneration));
    r7 = DYMsg(self, @selector(setIsScanning:), 1);
    r8 = DYMsg(self, @selector(setCancelRequested:), 0);
    r9 = DYMsg(self, @selector(setScannedFollowingTotal:), 0);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"正在全量扫描账号 %@ 的互关好友（IM 关系链 + 好友列表 + 完整关注分页）…");
    r11 = DYMsg(self, @selector(statusLabel));
    r12 = DYMsg(r11, @selector(setText:), r10);
    r13 = DYMsg(self, @selector(fetchIMSpotlightRelationMaxTime:pageIdx:gen:myUID:mySecUID:), 0, 1, r6, r1, r2);
    goto label_0x1a056c;

label_0x1a0548: ;
    r14 = DYMsg(self, @selector(statusLabel));
    r15 = DYMsg(r14, @selector(setText:), @"⚠️ 暂未获取到登录 ID，请先确认已登录抖音或切到「我」主页后重试");
    return;

label_0x1a056c: ;
    return;
}

// [0x1a057c..0x1a0608]
- (void)finishMutualScanWithNote:(id)note {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(setIsScanning:), 0);
    r2 = DYMsg(self, @selector(friends));
    r3 = DYMsg(r2, @selector(sortUsingComparator:), __global_block_0x1a42b8);
    r4 = DYMsg(self, @selector(statusLabel));
    r5 = DYMsg(r4, @selector(setText:), note);
    r6 = DYMsg(self, @selector(rebuildFilteredList));
    r7 = DYMsg(self, @selector(refreshBottomBar));
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(reloadData));
    return;
}

// [0x1a0608..0x1a0a30]
- (BOOL)ingestUserObj:(id)ingestUserObj forceMutual:(BOOL)forceMutual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    if (!ingestUserObj) goto label_0x1a0888;
    r1 = hook_or_fn_0x1a2a24(ingestUserObj, @"userID", ingestUserObj, forceMutual);
    r2 = hook_or_fn_0x1a2a8c(r1, @"userID", ingestUserObj, forceMutual);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1a0890;
    r4 = hook_or_fn_0x1a2440(r3, @"userID", ingestUserObj, forceMutual);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1a0674;
    r6 = DYMsg(r2, @selector(isEqualToString:), r4);
    if ((r6 & 1)) goto label_0x1a0934;

label_0x1a0674: ;
    r7 = DYMsg(self, @selector(scannedFollowingTotal));
    r8 = DYMsg(self, @selector(setScannedFollowingTotal:), (r7 + 1));
    if (!(forceMutual & 1)) goto label_0x1a0898;
    r9 = hook_or_fn_0x1a2a24(ingestUserObj, @"secUserID", (r7 + 1));
    r10 = hook_or_fn_0x1a2a8c(r9, @"secUserID", (r7 + 1));
    r11 = hook_or_fn_0x1a2a24(ingestUserObj, @"nickname", (r7 + 1));
    r12 = hook_or_fn_0x1a2a8c(r11, @"nickname", (r7 + 1));
    r13 = hook_or_fn_0x1a2a24(ingestUserObj, @"alias", (r7 + 1));
    if (r13) goto label_0x1a0720;
    r14 = hook_or_fn_0x1a2a24(ingestUserObj, @"remarkName", (r7 + 1));

label_0x1a0720: ;
    r15 = hook_or_fn_0x1a2a8c(r14);
    if (r13) goto label_0x1a073c;
    r16 = hook_or_fn_0x1a2a24(ingestUserObj, @"uniqueID");
    if (r16) goto label_0x1a077c;
    r17 = hook_or_fn_0x1a2a24(ingestUserObj, @"shortID");

label_0x1a077c: ;
    r18 = hook_or_fn_0x1a2a8c(r17);
    if (r16) goto label_0x1a0798;
    r19 = hook_or_fn_0x1a2a24(ingestUserObj, @"avatarThumb");
    if (r19) goto label_0x1a07d8;
    r20 = hook_or_fn_0x1a2a24(ingestUserObj, @"avatarMedium");

label_0x1a07d8: ;
    r21 = hook_or_fn_0x1a4084(r20);
    if (r19) goto label_0x1a07f4;
    r22 = DYMsg(self, @selector(friendByUID));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), r2);
    if (!r23) goto label_0x1a093c;
    r24 = DYMsg(r10, @selector(length));
    if (!r24) goto label_0x1a083c;
    r25 = DYMsg(r23, @selector(setSecUid:), r10);
    r26 = DYMsg(r12, @selector(length));
    if (!r26) goto label_0x1a0854;
    r27 = DYMsg(r23, @selector(setNickname:), r12);
    r28 = DYMsg(r15, @selector(length));
    if (!r28) goto label_0x1a0864;
    r29 = DYMsg(r23, @selector(setRemarkName:), r15);
    r30 = DYMsg(r18, @selector(length));
    if (!r30) goto label_0x1a0874;
    r31 = DYMsg(r23, @selector(setUniqueId:), r18);
    r32 = DYMsg(r21, @selector(length));
    if (!r32) goto label_0x1a0a00;
    r33 = DYMsg(r23, @selector(setAvatarURL:), r21);
    goto label_0x1a0a00;

label_0x1a0888: ;
    goto label_0x1a0a20;

label_0x1a0890: ;
    goto label_0x1a0a1c;

label_0x1a0898: ;
    r34 = hook_or_fn_0x1a2a24(ingestUserObj, @"followStatus");
    r35 = DYMsg(r34, @selector(integerValue));
    r36 = hook_or_fn_0x1a2a24(ingestUserObj, @"followerStatus");
    r37 = DYMsg(r36, @selector(integerValue));
    r38 = hook_or_fn_0x1a2a24(ingestUserObj, @"closeFriendType");
    r39 = DYMsg(r38, @selector(integerValue));
    r40 = hook_or_fn_0x1a2a24(ingestUserObj, @"isFriend");
    r41 = DYMsg(r40, @selector(boolValue));
    if (r35 > 2) goto label_0x1a0688;
    if (r41) goto label_0x1a0688;

label_0x1a0934: ;
    goto label_0x1a0a18;
    r42 = DYMsg(DYMsg(objc_getClass("DAISparkFriend"), @selector(alloc)), @selector(init));
    r43 = DYMsg(r42, @selector(setUid:), r2);
    r44 = DYMsg(r42, @selector(setSecUid:), r10);
    r45 = DYMsg(r12, @selector(length));
    r46 = DYMsg(r42, @selector(setNickname:), ((r45 == 0) ? DYVal(r2 ) : DYVal(r12)));
    r47 = DYMsg(r42, @selector(setRemarkName:), r15);
    r48 = DYMsg(r42, @selector(setUniqueId:), r37);
    r49 = DYMsg(r42, @selector(setAvatarURL:), r21);
    r50 = DYMsg(r15, @selector(selectedUIDs));
    r51 = DYMsg(r50, @selector(containsObject:), r2);
    r52 = DYMsg(r42, @selector(setSelected:), r51);
    r53 = DYMsg(r15, @selector(friendByUID));
    r54 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), r42, r2);
    r55 = DYMsg(r15, @selector(friends));
    r56 = DYMsg(r55, @selector(addObject:), r42);
    return 0;

label_0x1a0688: ;
label_0x1a073c: ;
label_0x1a0798: ;
label_0x1a07f4: ;
label_0x1a083c: ;
label_0x1a0854: ;
label_0x1a0864: ;
label_0x1a0874: ;
label_0x1a093c: ;
label_0x1a0a00: ;
label_0x1a0a18: ;
label_0x1a0a1c: ;
label_0x1a0a20: ;
    return (BOOL)DYVal();
}

// [0x1a0a30..0x1a0f04]
- (BOOL)ingestUserDict:(id)ingestUserDict forceMutual:(BOOL)forceMutual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, ingestUserDict, r1, ingestUserDict, forceMutual);
    if (!(r2 & 1)) goto label_0x1a0c60;
    r3 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"uid");
    if (r3) goto label_0x1a0a90;
    r4 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"user_id");

label_0x1a0a90: ;
    r5 = hook_or_fn_0x1a2a8c(r4);
    if (r3) goto label_0x1a0aac;
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1a0c68;
    r7 = hook_or_fn_0x1a2440(r6);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1a0ad4;
    r9 = DYMsg(r5, @selector(isEqualToString:), r7);
    if ((r9 & 1)) goto label_0x1a0d0c;

label_0x1a0ad4: ;
    r10 = DYMsg(self, @selector(scannedFollowingTotal));
    r11 = DYMsg(self, @selector(setScannedFollowingTotal:), (r10 + 1));
    if (!(forceMutual & 1)) goto label_0x1a0c70;

label_0x1a0ae8: ;
    r12 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"sec_uid");
    if (r12) goto label_0x1a0b24;
    r13 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"sec_user_id");

label_0x1a0b24: ;
    r14 = hook_or_fn_0x1a2a8c(r13);
    if (r12) goto label_0x1a0b40;
    r15 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"nickname");
    r16 = hook_or_fn_0x1a2a8c(r15, @"nickname");
    r17 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"remark_name");
    if (r17) goto label_0x1a0ba8;
    r18 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"alias");

label_0x1a0ba8: ;
    r19 = hook_or_fn_0x1a2a8c(r18);
    if (r17) goto label_0x1a0bc4;
    r20 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"unique_id");
    r21 = hook_or_fn_0x1a2a8c(r20, @"unique_id");
    r22 = DYMsg(r21, @selector(length));
    if (r22) goto label_0x1a0c30;
    r23 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"short_id");
    r24 = hook_or_fn_0x1a2a8c(r23, @"short_id");

label_0x1a0c30: ;
    r25 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"avatar_thumb");
    if (!r25) goto label_0x1a0d14;
    goto label_0x1a0d60;

label_0x1a0c60: ;
    goto label_0x1a0ef4;

label_0x1a0c68: ;
    goto label_0x1a0ef0;

label_0x1a0c70: ;
    r26 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"follow_status");
    r27 = DYMsg(r26, @selector(integerValue));
    r28 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"follower_status");
    r29 = DYMsg(r28, @selector(integerValue));
    r30 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"close_friend_type");
    r31 = DYMsg(r30, @selector(integerValue));
    r32 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"is_friend");
    r33 = DYMsg(r32, @selector(boolValue));
    if (r27 > 2) goto label_0x1a0ae8;
    if (r33) goto label_0x1a0ae8;

label_0x1a0d0c: ;
    goto label_0x1a0eec;

label_0x1a0d14: ;
    r34 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"avatar_medium");
    if (!r34) goto label_0x1a0d40;
    goto label_0x1a0d60;

label_0x1a0d40: ;
    r35 = DYMsg(ingestUserDict, @selector(objectForKeyedSubscript:), @"avatar_168x168");

label_0x1a0d60: ;
    r36 = hook_or_fn_0x1a4084(r35);
    if (!1) goto label_0x1a0d7c;

label_0x1a0d7c: ;
    if (r33) goto label_0x1a0d84;
    r37 = DYMsg(self, @selector(friendByUID));
    r38 = DYMsg(r37, @selector(objectForKeyedSubscript:), r5);
    if (!r38) goto label_0x1a0e18;
    r39 = DYMsg(r14, @selector(length));
    if (!r39) goto label_0x1a0dd0;
    r40 = DYMsg(r38, @selector(setSecUid:), r14);
    r41 = DYMsg(r16, @selector(length));
    if (!r41) goto label_0x1a0de4;
    r42 = DYMsg(r38, @selector(setNickname:), r16);
    r43 = DYMsg(r19, @selector(length));
    if (!r43) goto label_0x1a0df4;
    r44 = DYMsg(r38, @selector(setRemarkName:), r19);
    r45 = DYMsg(r31, @selector(length));
    if (!r45) goto label_0x1a0e04;
    r46 = DYMsg(r38, @selector(setUniqueId:), r31);
    r47 = DYMsg(r36, @selector(length));
    if (!r47) goto label_0x1a0ed4;
    r48 = DYMsg(r38, @selector(setAvatarURL:), r36);
    goto label_0x1a0ed4;
    r49 = DYMsg(DYMsg(objc_getClass("DAISparkFriend"), @selector(alloc)), @selector(init));
    r50 = DYMsg(r49, @selector(setUid:), r5);
    r51 = DYMsg(r49, @selector(setSecUid:), r14);
    r52 = DYMsg(r16, @selector(length));
    r53 = DYMsg(r49, @selector(setNickname:), ((r52 == 0) ? DYVal(r5 ) : DYVal(r16)));
    r54 = DYMsg(r49, @selector(setRemarkName:), r19);
    r55 = DYMsg(r49, @selector(setUniqueId:), r31);
    r56 = DYMsg(r49, @selector(setAvatarURL:), r36);
    r57 = DYMsg(r14, @selector(selectedUIDs));
    r58 = DYMsg(r57, @selector(containsObject:), r5);
    r59 = DYMsg(r49, @selector(setSelected:), r58);
    r60 = DYMsg(r14, @selector(friendByUID));
    r61 = DYMsg(r60, @selector(setObject:forKeyedSubscript:), r49, r5);
    r62 = DYMsg(r14, @selector(friends));
    r63 = DYMsg(r62, @selector(addObject:), r49);
    return (r38 == 0);

label_0x1a0aac: ;
label_0x1a0b40: ;
label_0x1a0bc4: ;
label_0x1a0d84: ;
label_0x1a0dd0: ;
label_0x1a0de4: ;
label_0x1a0df4: ;
label_0x1a0e04: ;
label_0x1a0e18: ;
label_0x1a0ed4: ;
label_0x1a0eec: ;
label_0x1a0ef0: ;
label_0x1a0ef4: ;
    return (BOOL)DYVal();
}

// [0x1a0f04..0x1a10f8]
- (void)fetchIMSpotlightRelationMaxTime:(NSInteger)fetchIMSpotlightRelationMaxTime pageIdx:(NSInteger)pageIdx gen:(NSInteger)gen myUID:(id)myUID mySecUID:(id)mySecUID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x58, local_0x60, local_0x80;
    DYVal stack_chk_guard, v0, v1, v30;
    r1 = DYMsg(self, @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a1088;
    r2 = DYMsg(self, @selector(scanGeneration));
    if (r2 != gen) goto label_0x1a1088;
    r3 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", v30, fetchIMSpotlightRelationMaxTime, pageIdx);
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1a107c;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r3, fetchIMSpotlightRelationMaxTime, pageIdx);
    if (!(r4 & 1)) goto label_0x1a107c;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x60, 4);
    *&local_0x58 = /* weak */ self;
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r3, @"https://aweme.snssdk.com/aweme/v1/im/spotlight/relation/");
    goto label_0x1a1088;
    r8 = DYMsg(self, @selector(startNativeFollowingFallbackGen:myUID:mySecUID:), gen, myUID, mySecUID);
    if (stack_chk_guard != &hook_or_fn_0x1a3c68) goto label_0x1a10a0;
    return;

label_0x1a10a0: ;
    if (v1 != 1) goto label_0x1a10e8;
    r9 = DYCallSDK(objc_begin_catch, v0);
    r10 = DYMsg(self, @selector(fetchFriendListCursor:pageIdx:emptyStreak:gen:myUID:mySecUID:), 0, 1, 0, gen, myUID, mySecUID);
    r11 = DYCallSDK(objc_end_catch, r9, 0, 1);
    goto label_0x1a1070;
    r12 = DYCallSDK(objc_end_catch, r11, 0, 1);
    goto label_0x1a10f4;
    r13 = __Unwind_Resume(&local_0x58, 0, 1);

label_0x1a1070: ;
label_0x1a107c: ;
label_0x1a1088: ;
label_0x1a10e8: ;
label_0x1a10f4: ;
    return;
}

// [0x1a10f8..0x1a1308]
- (void)fetchFriendListCursor:(NSInteger)fetchFriendListCursor pageIdx:(NSInteger)pageIdx emptyStreak:(NSInteger)emptyStreak gen:(NSInteger)gen myUID:(id)myUID mySecUID:(id)mySecUID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x78, local_0x80;
    DYVal stack_chk_guard, v0, v1, v29, v30, v8;
    r1 = DYMsg(self, @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a1298;
    r2 = DYMsg(self, @selector(scanGeneration));
    if (r2 != gen) goto label_0x1a1298;
    r3 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", v30, fetchFriendListCursor, pageIdx);
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1a128c;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r3, fetchFriendListCursor, pageIdx);
    if (!(r4 & 1)) goto label_0x1a128c;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), &local_0x80, 2);
    r7 = DYMsg(r6, @selector(mutableCopy));
    r8 = DYMsg(myUID, @selector(length));
    if (!r8) goto label_0x1a11e4;
    r9 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), myUID, @"user_id");
    r10 = DYMsg(mySecUID, @selector(length));
    if (!r10) goto label_0x1a11fc;
    r11 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), mySecUID, @"sec_user_id");

label_0x1a11fc: ;
    *&local_0x78 = /* weak */ self;
    r12 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), &local_0x78, @"https://aweme.snssdk.com/aweme/v1/user/friend/list/");
    goto label_0x1a1298;
    r13 = DYMsg(self, @selector(startNativeFollowingFallbackGen:myUID:mySecUID:), gen, myUID, mySecUID);
    if (stack_chk_guard != &hook_or_fn_0x1a38d4) goto label_0x1a12b0;
    return;

label_0x1a12b0: ;
    if (v1 != 1) goto label_0x1a12f8;
    r14 = DYCallSDK(objc_begin_catch, v0);
    r15 = DYMsg(self, @selector(fetchNetworkFollowingMaxTime:offset:pageIdx:stalePages:gen:myUID:mySecUID:), 0, 0, 1, 0, gen, myUID, v8);
    r16 = DYCallSDK(objc_end_catch, r14, 0, 0);
    goto label_0x1a1280;
    r17 = DYCallSDK(objc_end_catch, r16, 0, 0);
    goto label_0x1a1304;
    r18 = __Unwind_Resume(&local_0x78, 0, 0);

label_0x1a11e4: ;
label_0x1a1280: ;
label_0x1a128c: ;
label_0x1a1298: ;
label_0x1a12f8: ;
label_0x1a1304: ;
    return;
}

// [0x1a1308..0x1a15c4]
- (void)fetchNetworkFollowingMaxTime:(NSInteger)fetchNetworkFollowingMaxTime offset:(NSInteger)offset pageIdx:(NSInteger)pageIdx stalePages:(NSInteger)stalePages gen:(NSInteger)gen myUID:(id)myUID mySecUID:(id)mySecUID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x78, local_0x80;
    DYVal stack_chk_guard, v0, v1, v29, v30;
    r1 = DYMsg(self, @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a1500;
    r2 = DYMsg(self, @selector(scanGeneration));
    if (r2 != gen) goto label_0x1a1500;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), &local_0x80, 4);
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(myUID, @selector(length));
    if (!r7) goto label_0x1a142c;
    r8 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), myUID, @"user_id");
    r9 = DYMsg(v29[0x10], @selector(length));
    if (!r9) goto label_0x1a1444;
    r10 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), v29[0x10], @"sec_user_id");
    r11 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", v30, v29[0x10], @"sec_user_id");
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1a14f4;
    r12 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r11, v29[0x10], @"sec_user_id");
    if (!(r12 & 1)) goto label_0x1a14f4;
    *&local_0x78 = /* weak */ self;
    r13 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r11, @"https://aweme.snssdk.com/aweme/v1/user/following/list/");
    goto label_0x1a14fc;
    r14 = DYMsg(self, @selector(startNativeFollowingFallbackGen:myUID:mySecUID:), gen, myUID, v29[0x10]);
    if (stack_chk_guard != &hook_or_fn_0x1a33cc) goto label_0x1a1518;
    return;

label_0x1a1518: ;
    if (v1 != 1) goto label_0x1a15b4;
    r15 = DYCallSDK(objc_begin_catch, v0);
    r16 = DYMsg(self, @selector(friends));
    r17 = DYMsg(r16, @selector(count));
    if ((r17 == 0)) goto label_0x1a159c;
    r18 = DYMsg(self, @selector(friends));
    r19 = DYMsg(r18, @selector(count));
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r21 = DYMsg(self, @selector(finishMutualScanWithNote:), r20);
    goto label_0x1a15a4;
    r22 = DYMsg(self, @selector(startNativeFollowingFallbackGen:myUID:mySecUID:), r20, myUID, v29[0x10]);
    r23 = DYCallSDK(objc_end_catch, r15, r20, myUID);
    goto label_0x1a14ec;
    r24 = DYCallSDK(objc_end_catch, r23, r20, myUID);
    goto label_0x1a15c0;
    r25 = __Unwind_Resume(&local_0x78, r20, myUID);

label_0x1a142c: ;
label_0x1a1444: ;
label_0x1a14ec: ;
label_0x1a14f4: ;
label_0x1a14fc: ;
label_0x1a1500: ;
label_0x1a159c: ;
label_0x1a15a4: ;
label_0x1a15b4: ;
label_0x1a15c0: ;
    return;
}

// [0x1a15c4..0x1a16d8]
- (void)startNativeFollowingFallbackGen:(NSInteger)startNativeFollowingFallbackGen myUID:(id)myUID mySecUID:(id)mySecUID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    if (!DYCallSDK(NSClassFromString, @"AWEUserFollowingManager")) goto label_0x1a1674;
    r1 = DYCallSDK(NSSelectorFromString, @"initWithUserID:", v30, startNativeFollowingFallbackGen, myUID);
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserFollowingManager"), @selector(instancesRespondToSelector:), r1);
    if (!r2) goto label_0x1a1674;
    r3 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEUserFollowingManager"), @selector(alloc)), r1, myUID);
    if (!r3) goto label_0x1a1670;
    r4 = DYCallSDK(NSSelectorFromString, @"fetchUserFollowingWithCompletion:", r1, myUID, myUID);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, myUID, myUID);
    if ((r5 & 1)) goto label_0x1a1650;
    r6 = DYCallSDK(NSSelectorFromString, @"loadMoreWithCompletion:", r4, myUID, myUID);
    r7 = DYCallSDK(objc_opt_respondsToSelector, r3, r6, myUID, myUID);
    if (!(r7 & 1)) goto label_0x1a1670;
    r8 = DYMsg(self, @selector(setFollowingManager:), r3);
    r9 = DYMsg(self, @selector(fetchNextNativePage:gen:myUID:mySecUID:), 1, startNativeFollowingFallbackGen, myUID, mySecUID);
    goto label_0x1a16ac;
    r10 = DYMsg(self, @selector(friends));
    r11 = DYMsg(r10, @selector(count));
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r13 = DYMsg(self, @selector(finishMutualScanWithNote:), r12);
    return;
    if (r6 != 1) goto label_0x1a16d4;
    r14 = DYCallSDK(objc_begin_catch, myUID, r6, r12, startNativeFollowingFallbackGen);
    r15 = DYCallSDK(objc_end_catch, r14, r6, r12, startNativeFollowingFallbackGen);
    goto label_0x1a1674;

label_0x1a16d4: ;
    r16 = __Unwind_Resume();

label_0x1a1650: ;
label_0x1a1670: ;
label_0x1a1674: ;
label_0x1a16ac: ;
    return;
}

// [0x1a16d8..0x1a1968]
- (void)fetchNextNativePage:(NSInteger)fetchNextNativePage gen:(NSInteger)gen myUID:(id)myUID mySecUID:(id)mySecUID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x58, local_0x8, local_0x90;
    DYVal v29, v30;
    r1 = DYMsg(self, @selector(cancelRequested));
    if ((r1 & 1)) goto label_0x1a1898;
    r2 = DYMsg(self, @selector(scanGeneration));
    if (r2 != gen) goto label_0x1a1898;
    r3 = DYMsg(self, @selector(followingManager));
    if (!r3) goto label_0x1a1898;
    r4 = DYCallSDK(NSSelectorFromString, @"loadMoreWithCompletion:", v30, fetchNextNativePage, gen);
    r5 = DYCallSDK(NSSelectorFromString, @"fetchUserFollowingWithCompletion:", v30, fetchNextNativePage, gen);
    if (fetchNextNativePage < 2) goto label_0x1a1770;
    r6 = DYMsg(self, @selector(followingManager));
    r7 = DYCallSDK(objc_opt_respondsToSelector, r6, r4, fetchNextNativePage, gen);

label_0x1a1770: ;
    r8 = DYMsg(self, @selector(followingManager));
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, ((fetchNextNativePage != 2) ? DYVal(r4 ) : DYVal(r5)));
    if (!(r9 & 1)) goto label_0x1a1898;
    *(v29 - 0x70) = /* weak */ self;
    r10 = DYCallSDK(dispatch_time, 0, 0x1836e2100);
    r11 = DYCallSDK(dispatch_after, r10, dispatch_main_q, &local_0x58);
    r12 = DYMsg(self, @selector(followingManager));
    r13 = DYMsg(r12, ((fetchNextNativePage != 2) ? DYVal(r4 ) : DYVal(r5)), &local_0x8);
    r14 = __Block_object_dispose(&local_0x90, 8, &local_0x8);
    goto label_0x1a18d4;
    r15 = DYMsg(self, @selector(friends));
    r16 = DYMsg(r15, @selector(count));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r18 = DYMsg(self, @selector(finishMutualScanWithNote:), r17);
    return;
    if (8 != 1) goto label_0x1a1958;
    r19 = DYCallSDK(objc_begin_catch, myUID, 8, r17);
    g_data_0x878018 = 1;
    r20 = DYMsg(self, @selector(friends));
    r21 = DYMsg(r20, @selector(count));
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已同步 %lu 位互关好友");
    r23 = DYMsg(self, @selector(finishMutualScanWithNote:), r22);
    r24 = DYCallSDK(objc_end_catch, r19, 8, r22);
    goto label_0x1a1888;
    r25 = DYCallSDK(objc_end_catch, r24, 8, r22);
    r26 = __Block_object_dispose(&local_0x90, 8, r22);
    r27 = __Unwind_Resume(r24, 8, r22);

label_0x1a1888: ;
label_0x1a1898: ;
label_0x1a18d4: ;
label_0x1a1958: ;
    return;
}

// [0x1a1968..0x1a1974]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    return 0.01;
}

// [0x1a1974..0x1a199c]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, 0.01));
    return r1;
}

// [0x1a199c..0x1a19e4]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(filteredFriends));
    r2 = DYMsg(r1, @selector(count));
    return tableView;
}

// [0x1a19e4..0x1a1a10]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(filteredFriends));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1a1a10..0x1a1f04]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x10, local_0x48;
    DYVal v30;
    r1 = DYMsg(self, @selector(filteredFriends));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1a1b24;
    r3 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"spark_friend_row", cellForRowAtIndexPath);
    r4 = DYMsg(self, @selector(filteredFriends));
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = hook_or_fn_0x1a2440(r4, v30, r5, cellForRowAtIndexPath);
    r8 = hook_or_fn_0x1a2494(r7, v30, r5, cellForRowAtIndexPath);
    r9 = DYMsg(r6, @selector(uid));
    r10 = DYMsg(r8, @selector(objectForKeyedSubscript:), r9);
    r11 = DYMsg(r6, @selector(avatarURL));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x1a1d7c;
    r13 = DYMsg(self, @selector(avatarCache));
    r14 = DYMsg(r6, @selector(avatarURL));
    r15 = DYMsg(r13, @selector(objectForKey:), r14);
    goto label_0x1a1d80;
    r16 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(r16, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(r16, @selector(setSelectionStyle:), 0);
    r20 = DYMsg(r3, @selector(bounds));
    r21 = DYCallSDK(CGRectGetWidth, r20, v30, 0, 0);
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, (tableView + -32), 86));
    r23 = DYMsg(r22, @selector(setAutoresizingMask:), 2);
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r25 = DYMsg(r22, @selector(setBackgroundColor:), r24);
    r26 = DYMsg(r22, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 18);
    r28 = DYMsg(r22, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r30 = DYMsg(r16, @selector(contentView));
    r31 = DYMsg(r30, @selector(addSubview:), r22);
    r32 = DYMsg(self, @selector(searchField));
    r33 = DYMsg(r32, @selector(text));
    r34 = DYMsg(r33, @selector(length));
    r35 = DYMsg(r22, @selector(bounds));
    r36 = DYCallSDK(CGRectGetWidth, r35, v30, r22, 0);
    r37 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 18, (18 + -36), 22));
    r38 = DYMsg(r37, @selector(setAutoresizingMask:), 2);
    r39 = DYMsg(self, @selector(isScanning));
    r40 = DYMsg(r37, @selector(setText:), ((r39 != 0) ? @"正在扫描互关好友…" : ((r34 == 0) ? DYVal(@"暂未扫描到互关好友" ) : DYVal(@"未找到匹配的互关好友"))));
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r39 != 0) ? @"正在扫描互关好友…" : ((r34 == 0) ? DYVal(@"暂未扫描到互关好友" ) : DYVal(@"未找到匹配的互关好友"))), 0);
    r42 = DYMsg(r37, @selector(setFont:), r41);
    r43 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r44 = DYMsg(r37, @selector(setTextColor:), r43);
    r45 = DYMsg(r37, @selector(setTextAlignment:), 1);
    r46 = DYMsg(r22, @selector(addSubview:), r37);
    r47 = DYMsg(r22, @selector(bounds));
    r48 = DYCallSDK(CGRectGetWidth, r47, v30, r37, 0);
    r49 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 44, (15 + -36), 20));
    r50 = DYMsg(r49, @selector(setAutoresizingMask:), 2);
    r51 = DYMsg(r49, @selector(setText:), ((r34 == 0) ? DYVal(@"可点右上角刷新重扫，或点 + 输入抖音号添加" ) : DYVal(@"试试清空搜索词，或点右上角 + 手动添加")));
    r52 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r34 == 0) ? DYVal(@"可点右上角刷新重扫，或点 + 输入抖音号添加" ) : DYVal(@"试试清空搜索词，或点右上角 + 手动添加")), 0);
    r53 = DYMsg(r49, @selector(setFont:), r52);
    r54 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r55 = DYMsg(r49, @selector(setTextColor:), r54);
    r56 = DYMsg(r49, @selector(setTextAlignment:), 1);
    r57 = DYMsg(r22, @selector(addSubview:), r49);
    goto label_0x1a1ed4;

label_0x1a1d7c: ;
    r58 = DYMsg(r54, @selector(filteredFriends));
    r59 = DYMsg(r58, @selector(count));
    r60 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r61 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r62 = DYMsg(r3, @selector(configureFriend:sentTime:avatar:isSingle:isFirst:isLast:), r22, r49, 0, (r59 < 2), (r60 == 0), (r61 == (r59 - 1)));
    if (0) goto label_0x1a1ebc;
    r63 = DYMsg(r22, @selector(avatarURL));
    r64 = DYMsg(r63, @selector(length));
    if (!r64) goto label_0x1a1ebc;
    r65 = DYMsg(r22, @selector(avatarURL));
    *&local_0x48 = /* weak */ r54;
    r66 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r67 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r65);
    r68 = DYMsg(r66, @selector(dataTaskWithURL:completionHandler:), r67, &local_0x10);
    r69 = DYMsg(r68, @selector(resume));
    return r3;
    goto label_0x1a1efc;
    r70 = __Unwind_Resume((&local_0x10 + 0x30), &local_0x48, r67, &local_0x10);

label_0x1a1b24: ;
label_0x1a1d80: ;
label_0x1a1ebc: ;
label_0x1a1ed4: ;
label_0x1a1efc: ;
    return (id)DYVal();
}

// [0x1a1f04..0x1a2038]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v2;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 0);
    r2 = DYMsg(self, @selector(filteredFriends));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1a201c;
    r4 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r5 = DYMsg(r4, @selector(selectionChanged));
    r6 = DYMsg(self, @selector(filteredFriends));
    r7 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(r8, @selector(selected));
    r10 = DYMsg(r8, @selector(setSelected:), r7);
    r11 = DYMsg(r8, @selector(selected));
    r12 = DYMsg(self, @selector(selectedUIDs));
    r13 = DYMsg(r8, @selector(uid));
    if (!r11) goto label_0x1a1fd8;
    r14 = DYMsg(r12, @selector(addObject:), r13);
    goto label_0x1a1fdc;

label_0x1a1fd8: ;
    r15 = DYMsg(v0, @selector(removeObject:), v2);
    r16 = DYMsg(self, @selector(persistSelection));
    r17 = DYMsg(self, @selector(refreshBottomBar));
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r19 = DYMsg(tableView, @selector(reloadRowsAtIndexPaths:withRowAnimation:), r18, 5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1a2034;
    return;

label_0x1a2034: ;

label_0x1a1fdc: ;
label_0x1a201c: ;
    return;
}

// [0x1a2038..0x1a2044]
- (id)searchCardView {
    return self->_searchCardView;
}

// [0x1a2044..0x1a2070]
- (void)setSearchCardView:(id)searchCardView {
    self->_searchCardView = searchCardView;
    return;
}

// [0x1a2070..0x1a207c]
- (id)searchField {
    return self->_searchField;
}

// [0x1a207c..0x1a20a8]
- (void)setSearchField:(id)searchField {
    self->_searchField = searchField;
    return;
}

// [0x1a20a8..0x1a20b4]
- (id)searchClearBtn {
    return self->_searchClearBtn;
}

// [0x1a20b4..0x1a20e0]
- (void)setSearchClearBtn:(id)searchClearBtn {
    self->_searchClearBtn = searchClearBtn;
    return;
}

// [0x1a20e0..0x1a20ec]
- (id)tableView {
    return self->_tableView;
}

// [0x1a20ec..0x1a2118]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1a2118..0x1a2124]
- (id)statusDot {
    return self->_statusDot;
}

// [0x1a2124..0x1a2150]
- (void)setStatusDot:(id)statusDot {
    self->_statusDot = statusDot;
    return;
}

// [0x1a2150..0x1a215c]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x1a215c..0x1a2188]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}

// [0x1a2188..0x1a2194]
- (id)selectAllButton {
    return self->_selectAllButton;
}

// [0x1a2194..0x1a21c0]
- (void)setSelectAllButton:(id)selectAllButton {
    self->_selectAllButton = selectAllButton;
    return;
}

// [0x1a21c0..0x1a21cc]
- (id)selectedCountLabel {
    return self->_selectedCountLabel;
}

// [0x1a21cc..0x1a21f8]
- (void)setSelectedCountLabel:(id)selectedCountLabel {
    self->_selectedCountLabel = selectedCountLabel;
    return;
}

// [0x1a21f8..0x1a2204]
- (id)testSendButton {
    return self->_testSendButton;
}

// [0x1a2204..0x1a2230]
- (void)setTestSendButton:(id)testSendButton {
    self->_testSendButton = testSendButton;
    return;
}

// [0x1a2230..0x1a223c]
- (id)friends {
    return self->_friends;
}

// [0x1a223c..0x1a2268]
- (void)setFriends:(id)friends {
    self->_friends = friends;
    return;
}

// [0x1a2268..0x1a2274]
- (id)filteredFriends {
    return self->_filteredFriends;
}

// [0x1a2274..0x1a22a0]
- (void)setFilteredFriends:(id)filteredFriends {
    self->_filteredFriends = filteredFriends;
    return;
}

// [0x1a22a0..0x1a22ac]
- (id)friendByUID {
    return self->_friendByUID;
}

// [0x1a22ac..0x1a22d8]
- (void)setFriendByUID:(id)friendByUID {
    self->_friendByUID = friendByUID;
    return;
}

// [0x1a22d8..0x1a22e4]
- (id)selectedUIDs {
    return self->_selectedUIDs;
}

// [0x1a22e4..0x1a2310]
- (void)setSelectedUIDs:(id)selectedUIDs {
    self->_selectedUIDs = selectedUIDs;
    return;
}

// [0x1a2310..0x1a231c]
- (id)avatarCache {
    return self->_avatarCache;
}

// [0x1a231c..0x1a2348]
- (void)setAvatarCache:(id)avatarCache {
    self->_avatarCache = avatarCache;
    return;
}

// [0x1a2348..0x1a2354]
- (id)followingManager {
    return self->_followingManager;
}

// [0x1a2354..0x1a2380]
- (void)setFollowingManager:(id)followingManager {
    self->_followingManager = followingManager;
    return;
}

// [0x1a2380..0x1a238c]
- (BOOL)isScanning {
    return self->_isScanning;
}

// [0x1a238c..0x1a2398]
- (void)setIsScanning:(BOOL)isScanning {
    self->_isScanning = isScanning;
    return;
}

// [0x1a2398..0x1a23a4]
- (BOOL)cancelRequested {
    return self->_cancelRequested;
}

// [0x1a23a4..0x1a23b0]
- (void)setCancelRequested:(BOOL)cancelRequested {
    self->_cancelRequested = cancelRequested;
    return;
}

// [0x1a23b0..0x1a23bc]
- (NSInteger)scannedFollowingTotal {
    return self->_scannedFollowingTotal;
}

// [0x1a23bc..0x1a23c8]
- (void)setScannedFollowingTotal:(NSInteger)scannedFollowingTotal {
    self->_scannedFollowingTotal = scannedFollowingTotal;
    return;
}

// [0x1a23c8..0x1a23d4]
- (NSInteger)scanGeneration {
    return self->_scanGeneration;
}

// [0x1a23d4..0x1a23e0]
- (void)setScanGeneration:(NSInteger)scanGeneration {
    self->_scanGeneration = scanGeneration;
    return;
}


@end
