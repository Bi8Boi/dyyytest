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
    r1 = [(id)arg0 length];
    r2 = hook_or_fn_0x1a268c(((r1 == 0) ? @"default" : arg0), v30, arg2, arg3);
    r3 = [NSString stringWithFormat:@"%@|%@"];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 dictionaryForKey:@"dai_v104_spark_sent_ledger"];
    r6 = [(id)r5 objectForKeyedSubscript:r3];
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, r3, arg3);
    if (!(r8 & 1)) goto label_0x1a2558;
    r9 = [(id)r5 objectForKeyedSubscript:r3];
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1a261c;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x1a2618;
    r3 = [(id)*(arg0 + 0x30) avatarCache];
    r4 = [(id)r3 setObject:r2 forKey:arg0[0x20]];
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r2, arg0[0x20]);
    return arg1;

label_0x1a2618: ;
label_0x1a261c: ;
    return (DYVal)DYVal();
}

// [0x1a2628..0x1a268c] // Refs: DAISparkFriendRowCell
DYVal hook_or_fn_0x1a2628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x30) tableView];
    r2 = [(id)r1 cellForRowAtIndexPath:arg0[0x20]];
    r3 = [DAISparkFriendRowCell class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg0[0x20], arg3);
    if (!(r4 & 1)) goto label_0x1a2680;
    r5 = [(id)r2 setAvatarImageSmooth:arg0[0x28]];

label_0x1a2680: ;
    return r2;
}

// [0x1a268c..0x1a26e4] // Refs: NSDate, NSDateFormatter
DYVal hook_or_fn_0x1a268c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [[NSDateFormatter alloc] init];
    r2 = [(id)r1 setDateFormat:@"yyyy-MM-dd"];
    r3 = [NSDate date];
    r4 = [(id)r1 stringFromDate:r3];
    return r4;
}

// [0x1a26e4..0x1a2a24] // Refs: DAIVideoExtractor, TKKSChatBackingState
DYVal hook_or_fn_0x1a26e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v2, v29, v8, w1;
    r1 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x1a2900;

label_0x1a2728: ;

label_0x1a272c: ;
    if ((*v8) == (*r1)) goto label_0x1a274c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"]);

label_0x1a274c: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[v10])) goto label_0x1a28d8;
    r3 = [@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (!r3) goto label_0x1a28d8;

label_0x1a278c: ;

label_0x1a2790: ;
    if ((*v8) == (*r3)) goto label_0x1a27a8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"]);

label_0x1a27a8: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[v10]), r5);
    if (!(r6 & 1)) goto label_0x1a2894;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[v10]), r5, v2);
    if (!r7) goto label_0x1a2894;
    r8 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (!r8) goto label_0x1a2890;

label_0x1a27f4: ;

label_0x1a27f8: ;
    if ((*v8) == (*v8)) goto label_0x1a2810;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x1a2810: ;
    r10 = hook_or_fn_0x1a2a24(r7, v8[0]);
    if (!r10) goto label_0x1a286c;
    r11 = hook_or_fn_0x1a2a24(r10, @"userID");
    r12 = hook_or_fn_0x1a2a8c(r11, @"userID");
    r13 = [(id)r12 length];
    if (!(r13 == 0)) goto label_0x1a2a00;
    if ((0 + 1) < r8) goto label_0x1a27f8;
    r14 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (r14) goto label_0x1a27f4;

label_0x1a2894: ;
    if ((0 + 1) < r3) goto label_0x1a2790;
    goto label_0x1a28bc;
    if (w1 != 1) goto label_0x1a2a20;
    r15 = DY_SDK_CALL(objc_begin_catch);
    r16 = DY_SDK_CALL(objc_end_catch, r15);
    goto label_0x1a2894;
    r17 = [@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (r17) goto label_0x1a278c;

label_0x1a28d8: ;
    if ((v10 + 1) < v8) goto label_0x1a272c;
    r18 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r18) goto label_0x1a2728;

label_0x1a2900: ;
    r19 = [DAIVideoExtractor activeKeyWindow];
    r20 = [(id)r19 rootViewController];
    r21 = hook_or_fn_0x1a2af8(r20);
    if (!r21) goto label_0x1a29f8;
    r22 = [@[@"user", @"userModel", @"userForTabVC"] countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (!r22) goto label_0x1a29f8;

label_0x1a2964: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x1a297c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"user", @"userModel", @"userForTabVC"]);

label_0x1a297c: ;
    r24 = hook_or_fn_0x1a2a24(r21, v8[0]);
    if (!r24) goto label_0x1a29d4;
    r25 = hook_or_fn_0x1a2a24(r24, @"userID");
    r26 = hook_or_fn_0x1a2a8c(r25, @"userID");
    r27 = [(id)r26 length];
    if (!((r27 == 0) & 1)) goto label_0x1a29fc;
    if ((0 + 1) < r22) goto label_0x1a2968;
    r28 = [@[@"user", @"userModel", @"userForTabVC"] countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (r28) goto label_0x1a2964;

label_0x1a29f8: ;
    if ((*stack_chk_guard) != v8) goto label_0x1a2a1c;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1a2a74;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1a2a74;
    r4 = [(id)arg0 valueForKey:arg1];
    goto label_0x1a2a78;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);

label_0x1a2a74: ;
    return 0;

label_0x1a2a78: ;
    return (DYVal)DYVal();
}

// [0x1a2a8c..0x1a2af8] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1a2a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a2ab8;
    goto label_0x1a2ae8;

label_0x1a2ab8: ;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1a2ae4;
    r5 = [(id)arg0 stringValue];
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
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = [(id)r2 containsString:@"UserHomeViewController"];
    if (!r3) goto label_0x1a2b50;
    goto label_0x1a2cb8;

label_0x1a2b48: ;
    goto label_0x1a2cbc;

label_0x1a2b50: ;
    r4 = [UITabBarController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x1a2bd4;
    r6 = [(id)arg0 viewControllers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (!r7) goto label_0x1a2bd0;

label_0x1a2b8c: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x1a2b9c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x1a2b9c: ;
    r9 = hook_or_fn_0x1a2af8(v8[0]);
    if (r9) goto label_0x1a2cb4;
    if ((0 + 1) < r7) goto label_0x1a2b90;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (r10) goto label_0x1a2b8c;

label_0x1a2bd4: ;
    r11 = [UINavigationController class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r11);
    if (!(r12 & 1)) goto label_0x1a2c4c;
    r13 = [(id)arg0 viewControllers];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (!r14) goto label_0x1a2c48;

label_0x1a2c0c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1a2c1c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x1a2af8((*v8)[0]);
    if (r16) goto label_0x1a2cb4;
    if ((0 + 1) < r14) goto label_0x1a2c10;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (r17) goto label_0x1a2c0c;
    r18 = [(id)arg0 childViewControllers];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (!r19) goto label_0x1a2ca8;

label_0x1a2c6c: ;
    if ((*v8) == (*(*v8))) goto label_0x1a2c7c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = hook_or_fn_0x1a2af8((*v8)[0]);
    if (r21) goto label_0x1a2cb4;
    if ((0 + 1) < r19) goto label_0x1a2c70;
    r22 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (r22) goto label_0x1a2c6c;
    goto label_0x1a2cb8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1a2cd8;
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
    r1 = [(id)*(arg0 + 0x28) cancelRequested];
    if ((r1 & 1)) goto label_0x1a2d5c;
    r2 = [(id)*(arg0 + 0x28) scanGeneration];
    if (r2 != arg0[0x30]) goto label_0x1a2d5c;
    if ((arg0[0x20][0x8][0x18] & 1)) goto label_0x1a2d5c;
    *(arg0[0x20][0x8] + 0x18) = 1;
    r3 = [(id)*(arg0 + 0x28) friends];
    r4 = [(id)r3 count];
    r5 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r6 = [(id)*(arg0 + 0x28) finishMutualScanWithNote:r5];

label_0x1a2d5c: ;
    return *(arg0 + 0x28);
}

// [0x1a2d68..0x1a2dfc]
DYVal hook_or_fn_0x1a2d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v30;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, v30);
    return (&local_0x0 + 0x48);
}

// [0x1a2dfc..0x1a2e20]
DYVal hook_or_fn_0x1a2dfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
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
    r1 = [(id)*(arg0 + 0x48) cancelRequested];
    if ((r1 & 1)) goto label_0x1a3304;
    r2 = [(id)*(arg0 + 0x48) scanGeneration];
    if (r2 != arg0[0x50]) goto label_0x1a3304;
    if ((arg0[0x40][0x8][0x18] & 1)) goto label_0x1a3304;
    *(arg0[0x40][0x8] + 0x18) = 1;
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v21, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x1a2f00;
    r5 = hook_or_fn_0x1a2a24((*arg0), @"userList", arg2, arg3);
    if (!r5) goto label_0x1a2ecc;

label_0x1a2ec4: ;
    goto label_0x1a2f00;

label_0x1a2ecc: ;
    r6 = hook_or_fn_0x1a2a24((*arg0), @"followings");
    if (r6) goto label_0x1a2f00;
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x1a3318;

label_0x1a2f00: ;
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, (*arg0), r9);
    if (!(r10 & 1)) goto label_0x1a2f20;
    goto label_0x1a2f68;
    r11 = hook_or_fn_0x1a2a24((*arg0), @"userList");
    if (!r11) goto label_0x1a2f48;
    goto label_0x1a2f64;

label_0x1a2f48: ;
    r12 = hook_or_fn_0x1a2a24((*arg0), @"followings");
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x1a2f7c;
    r15 = [(id)r12 count];
    if (r15) goto label_0x1a3050;

label_0x1a2f7c: ;
    r16 = [(id)*(arg0 + 0x48) followingManager];
    r17 = hook_or_fn_0x1a2a24(r16, @"userList");
    if (!r17) goto label_0x1a2fb4;
    goto label_0x1a302c;

label_0x1a2fb4: ;
    r18 = [(id)*(arg0 + 0x48) followingManager];
    r19 = hook_or_fn_0x1a2a24(r18, @"followingList");
    if (!r19) goto label_0x1a2ff0;
    goto label_0x1a3024;

label_0x1a2ff0: ;
    r20 = [(id)*(arg0 + 0x48) followingManager];
    r21 = hook_or_fn_0x1a2a24(r20, @"dataSource");
    r22 = [NSArray class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x1a304c;
    r24 = [NSArray class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r24);
    if ((r25 & 1)) goto label_0x1a3064;

label_0x1a3064: ;
    r26 = [(id)*(arg0 + 0x48) friends];
    r27 = [(id)r26 count];
    r28 = [NSArray0__struct countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r28) goto label_0x1a30f8;

label_0x1a309c: ;
    if ((*v8) == (*v8)) goto label_0x1a30ac;
    r29 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x1a30ac: ;
    r30 = [NSDictionary class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r30);
    if (!(r31 & 1)) goto label_0x1a30d4;
    r32 = [(id)*(arg0 + 0x48) ingestUserDict:v8[0] forceMutual:0];
    goto label_0x1a30e0;
    r33 = [(id)*(arg0 + 0x48) ingestUserObj:v8[0] forceMutual:0];
    if ((0 + 1) < r28) goto label_0x1a30a0;
    r34 = [NSArray0__struct countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r34) goto label_0x1a309c;
    r35 = hook_or_fn_0x1a2a24((*arg0), @"hasMore", &local_0x60, &local_0xa0);
    r36 = [(id)r35 boolValue];
    if (!(r36 & 1)) goto label_0x1a3124;
    goto label_0x1a31a0;

label_0x1a3124: ;
    r37 = [(id)*(arg0 + 0x48) followingManager];
    r38 = hook_or_fn_0x1a2a24(r37, @"hasMore");
    r39 = [(id)r38 boolValue];
    if (!(r39 & 1)) goto label_0x1a315c;
    goto label_0x1a3198;

label_0x1a315c: ;
    r40 = [(id)*(arg0 + 0x48) followingManager];
    r41 = hook_or_fn_0x1a2a24(r40, @"loadmoreHasMore");
    r42 = [(id)r41 boolValue];
    r43 = [(id)*(arg0 + 0x48) friends];
    r44 = [(id)r43 count];
    r45 = [NSString stringWithFormat:@"原生扫描第 %ld 页… 找到 %lu 位互关好友"];
    r46 = [(id)*(arg0 + 0x48) statusLabel];
    r47 = [(id)r46 setText:r45];
    r48 = [(id)*(arg0 + 0x48) friends];
    r49 = [(id)r48 count];
    if (r49 == r27) goto label_0x1a3244;
    r50 = [(id)*(arg0 + 0x48) rebuildFilteredList];
    r51 = [(id)*(arg0 + 0x48) refreshBottomBar];
    r52 = [(id)*(arg0 + 0x48) tableView];
    r53 = [(id)r52 reloadData];

label_0x1a3244: ;
    if (!r42) goto label_0x1a32bc;
    r54 = NSArray0__struct.count;
    if (!r54) goto label_0x1a32bc;
    if (arg0[0x58] > 0x77) goto label_0x1a32bc;
    r55 = DY_SDK_CALL(dispatch_time, 0, 0x11e1a300);
    r56 = DY_SDK_CALL(dispatch_after, r55, dispatch_main_q, &local_0x18);
    goto label_0x1a32f8;

label_0x1a32bc: ;
    r57 = [(id)*(arg0 + 0x48) friends];
    r58 = [(id)r57 count];
    r59 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r60 = [(id)*(arg0 + 0x48) finishMutualScanWithNote:r59];

label_0x1a32f8: ;
    if ((*stack_chk_guard) != v8) goto label_0x1a3354;
    return *(arg0 + 0x48);

label_0x1a3318: ;
    r61 = hook_or_fn_0x1a2a24((*NSArray0__struct), @"userList");
    if (r61) goto label_0x1a2ec4;
    r62 = hook_or_fn_0x1a2a24((*NSArray0__struct), @"followings");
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 8, arg3);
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
    return [(id)v8 fetchNextNativePage:(v9 + 1) gen:arg3 myUID:v4 mySecUID:arg0[0x30]];
}

// [0x1a33cc..0x1a345c]
DYVal hook_or_fn_0x1a33cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x38) cancelRequested];
    if ((r1 & 1)) goto label_0x1a3874;
    r2 = [(id)*(arg0 + 0x38) scanGeneration];
    if (r2 != arg0[0x40]) goto label_0x1a3874;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1a34b4;
    goto label_0x1a34b8;

label_0x1a34b4: ;
    r5 = [0 objectForKeyedSubscript:@"followings"];
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"followings");
    if (!(r7 & 1)) goto label_0x1a3500;
    r8 = [0 objectForKeyedSubscript:@"followings"];
    goto label_0x1a3550;

label_0x1a3500: ;
    r9 = [0 objectForKeyedSubscript:@"user_list"];
    r10 = [r8[0xc48] class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"user_list");
    if (!(r11 & 1)) goto label_0x1a3548;
    r12 = [0 objectForKeyedSubscript:@"user_list"];
    goto label_0x1a354c;
    r13 = [(id)*(arg0 + 0x38) friends];
    r14 = [(id)r13 count];
    r15 = [NSArray0__struct countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (!r15) goto label_0x1a35c8;

label_0x1a358c: ;

label_0x1a3590: ;
    if ((*v8) == (*v8)) goto label_0x1a35a0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x1a35a0: ;
    r17 = [(id)*(arg0 + 0x38) ingestUserDict:v8[0] forceMutual:0];
    if ((0 + 1) < r15) goto label_0x1a3590;
    r18 = [NSArray0__struct countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (r18) goto label_0x1a358c;
    r19 = [0 objectForKeyedSubscript:@"has_more"];
    r20 = [(id)r19 boolValue];
    r21 = [0 objectForKeyedSubscript:@"min_time"];
    r22 = [(id)r21 longLongValue];
    r23 = [0 objectForKeyedSubscript:@"offset"];
    r24 = [(id)r23 longLongValue];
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
    r28 = [(id)*(arg0 + 0x38) scannedFollowingTotal];
    r29 = [(id)*(arg0 + 0x38) friends];
    r30 = [(id)r29 count];
    r31 = [NSString stringWithFormat:@"阶段 3/3 · 关注分页第 %ld 页（已扫 %ld 条），找到 %lu 位互关…"];
    r32 = [(id)*(arg0 + 0x38) statusLabel];
    r33 = [(id)r32 setText:r31];
    r34 = [(id)*(arg0 + 0x38) friends];
    r35 = [(id)r34 count];
    if (r35 == r14) goto label_0x1a375c;
    r36 = [(id)*(arg0 + 0x38) rebuildFilteredList];
    r37 = [(id)*(arg0 + 0x38) refreshBottomBar];
    r38 = [(id)*(arg0 + 0x38) tableView];
    r39 = [(id)r38 reloadData];

label_0x1a375c: ;
    if (!r20) goto label_0x1a37fc;
    r40 = NSArray0__struct.count;
    if ((r40 != 0) > 1) goto label_0x1a37fc;
    if (arg0[0x60] > 0x95) goto label_0x1a37fc;
    r41 = DY_SDK_CALL(dispatch_time, 0, 0x10b07600);
    r42 = DY_SDK_CALL(dispatch_after, r41, dispatch_main_q, &local_0x40);
    goto label_0x1a3868;

label_0x1a37fc: ;
    r43 = [(id)*(arg0 + 0x38) friends];
    r44 = [(id)r43 count];
    if (!r44) goto label_0x1a381c;
    goto label_0x1a382c;

label_0x1a381c: ;
    r45 = [(id)*(arg0 + 0x38) scannedFollowingTotal];
    if (!r45) goto label_0x1a3888;
    r46 = [(id)*(arg0 + 0x38) friends];
    r47 = [(id)r46 count];
    r48 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r49 = [(id)*(arg0 + 0x38) finishMutualScanWithNote:r48];

label_0x1a3868: ;
    if ((*stack_chk_guard) != v8) goto label_0x1a389c;
    return *(arg0 + 0x38);

label_0x1a3888: ;
    r50 = [(id)*(arg0 + 0x38) startNativeFollowingFallbackGen:r48[0x40] myUID:v3 mySecUID:v4];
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
    r1 = [(id)v8 fetchNetworkFollowingMaxTime:arg2 offset:arg3 pageIdx:(v9 + 1) stalePages:v5 gen:v6 myUID:v7 mySecUID:v8];
    return r1;
}

// [0x1a38d4..0x1a3958]
DYVal hook_or_fn_0x1a38d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x38) cancelRequested];
    if ((r1 & 1)) goto label_0x1a3c34;
    r2 = [(id)*(arg0 + 0x38) scanGeneration];
    if (r2 != arg0[0x40]) goto label_0x1a3c34;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1a39a8;
    goto label_0x1a39ac;

label_0x1a39a8: ;
    r5 = [0 objectForKeyedSubscript:@"friends"];
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"friends");
    if (!(r7 & 1)) goto label_0x1a39fc;
    r8 = [0 objectForKeyedSubscript:@"friends"];
    goto label_0x1a3a3c;
    r9 = [0 objectForKeyedSubscript:@"user_list"];
    r10 = [r8[0xc48] class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"user_list");
    if (!(r11 & 1)) goto label_0x1a3a34;
    r12 = [0 objectForKeyedSubscript:@"user_list"];
    goto label_0x1a3a38;
    r13 = [NSArray0__struct countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r13) goto label_0x1a3aa4;

label_0x1a3a5c: ;
    if ((*v8) == (*v8)) goto label_0x1a3a6c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x1a3a6c: ;
    r15 = [(id)*(arg0 + 0x38) ingestUserDict:v8[0] forceMutual:1];
    if ((0 + 1) < r13) goto label_0x1a3a60;
    r16 = [NSArray0__struct countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r16) goto label_0x1a3a5c;
    goto label_0x1a3aa8;

label_0x1a3aa4: ;
    r17 = [0 objectForKeyedSubscript:@"has_more"];
    r18 = [(id)r17 boolValue];
    r19 = [0 objectForKeyedSubscript:@"cursor"];
    r20 = [(id)r19 longLongValue];
    if (!1) goto label_0x1a3afc;
    goto label_0x1a3b00;

label_0x1a3afc: ;

label_0x1a3b00: ;
    r21 = [(id)*(arg0 + 0x38) friends];
    r22 = [(id)r21 count];
    r23 = [NSString stringWithFormat:@"阶段 2/3 · 互关好友表第 %ld 页，已发现 %lu 位互关…"];
    r24 = [(id)*(arg0 + 0x38) statusLabel];
    r25 = [(id)r24 setText:r23];
    r26 = [(id)*(arg0 + 0x38) rebuildFilteredList];
    r27 = [(id)*(arg0 + 0x38) refreshBottomBar];
    r28 = [(id)*(arg0 + 0x38) tableView];
    r29 = [(id)r28 reloadData];
    if (!r18) goto label_0x1a3c10;
    r30 = NSArray0__struct.count;
    if (!r30) goto label_0x1a3c10;
    if (r20 > arg0[0x58]) goto label_0x1a3c10;
    if (arg0[0x50] > 0x63) goto label_0x1a3c10;
    r31 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, r23);
    r32 = DY_SDK_CALL(dispatch_after, r31, dispatch_main_q, &local_0x18);
    goto label_0x1a3c2c;

label_0x1a3c10: ;
    r33 = [(id)*(arg0 + 0x38) fetchNetworkFollowingMaxTime:0 offset:0 pageIdx:1 stalePages:0 gen:arg0[0x30][0x40] myUID:v7 mySecUID:v8];
    if ((*stack_chk_guard) != v8) goto label_0x1a3c48;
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
    return [(id)v8 fetchFriendListCursor:arg2 pageIdx:(v9 + 1) emptyStreak:v4 gen:arg0[0x50] myUID:v6 mySecUID:v7];
}

// [0x1a3c68..0x1a3cf0]
DYVal hook_or_fn_0x1a3c68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x38) cancelRequested];
    if ((r1 & 1)) goto label_0x1a4054;
    r2 = [(id)*(arg0 + 0x38) scanGeneration];
    if (r2 != arg0[0x40]) goto label_0x1a4054;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1a3d40;
    goto label_0x1a3d44;

label_0x1a3d40: ;
    r5 = [0 objectForKeyedSubscript:@"followings"];
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"followings");
    if (!(r7 & 1)) goto label_0x1a3d94;
    r8 = [0 objectForKeyedSubscript:@"followings"];
    goto label_0x1a3dd8;
    r9 = [0 objectForKeyedSubscript:@"user_list"];
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"user_list");
    if (!(r11 & 1)) goto label_0x1a3dd0;
    r12 = [0 objectForKeyedSubscript:@"user_list"];
    goto label_0x1a3dd4;
    r13 = [NSArray0__struct countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r13) goto label_0x1a3eb0;

label_0x1a3e0c: ;
    if ((*v8) == (*v8)) goto label_0x1a3e1c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x1a3e1c: ;
    r15 = [v8[0] objectForKeyedSubscript:@"follow_status"];
    r16 = [(id)r15 integerValue];
    r17 = [v8[0] objectForKeyedSubscript:@"follower_status"];
    r18 = [(id)r17 integerValue];
    if (r18 != 1) goto label_0x1a3e7c;
    r19 = [(id)*(arg0 + 0x38) ingestUserDict:v8[0] forceMutual:1];
    if ((0 + 1) < r13) goto label_0x1a3e10;
    goto label_0x1a3e9c;

label_0x1a3e7c: ;
    if (r16) goto label_0x1a3e70;
    r20 = [v8[0] objectForKeyedSubscript:@"follow_status"];
    if (!r20) goto label_0x1a3e64;
    goto label_0x1a3e70;
    r21 = [NSArray0__struct countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r21) goto label_0x1a3e0c;
    r22 = [(id)r16 objectForKeyedSubscript:@"has_more"];
    r23 = [(id)r22 boolValue];
    r24 = [(id)r16 objectForKeyedSubscript:@"min_time"];
    r25 = [(id)r24 longLongValue];
    if (r25 > 0) goto label_0x1a3f20;
    r26 = [(id)r16 objectForKeyedSubscript:@"max_time"];
    r27 = [(id)r26 longLongValue];
    r28 = [(id)*(arg0 + 0x38) friends];
    r29 = [(id)r28 count];
    r30 = [NSString stringWithFormat:@"阶段 1/3 · IM 关系链第 %ld 页，已发现 %lu 位互关…"];
    r31 = [(id)*(arg0 + 0x38) statusLabel];
    r32 = [(id)r31 setText:r30];
    r33 = [(id)*(arg0 + 0x38) rebuildFilteredList];
    r34 = [(id)*(arg0 + 0x38) refreshBottomBar];
    r35 = [(id)*(arg0 + 0x38) tableView];
    r36 = [(id)r35 reloadData];
    if (!r23) goto label_0x1a4038;
    r37 = NSArray0__struct.count;
    if (!r37) goto label_0x1a4038;
    if (r27 < 1) goto label_0x1a4038;
    if (r27 == NSArray0__struct[0x50]) goto label_0x1a4038;
    if (NSArray0__struct[0x48] > 39) goto label_0x1a4038;
    r38 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, r30, &local_0xc0);
    r39 = DY_SDK_CALL(dispatch_after, r38, dispatch_main_q, &local_0x30, &local_0xc0);
    goto label_0x1a404c;

label_0x1a4038: ;
    r40 = [(id)*(arg0 + 0x38) fetchFriendListCursor:0 pageIdx:1 emptyStreak:0 gen:NSArray0__struct[0x40] myUID:v6 mySecUID:v7];
    if ((*stack_chk_guard) != v8) goto label_0x1a4068;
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
    return [(id)v8 fetchIMSpotlightRelationMaxTime:arg2 pageIdx:(v9 + 1) gen:v4 myUID:v5 mySecUID:v6];
}

// [0x1a4084..0x1a42b8] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1a4084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x1a4298;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1a40d8;
    r3 = [(id)arg0 hasPrefix:@"http"];
    goto label_0x1a4298;
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, @"http", arg3);
    if (!(r5 & 1)) goto label_0x1a415c;
    r6 = [(id)arg0 objectForKeyedSubscript:@"url_list"];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"url_list", arg3);
    if (!(r8 & 1)) goto label_0x1a4158;
    r9 = [(id)r6 count];
    if (!r9) goto label_0x1a4158;
    r10 = [(id)r6 firstObject];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"url_list", arg3);
    if (!(r12 & 1)) goto label_0x1a4158;
    r13 = [(id)r6 firstObject];
    goto label_0x1a4298;
    r14 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r14) goto label_0x1a4294;

label_0x1a4184: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1a41a0;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x1a41a0: ;
    r16 = hook_or_fn_0x1a2a24(arg0, v8[0]);
    r17 = [NSArray class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17);
    if (!(r18 & 1)) goto label_0x1a4240;
    r19 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r19) goto label_0x1a4260;

label_0x1a41f0: ;
    if ((*v8) == (*v8)) goto label_0x1a4200;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r21);
    if (!(r22 & 1)) goto label_0x1a421c;
    r23 = [(*v8)[0] hasPrefix:@"http"];
    if (r23) goto label_0x1a4248;
    if ((0 + 1) < r19) goto label_0x1a41f4;
    r24 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r24) goto label_0x1a41f0;
    goto label_0x1a4258;
    goto label_0x1a4274;

label_0x1a4258: ;
    goto label_0x1a4264;

label_0x1a4260: ;
    if (!1) goto label_0x1a4298;
    if ((0 + 1) < r14) goto label_0x1a418c;
    r25 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r25) goto label_0x1a4184;
    if ((*stack_chk_guard) != v8) goto label_0x1a42b4;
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
    r1 = [(id)arg1 selected];
    r2 = [(id)arg2 selected];
    if (r1 == r2) goto label_0x1a4304;
    r3 = [(id)arg1 selected];
    goto label_0x1a4338;

label_0x1a4304: ;
    r4 = [((r3 != 0) ? -1 : (-1 + 1)) displayTitle];
    r5 = [(id)arg2 displayTitle];
    r6 = [(id)r4 localizedStandardCompare:r5];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1a43ec;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x1a43ec: ;
    return (DYVal)DYVal();
}

// [0x1a43fc..0x1a44ac] // Refs: DAITheme, NSString
DYVal hook_or_fn_0x1a43fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    g_data_0x88ba31 = 1;
    r1 = [arg0[0x20] count];
    r2 = [NSString stringWithFormat:@"🔥 开始向 %lu 位好友测试发送「%@」…"];
    r3 = [DAITheme amberAccent];
    r4 = hook_or_fn_0x1a439c(r2, r3, @"🔥 开始向 %lu 位好友测试发送「%@」…", arg3);
    r5 = hook_or_fn_0x1a2440(r2, r3, @"🔥 开始向 %lu 位好友测试发送「%@」…", arg3);
    r6 = [arg0[0x20] count];
    r7 = hook_or_fn_0x1a44ac(arg0[0x20], 0, 1, r5);
    return r5;
}

// [0x1a44ac..0x1a4660] // Refs: DAIConfig, DAITheme, NSString
DYVal hook_or_fn_0x1a44ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x18;
    DYVal v0, v5;
    r1 = [(id)arg0 count];
    if (arg1 >= r1) goto label_0x1a4584;
    r2 = [(id)arg0 objectAtIndexedSubscript:arg1];
    r3 = [DAIConfig shared];
    r4 = [(id)r3 autoSparkMessageText];
    r5 = hook_or_fn_0x1a46e4(r2, r4, &local_0x18, arg3);
    goto label_0x1a464c;

label_0x1a4584: ;
    g_data_0x88ba31 = 0;
    r6 = [DAIConfig shared];
    if (!(arg2 & 1)) goto label_0x1a45e8;
    r7 = [(id)arg0 count];
    r8 = [NSString stringWithFormat:@"🔥 测试发送结束：成功 %ld / %lu 位"];
    if (v5 >= 1) goto label_0x1a462c;
    r9 = [DAITheme coralDanger];
    goto label_0x1a4638;

label_0x1a45e8: ;
    r10 = [(id)r6 autoSparkHideAllToast];
    if ((r10 & 1)) goto label_0x1a4648;
    r11 = [(id)r6 autoSparkShowAllDoneToast];
    if (v5 < 1) goto label_0x1a4648;
    if (!r11) goto label_0x1a4648;
    r12 = [NSString stringWithFormat:@"✅ 今日火花已全部发送完毕（共 %ld 位）"];

label_0x1a462c: ;
    r13 = [(id)v0 emeraldAccent];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r1 = [NSMutableArray array];
    r2 = [@[@"AWEIMSendMessageController", @"AWEIMShareAndForwardMessageSender", @"AWEIMShareModel", @"AWEIMMessageConversation", @"AWEIMTextMessage", @"TIMXOConversation", @"TIMXMessageSender", @"TIMXConversationORMCacheServiceIMPL", @"IESIMClient", @"IESIMConversationDataManager", @"TIMXSDKInstance", @"TIMXOSDKInstance"] countByEnumeratingWithState:&local_0x6b0 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x1a4aa0;

label_0x1a477c: ;

label_0x1a4780: ;
    if ((*v8) == (*r2)) goto label_0x1a47a0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEIMSendMessageController", @"AWEIMShareAndForwardMessageSender", @"AWEIMShareModel", @"AWEIMMessageConversation", @"AWEIMTextMessage", @"TIMXOConversation", @"TIMXMessageSender", @"TIMXConversationORMCacheServiceIMPL", @"IESIMClient", @"IESIMConversationDataManager", @"TIMXSDKInstance", @"TIMXOSDKInstance"]);

label_0x1a47a0: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1a4a70;
    r4 = [NSMutableArray array];
    r5 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(NSClassFromString, v8[0]));
    r6 = DY_SDK_CALL(class_copyMethodList, r5, &local_0x630);

label_0x1a47e0: ;
    if (0 >= 0) goto label_0x1a48f4;
    r7 = [(id)r4 count];
    if (r7 >= 8) goto label_0x1a48f4;
    r8 = DY_SDK_CALL(method_getName, r6[0]);
    r9 = DY_SDK_CALL(NSStringFromSelector, r8);
    r10 = [(id)r9 lowercaseString];
    r11 = [(id)r10 containsString:@"share"];
    if ((r11 & 1)) goto label_0x1a48bc;
    r12 = [(id)r10 containsString:@"inst"];
    if ((r12 & 1)) goto label_0x1a48bc;
    r13 = [(id)r10 containsString:@"conv"];
    if ((r13 & 1)) goto label_0x1a48bc;
    r14 = [(id)r10 containsString:@"root"];
    if ((r14 & 1)) goto label_0x1a48bc;
    r15 = [(id)r10 containsString:@"send"];
    if ((r15 & 1)) goto label_0x1a48bc;
    r16 = [(id)r10 containsString:@"default"];
    if ((r16 & 1)) goto label_0x1a48bc;
    r17 = [(id)r10 containsString:@"model"];
    if ((r17 & 1)) goto label_0x1a48bc;
    r18 = [(id)r10 containsString:@"create"];
    if (!r18) goto label_0x1a48e4;
    r19 = [NSString stringWithFormat:@"+%@"];
    r20 = [(id)r4 addObject:r19];
    goto label_0x1a47e0;
    r21 = DY_SDK_CALL(free, r6, r19);
    r22 = [NSMutableArray array];
    r23 = DY_SDK_CALL(class_copyMethodList, DY_SDK_CALL(NSClassFromString, v8[0]), &local_0x5b0, r19);

label_0x1a4924: ;
    if (0 >= 0) goto label_0x1a49f0;
    r24 = [(id)r22 count];
    if (r24 >= 8) goto label_0x1a49f0;
    r25 = DY_SDK_CALL(method_getName, r23[0]);
    r26 = DY_SDK_CALL(NSStringFromSelector, r25);
    r27 = [(id)r26 lowercaseString];
    r28 = [(id)r27 containsString:@"initwith"];
    if ((r28 & 1)) goto label_0x1a49bc;
    r29 = [(id)r27 containsString:@"sendmessage"];
    if ((r29 & 1)) goto label_0x1a49bc;
    r30 = [(id)r27 containsString:@"rootobject"];
    if ((r30 & 1)) goto label_0x1a49bc;
    r31 = [(id)r27 containsString:@"conversationwith"];
    if ((r31 & 1)) goto label_0x1a49bc;
    r32 = [(id)r27 containsString:@"sendtext"];
    if (!r32) goto label_0x1a49e0;
    r33 = [NSString stringWithFormat:@"-%@"];
    r34 = [(id)r22 addObject:r33];
    goto label_0x1a4924;
    r35 = DY_SDK_CALL(free, r23, r33);
    r36 = [(id)r4 componentsJoinedByString:@","];
    r37 = [(id)r22 componentsJoinedByString:@","];
    r38 = [NSString stringWithFormat:@"%@ [%@ | %@]"];
    r39 = [(id)r1 addObject:r38];

label_0x1a4a70: ;
    if ((0 + 1) < r2) goto label_0x1a4780;
    r40 = [@[@"AWEIMSendMessageController", @"AWEIMShareAndForwardMessageSender", @"AWEIMShareModel", @"AWEIMMessageConversation", @"AWEIMTextMessage", @"TIMXOConversation", @"TIMXMessageSender", @"TIMXConversationORMCacheServiceIMPL", @"IESIMClient", @"IESIMConversationDataManager", @"TIMXSDKInstance", @"TIMXOSDKInstance"] countByEnumeratingWithState:&local_0x6b0 objects:(v29 - 0xf0) count:16];
    if (r40) goto label_0x1a477c;
    r41 = [(id)r1 count];
    if (!r41) goto label_0x1a4acc;
    r42 = [(id)r1 componentsJoinedByString:@"\n"];
    goto label_0x1a4ad4;

label_0x1a4acc: ;

label_0x1a4ad4: ;
    g_data_0x88d4e8 = @"(未探测到关键 IM 类)";
    if (((r41 == 0) & 1)) goto label_0x1a4af8;

label_0x1a4afc: ;
    r43 = hook_or_fn_0x1a2440();
    r44 = [(id)r43 length];
    if (!r44) goto label_0x1a4bb8;
    r45 = [(id)arg0 uid];
    r46 = [(id)r45 length];
    if ((r46 == 0)) goto label_0x1a4bb8;
    r47 = [(id)arg0 uid];
    r48 = [(id)r43 length];
    if (!r48) goto label_0x1a4bd0;
    r49 = [(id)r47 length];
    if (!r49) goto label_0x1a4bd0;
    r50 = [(id)r43 longLongValue];
    r51 = [(id)r47 longLongValue];
    if (r50 >= 1) goto label_0x1a4bdc;
    r52 = [(id)r43 compare:r47];
    r53 = [(id)r43 compare:r47];
    goto label_0x1a4bf0;
    r54 = (arg2[0x10])(arg2, 0, @"未获取到登录账号或好友 UID");
    goto label_0x1a6180;
    goto label_0x1a4c14;

label_0x1a4bdc: ;
    r55 = [NSString stringWithFormat:@"0:1:%@:%@"];
    r56 = [(id)arg1 length];
    r57 = hook_or_fn_0x1a6290(((r56 == 0) ? @"🔥" : arg1), @"0:1:%@:%@");
    r58 = [(id)arg0 uid];
    r59 = [(id)arg0 secUid];
    r60 = [(id)r55 length];
    if (!r60) goto label_0x1a51cc;
    r61 = hook_or_fn_0x1a6290(r60, @"0:1:%@:%@");
    if (!r61) goto label_0x1a4f80;
    r62 = [@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"] countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xf0) count:16];
    if (!r62) goto label_0x1a4e80;

label_0x1a4ce4: ;

label_0x1a4ce8: ;
    if ((*v8) == v9) goto label_0x1a4d04;
    r63 = DY_SDK_CALL(objc_enumerationMutation, @[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"]);

label_0x1a4d04: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1a4e50;
    r64 = [@[@"instanceWithRootObject:identifier:", @"conversationWithRootObject:identifier:"] countByEnumeratingWithState:&local_0x330 objects:&local_0x6b0 count:16];
    if (!r64) goto label_0x1a4db4;

label_0x1a4d38: ;

label_0x1a4d3c: ;
    if ((*v8) == (*v8)) goto label_0x1a4d4c;
    r65 = DY_SDK_CALL(objc_enumerationMutation, @[@"instanceWithRootObject:identifier:", @"conversationWithRootObject:identifier:"]);

label_0x1a4d4c: ;
    r66 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r67 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r66);
    if (!(r67 & 1)) goto label_0x1a4d80;
    r68 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r66, r61);
    if (r68) goto label_0x1a51e0;
    if ((0 + 1) < r64) goto label_0x1a4d3c;
    goto label_0x1a4da0;
    if (r66 != 1) goto label_0x1a61b8;
    r69 = DY_SDK_CALL(objc_begin_catch, r68, r66, r61, r55);
    r70 = DY_SDK_CALL(objc_end_catch, r69, r66, r61, r55);
    goto label_0x1a4d80;

label_0x1a4da0: ;
    r71 = [@[@"instanceWithRootObject:identifier:", @"conversationWithRootObject:identifier:"] countByEnumeratingWithState:&local_0x330 objects:&local_0x6b0 count:16];
    if (r71) goto label_0x1a4d38;
    r72 = [@[@"conversationWithIdentifier:rootObject:", @"conversationWithIdentifier:inRootObject:"] countByEnumeratingWithState:&local_0x2f0 objects:&local_0x630 count:16];
    if (!r72) goto label_0x1a4e50;

label_0x1a4dd4: ;

label_0x1a4dd8: ;
    if ((*v8) == (*v8)) goto label_0x1a4de8;
    r73 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationWithIdentifier:rootObject:", @"conversationWithIdentifier:inRootObject:"]);

label_0x1a4de8: ;
    r74 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r75 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r74);
    if (!(r75 & 1)) goto label_0x1a4e1c;
    r76 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r74, r55);
    if (r76) goto label_0x1a51e0;
    if ((0 + 1) < r72) goto label_0x1a4dd8;
    goto label_0x1a4e3c;
    if (r74 != 1) goto label_0x1a61b8;
    r77 = DY_SDK_CALL(objc_begin_catch, r76, r74, r55, r61);
    r78 = DY_SDK_CALL(objc_end_catch, r77, r74, r55, r61);
    goto label_0x1a4e1c;

label_0x1a4e3c: ;
    r79 = [@[@"conversationWithIdentifier:rootObject:", @"conversationWithIdentifier:inRootObject:"] countByEnumeratingWithState:&local_0x2f0 objects:&local_0x630 count:16];
    if (r79) goto label_0x1a4dd4;

label_0x1a4e50: ;
    if ((0 + 1) < v8) goto label_0x1a4ce8;
    r80 = [@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"] countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xf0) count:16];
    if (v8) goto label_0x1a4ce4;

label_0x1a4e80: ;
    if (!DY_SDK_CALL(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL")) goto label_0x1a4f80;
    r81 = DY_SDK_CALL(NSSelectorFromString, @"instanceWithRootObject:");
    r82 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL"), r81);
    if (!(r82 & 1)) goto label_0x1a4ec0;
    r83 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL"), r81, r61);
    if (r83) goto label_0x1a4ed8;

label_0x1a4ec0: ;
    r84 = hook_or_fn_0x1a6560(DY_SDK_CALL(NSClassFromString, @"TIMXConversationORMCacheServiceIMPL"));
    if (!r84) goto label_0x1a4f80;
    r85 = [@[@"conversationWithIdentifier_QueryFromCache:", @"conversationWithIdentifier_QueryFromDB:"] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x5b0 count:16];
    if (!r85) goto label_0x1a4f7c;

label_0x1a4f08: ;

label_0x1a4f0c: ;
    if ((*v8) == (*v8)) goto label_0x1a4f1c;
    r86 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationWithIdentifier_QueryFromCache:", @"conversationWithIdentifier_QueryFromDB:"]);

label_0x1a4f1c: ;
    r87 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r88 = DY_SDK_CALL(objc_opt_respondsToSelector, r84, r87);
    if (!(r88 & 1)) goto label_0x1a4f48;
    r89 = objc_msgSend(r84, r87, r55);
    if (r89) goto label_0x1a51d4;
    if ((0 + 1) < r85) goto label_0x1a4f0c;
    goto label_0x1a4f68;
    if (r87 != 1) goto label_0x1a61b8;
    r90 = DY_SDK_CALL(objc_begin_catch, r89, r87, r55);
    r91 = DY_SDK_CALL(objc_end_catch, r90, r87, r55);
    goto label_0x1a4f48;

label_0x1a4f68: ;
    r92 = [@[@"conversationWithIdentifier_QueryFromCache:", @"conversationWithIdentifier_QueryFromDB:"] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x5b0 count:16];
    if (r92) goto label_0x1a4f08;
    r93 = [@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"] countByEnumeratingWithState:&local_0x270 objects:&local_0x530 count:16];
    if (!r93) goto label_0x1a5038;

label_0x1a4fb8: ;

label_0x1a4fbc: ;
    if ((*v8) == (*v8)) goto label_0x1a4fcc;
    r94 = DY_SDK_CALL(objc_enumerationMutation, @[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"]);

label_0x1a4fcc: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1a5004;
    r95 = DY_SDK_CALL(NSSelectorFromString, @"conversationWithIdentifier:");
    r96 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r95);
    if (!(r96 & 1)) goto label_0x1a5004;
    r97 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r95, r55);
    if (r97) goto label_0x1a51e0;
    if ((0 + 1) < r93) goto label_0x1a4fbc;
    goto label_0x1a5024;
    if (r95 != 1) goto label_0x1a61b8;
    r98 = DY_SDK_CALL(objc_begin_catch, r97, r95, r55);
    r99 = DY_SDK_CALL(objc_end_catch, r98, r95, r55);
    goto label_0x1a5004;

label_0x1a5024: ;
    r100 = [@[@"TIMXOConversation", @"IESIMConversation", @"TIMXConversation"] countByEnumeratingWithState:&local_0x270 objects:&local_0x530 count:16];
    if (r100) goto label_0x1a4fb8;
    r101 = [@[@"TIMXOConversationManager", @"IESIMConversationDataManager", @"AWEIMConversationManager", @"IESIMConversationService"] countByEnumeratingWithState:&local_0x230 objects:&local_0x4b0 count:16];
    if (!r101) goto label_0x1a51c4;

label_0x1a5064: ;

label_0x1a5068: ;
    if ((*v8) == (*r101)) goto label_0x1a5080;
    r102 = DY_SDK_CALL(objc_enumerationMutation, @[@"TIMXOConversationManager", @"IESIMConversationDataManager", @"AWEIMConversationManager", @"IESIMConversationService"]);

label_0x1a5080: ;
    r103 = hook_or_fn_0x1a6560(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r103) goto label_0x1a5190;
    r104 = [@[@"conversationWithIdentifier:", @"conversationWithID:", @"conversationWithOtherUserID:"] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x430 count:16];
    if (!r104) goto label_0x1a518c;

label_0x1a50c8: ;

label_0x1a50cc: ;
    if ((*v8) == (*v8)) goto label_0x1a50e4;
    r105 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationWithIdentifier:", @"conversationWithID:", @"conversationWithOtherUserID:"]);

label_0x1a50e4: ;
    r106 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r107 = DY_SDK_CALL(objc_opt_respondsToSelector, r103, r106);
    if (!(r107 & 1)) goto label_0x1a5150;
    r108 = [v8[0] containsString:@"OtherUser"];
    r109 = objc_msgSend(r103, r106, ((r108 != 0) ? r58 : r55));
    if (!r109) goto label_0x1a513c;

label_0x1a513c: ;
    if (!(r109 == 0)) goto label_0x1a51d8;
    if ((0 + 1) < r104) goto label_0x1a50cc;
    goto label_0x1a5174;
    if (w1 != 1) goto label_0x1a61b8;
    r110 = DY_SDK_CALL(objc_begin_catch, ((r108 != 0) ? r58 : r55));
    r111 = DY_SDK_CALL(objc_end_catch, r110);
    goto label_0x1a5150;
    r112 = [@[@"conversationWithIdentifier:", @"conversationWithID:", @"conversationWithOtherUserID:"] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x430 count:16];
    if (r112) goto label_0x1a50c8;

label_0x1a5190: ;
    if ((v9 + 1) < v8) goto label_0x1a5068;
    r113 = [@[@"TIMXOConversationManager", @"IESIMConversationDataManager", @"AWEIMConversationManager", @"IESIMConversationService"] countByEnumeratingWithState:&local_0x230 objects:&local_0x4b0 count:16];
    if (r113) goto label_0x1a5064;

label_0x1a51c4: ;
    goto label_0x1a51e0;

label_0x1a51cc: ;
    goto label_0x1a51e8;

label_0x1a51d4: ;

label_0x1a51e0: ;
    r114 = [(id)arg0 uid];
    r115 = [(id)arg0 secUid];
    r116 = [(id)r55 length];
    if (!r116) goto label_0x1a53bc;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageConversation")) goto label_0x1a53b8;
    r117 = [@[@"conversationWithIdentifier:", @"conversationWithConversationID:", @"conversationWithID:"] countByEnumeratingWithState:&local_0x630 objects:(v29 - 0xf0) count:16];
    if (!r117) goto label_0x1a52f4;

label_0x1a5284: ;

label_0x1a5288: ;
    if ((*v8) == (*v8)) goto label_0x1a5298;
    r118 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationWithIdentifier:", @"conversationWithConversationID:", @"conversationWithID:"]);

label_0x1a5298: ;
    r119 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r120 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageConversation"), r119);
    if (!(r120 & 1)) goto label_0x1a52c4;
    r121 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEIMMessageConversation"), r119, r55);
    if (r121) goto label_0x1a53bc;
    if ((0 + 1) < r117) goto label_0x1a5288;
    goto label_0x1a52e4;
    if (r119 != 1) goto label_0x1a61b8;
    r122 = DY_SDK_CALL(objc_begin_catch, r121, r119, r55);
    r123 = DY_SDK_CALL(objc_end_catch, r122, r119, r55);
    goto label_0x1a52c4;

label_0x1a52e4: ;
    r124 = [@[@"conversationWithIdentifier:", @"conversationWithConversationID:", @"conversationWithID:"] countByEnumeratingWithState:&local_0x630 objects:(v29 - 0xf0) count:16];
    if (r124) goto label_0x1a5284;

label_0x1a52f4: ;
    r125 = [@[@"initWithConversationID:", @"initWithConversationId:", @"initWithIdentifier:"] countByEnumeratingWithState:&local_0x5b0 objects:&local_0x6b0 count:16];
    if (!r125) goto label_0x1a53b8;

label_0x1a5334: ;

label_0x1a5338: ;
    if ((*v8) == (*v8)) goto label_0x1a5348;
    r126 = DY_SDK_CALL(objc_enumerationMutation, @[@"initWithConversationID:", @"initWithConversationId:", @"initWithIdentifier:"]);

label_0x1a5348: ;
    r127 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r128 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageConversation") instancesRespondToSelector:r127];
    if (!r128) goto label_0x1a5384;
    r129 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWEIMMessageConversation") alloc], r127, r55);
    if (r129) goto label_0x1a53bc;
    if ((0 + 1) < r125) goto label_0x1a5338;
    goto label_0x1a53a4;
    if (r127 != 1) goto label_0x1a61b8;
    r130 = DY_SDK_CALL(objc_begin_catch, r129, r127, r55);
    r131 = DY_SDK_CALL(objc_end_catch, r130, r127, r55);
    goto label_0x1a5384;

label_0x1a53a4: ;
    r132 = [@[@"initWithConversationID:", @"initWithConversationId:", @"initWithIdentifier:"] countByEnumeratingWithState:&local_0x5b0 objects:&local_0x6b0 count:16];
    if (r132) goto label_0x1a5334;

label_0x1a53b8: ;

label_0x1a53bc: ;
    r133 = [(id)arg0 uid];
    r134 = [(id)arg0 secUid];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMTextMessage")) goto label_0x1a55e8;
    r135 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:&local_0x6b0 count:2];
    r136 = DY_SDK_CALL(NSSelectorFromString, @"initWithContentDict:", (v29 - 0xf0), &local_0x6b0);
    r137 = [DY_SDK_CALL(NSClassFromString, @"AWEIMTextMessage") instancesRespondToSelector:r136];
    if (!r137) goto label_0x1a54bc;
    r138 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWEIMTextMessage") alloc], r136, r135);
    if (r138) goto label_0x1a54d8;
    r139 = [[DY_SDK_CALL(NSClassFromString, @"AWEIMTextMessage") alloc] init];
    if (!r139) goto label_0x1a5614;
    r140 = hook_or_fn_0x1a6620(r139, @"content", ((((r56 == 0) ? @"🔥" : arg1) == 0) ? @"🔥" : ((r56 == 0) ? @"🔥" : arg1)), &local_0x6b0);

label_0x1a54d8: ;
    r141 = hook_or_fn_0x1a2440();
    r142 = hook_or_fn_0x1a4348(r141);
    r143 = hook_or_fn_0x1a6620(r139, @"aweType", @(9007199261256542));
    r144 = hook_or_fn_0x1a6620(r139, @"messageType", 0x8011e0);
    r145 = [(id)r141 length];
    if (!r145) goto label_0x1a5550;
    r146 = hook_or_fn_0x1a6620(r139, @"fromUid", r141);
    r147 = hook_or_fn_0x1a6620(r139, @"sender", r141);
    r148 = [(id)r142 length];
    if (!r148) goto label_0x1a556c;
    r149 = hook_or_fn_0x1a6620(r139, @"secFromUid", r142);
    r150 = [(id)r133 length];
    if (!r150) goto label_0x1a558c;
    r151 = hook_or_fn_0x1a6620(r139, @"toUid", r133);
    r152 = hook_or_fn_0x1a6620(r139, @"toUserID", r133);
    r153 = [(id)r134 length];
    if (!r153) goto label_0x1a55a8;
    r154 = hook_or_fn_0x1a6620(r139, @"secToUid", r134);

label_0x1a55a8: ;
    r155 = [(id)r55 length];
    if (!r155) goto label_0x1a55d0;
    r156 = hook_or_fn_0x1a6620(r139, @"conversationID", r55);
    r157 = hook_or_fn_0x1a6620(r139, @"belongingConversationIdentifier", r55);

label_0x1a55d0: ;
    goto label_0x1a5618;

label_0x1a55e8: ;
    goto label_0x1a561c;
    if (w1 != 1) goto label_0x1a61b8;
    r158 = DY_SDK_CALL(objc_begin_catch, v0);
    r159 = DY_SDK_CALL(objc_end_catch, r158);
    goto label_0x1a4ec0;
    if (w1 != 1) goto label_0x1a61b8;
    r160 = DY_SDK_CALL(objc_begin_catch, r159);
    r161 = DY_SDK_CALL(objc_end_catch, r160);

label_0x1a5614: ;
    r162 = [NSMutableArray array];
    if (!v0) goto label_0x1a572c;
    r163 = hook_or_fn_0x1a66ec(((r56 == 0) ? @"🔥" : arg1), r55);
    if (!r163) goto label_0x1a573c;
    r164 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:isSaveDB:error:", r55);
    r165 = [(id)v0 class];
    r166 = DY_SDK_CALL(class_getInstanceMethod, r165, r164);
    if (!r166) goto label_0x1a5734;
    r167 = DY_SDK_CALL(method_getNumberOfArguments, r166, r164);
    if (r167 != 5) goto label_0x1a5734;
    r168 = objc_msgSend(v0, r164, r163);
    if (!0) goto label_0x1a5748;
    r169 = [0 localizedDescription];
    r170 = [NSString stringWithFormat:@"TIMXConv1:%@"];
    goto label_0x1a57a8;

label_0x1a572c: ;
    goto label_0x1a5978;

label_0x1a5734: ;
    goto label_0x1a57b0;

label_0x1a573c: ;
    goto label_0x1a58e8;
    r171 = hook_or_fn_0x1a6858(r168);
    if (!r171) goto label_0x1a57a4;
    r172 = [(id)v0 class];
    r173 = DY_SDK_CALL(NSStringFromClass, r172);
    r174 = [NSString stringWithFormat:@"%@.sendMessage:isSaveDB:error:(%@)"];
    goto label_0x1a58cc;

label_0x1a57a4: ;

label_0x1a57b0: ;
    r175 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:error:");
    r176 = [(id)v0 class];
    r177 = DY_SDK_CALL(class_getInstanceMethod, r176, r175);
    if (!r177) goto label_0x1a58e4;
    r178 = DY_SDK_CALL(method_getNumberOfArguments, r177, r175);
    if (r178 != 4) goto label_0x1a58e4;
    r179 = DY_SDK_CALL(method_getArgumentType, r177, 3, (v29 - 0xf0), 16);
    if (w8 != 0x5e) goto label_0x1a58e4;
    r180 = objc_msgSend(v0, r175, r163);
    if (!0) goto label_0x1a5878;
    r181 = [0 localizedDescription];
    r182 = [NSString stringWithFormat:@"TIMXConv2:%@"];
    goto label_0x1a58d8;
    r183 = hook_or_fn_0x1a6858(r180, r175, @"TIMXConv2:%@", &local_0x630);
    if (!r183) goto label_0x1a58d4;
    r184 = [(id)v0 class];
    r185 = DY_SDK_CALL(NSStringFromClass, r184, r175, @"TIMXConv2:%@", &local_0x630);
    r186 = [NSString stringWithFormat:@"%@.sendMessage:error:(%@)"];

label_0x1a58cc: ;
    goto label_0x1a58ec;

label_0x1a58d4: ;

label_0x1a58e4: ;

label_0x1a58e8: ;
    if (!0) goto label_0x1a5968;
    r187 = [(id)arg0 nickname];
    r188 = [NSString stringWithFormat:@"✅ %@ -> %@"];
    r189 = hook_or_fn_0x1a6a00(r188, @"✅ %@ -> %@");
    r190 = (arg2[0x10])(arg2, 1, 0);
    goto label_0x1a615c;

label_0x1a5968: ;
    if (!r188) goto label_0x1a5978;
    r191 = [(id)r162 addObject:r188];
    goto label_0x1a597c;

label_0x1a5978: ;

label_0x1a597c: ;
    if (*0x88d4f8) goto label_0x1a59d0;
    if (!r57) goto label_0x1a59d0;
    r192 = DY_SDK_CALL(NSSelectorFromString, @"instanceWithRootObject:");
    if (!DY_SDK_CALL(NSClassFromString, @"TIMXMessageSender")) goto label_0x1a5b54;
    r193 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"TIMXMessageSender"), r192);
    if (!(r193 & 1)) goto label_0x1a5b54;
    r194 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"TIMXMessageSender"), r192, r57);

label_0x1a59d0: ;
    if (!v0) goto label_0x1a5b54;
    r195 = hook_or_fn_0x1a66ec(((r56 == 0) ? @"🔥" : arg1), r55);
    r196 = DY_SDK_CALL(NSSelectorFromString, @"sendMessageWithTemplate_refactor:error:", r55);
    if (!r195) goto label_0x1a5b28;
    r197 = DY_SDK_CALL(objc_opt_respondsToSelector, v0, r196);
    if (!(r197 & 1)) goto label_0x1a5b28;
    r198 = objc_msgSend(v0, r196, r195);
    if (0) goto label_0x1a5abc;
    r199 = hook_or_fn_0x1a6858(r198, r196, r195, &local_0x1e8);
    if (!r199) goto label_0x1a5abc;
    r200 = [NSString stringWithFormat:@"TIMXMessageSender.sendMessageWithTemplate_refactor:(%@)"];
    r201 = [(id)arg0 nickname];
    r202 = [NSString stringWithFormat:@"✅ %@ -> %@"];
    r203 = hook_or_fn_0x1a6a00(r202, r196, @"✅ %@ -> %@", &local_0x1e8);
    return (arg2[0x10])(arg2, 1, r200, &local_0x1e8);
    goto label_0x1a6150;
    r204 = [(id)r200 localizedDescription];
    r205 = [NSString stringWithFormat:@"TIMXSender(res=%@,err=%@)"];
    r206 = [(id)r162 addObject:r205];
    goto label_0x1a5b58;
    goto label_0x1a6240;
    if (1 != 1) goto label_0x1a61b8;
    r207 = DY_SDK_CALL(objc_begin_catch, r195, 1, r205, &local_0x1e8);
    r208 = DY_SDK_CALL(objc_end_catch, r207, 1, r205, &local_0x1e8);

label_0x1a5b54: ;
    if (*0x88d500) goto label_0x1a5b90;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSendMessageController")) goto label_0x1a5b90;
    r209 = hook_or_fn_0x1a6560(DY_SDK_CALL(NSClassFromString, @"AWEIMSendMessageController"));
    goto label_0x1a5b98;
    if (!*0x88d500) goto label_0x1a5d90;
    if (!0) goto label_0x1a5d90;
    if (!v0) goto label_0x1a5cac;
    r210 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:conversation:forwardMessage:mentionUsers:");
    r211 = [*0x88d500 class];
    r212 = DY_SDK_CALL(class_getInstanceMethod, r211, r210);
    if (!r212) goto label_0x1a5cac;
    r213 = DY_SDK_CALL(method_getNumberOfArguments, r212, r210);
    if (r213 != 6) goto label_0x1a5cac;
    r214 = objc_msgSend(*0x88d500, r210, 0);
    r215 = hook_or_fn_0x1a6858(r214, r210, 0, v0);
    if (!r215) goto label_0x1a5c7c;
    r216 = [NSString stringWithFormat:@"AWEIMSendMessageController.sendMessage:conv:(%@)"];
    r217 = [(id)arg0 nickname];
    r218 = [NSString stringWithFormat:@"✅ %@ -> %@"];
    r219 = hook_or_fn_0x1a6a00(r218, r210, @"✅ %@ -> %@", v0);
    return (arg2[0x10])(arg2, 1, r216, v0);
    goto label_0x1a6150;

label_0x1a5c7c: ;
    r220 = [(id)v0 stringWithFormat:@"CtrlFull(res=%@)"];
    r221 = [(id)r162 addObject:r220];
    r222 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:", r220);
    r223 = [*0x88d500 class];
    r224 = DY_SDK_CALL(class_getInstanceMethod, r223, r222, r220);
    if (!r224) goto label_0x1a5d90;
    r225 = DY_SDK_CALL(method_getNumberOfArguments, r224, r222, r220);
    if (r225 != 3) goto label_0x1a5d90;
    r226 = objc_msgSend(*0x88d500, r222, 0);
    r227 = hook_or_fn_0x1a6858(r226, r222, 0);
    if (!r227) goto label_0x1a5d60;
    r228 = [NSString stringWithFormat:@"AWEIMSendMessageController.sendMessage:(%@)"];
    r229 = [(id)arg0 nickname];
    r230 = [NSString stringWithFormat:@"✅ %@ -> %@"];
    r231 = hook_or_fn_0x1a6a00(r230, r222, @"✅ %@ -> %@");
    return (arg2[0x10])(arg2, 1, r228);
    goto label_0x1a6150;

label_0x1a5d60: ;
    r232 = [(id)v0 stringWithFormat:@"CtrlSimple(res=%@)"];
    r233 = [(id)r162 addObject:r232];

label_0x1a5d90: ;
    if ((DY_SDK_CALL(NSClassFromString, @"IESIMSendMessageModel") != 0) != 1) goto label_0x1a60fc;
    r234 = [[DY_SDK_CALL(NSClassFromString, @"IESIMSendMessageModel") alloc] init];
    if (!r234) goto label_0x1a60fc;
    r235 = hook_or_fn_0x1a6620(r234, @"originSendMessage", 0);
    r236 = hook_or_fn_0x1a6620(r234, @"message", 0);
    r237 = hook_or_fn_0x1a6620(r234, @"conversationID", r55);
    r238 = hook_or_fn_0x1a6620(r234, @"scene", @"AutoMessage");
    r239 = [@[@"AWEIMSendMessageController", @"IESIMSendMessageService", @"IESIMMessageSender", @"AWEIMMessageSender"] countByEnumeratingWithState:&local_0x140 objects:&local_0x3b0 count:16];
    if (!r239) goto label_0x1a60f8;

label_0x1a5ec8: ;

label_0x1a5ecc: ;
    if ((*v8) == (*(DY_SDK_CALL(NSClassFromString, @"IESIMSendMessageModel") != 0))) goto label_0x1a5ee4;
    r240 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEIMSendMessageController", @"IESIMSendMessageService", @"IESIMMessageSender", @"AWEIMMessageSender"]);

label_0x1a5ee4: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1a60b0;
    r241 = [v8[0] isEqualToString:@"AWEIMSendMessageController"];
    if (!r241) goto label_0x1a5f30;
    if (!*0x88d500) goto label_0x1a5f30;
    goto label_0x1a5f4c;

label_0x1a5f30: ;
    r242 = hook_or_fn_0x1a6560(*0x88d500);
    if (!r241) goto label_0x1a5f50;

label_0x1a5f50: ;
    r243 = DY_SDK_CALL(NSSelectorFromString, @"asyncSendMessage:completion:");
    if (!r242) goto label_0x1a60ac;
    r244 = [(id)r242 class];
    r245 = DY_SDK_CALL(class_getInstanceMethod, r244, r243);
    if (!r245) goto label_0x1a60ac;
    r246 = DY_SDK_CALL(method_getNumberOfArguments, r245, r243);
    if (r246 != 4) goto label_0x1a60ac;
    r247 = objc_msgSend(r242, r243, r234);
    r248 = DY_SDK_CALL(dispatch_time, 0, 0xd09dc300, r234, &local_0xf0);
    r249 = DY_SDK_CALL(dispatch_after, r248, dispatch_main_q, &local_0xb0, &local_0xf0);
    r250 = __Block_object_dispose((v29 - 0xf0), 8, &local_0xb0, &local_0xf0);
    if (!(0 & 1)) goto label_0x1a61a4;
    if ((0 + 1) < r239) goto label_0x1a5ecc;
    goto label_0x1a60dc;
    if (8 != 1) goto label_0x1a61b4;
    r251 = DY_SDK_CALL(objc_begin_catch, r242, 8, &local_0xb0, &local_0xf0);
    r252 = DY_SDK_CALL(objc_end_catch, r251, 8, &local_0xb0, &local_0xf0);
    goto label_0x1a6080;

label_0x1a60dc: ;
    r253 = [@[@"AWEIMSendMessageController", @"IESIMSendMessageService", @"IESIMMessageSender", @"AWEIMMessageSender"] countByEnumeratingWithState:&local_0x140 objects:&local_0x3b0 count:16];
    if (r253) goto label_0x1a5ec8;

label_0x1a60fc: ;
    r254 = (&local_0x180[0x10])(&local_0x180);
    if ((*stack_chk_guard) != &local_0x180[0x10]) goto label_0x1a61b0;
    return arg0;
    goto label_0x1a6108;

label_0x1a61b0: ;
    r255 = __Block_object_dispose((v29 - 0xf0), 8);

label_0x1a61b8: ;
    r256 = __Unwind_Resume(r242);
    goto label_0x1a61e0;
    if (w1 != 1) goto label_0x1a61b8;
    r257 = DY_SDK_CALL(objc_begin_catch, r256);
    r258 = DY_SDK_CALL(objc_end_catch, r257);
    goto label_0x1a58dc;
    if (w1 != 1) goto label_0x1a61b8;
    r259 = DY_SDK_CALL(objc_begin_catch, r258);
    r260 = DY_SDK_CALL(objc_end_catch, r259);
    goto label_0x1a5cac;
    goto label_0x1a6200;
    if (w1 != 1) goto label_0x1a61b8;
    r261 = DY_SDK_CALL(objc_begin_catch, r260);
    r262 = DY_SDK_CALL(objc_end_catch, r261);
    goto label_0x1a5d90;
    if (w1 != 1) goto label_0x1a61b8;
    r263 = DY_SDK_CALL(objc_begin_catch, r262);
    r264 = DY_SDK_CALL(objc_end_catch, r263);
    goto label_0x1a60fc;

label_0x1a6240: ;
    if (w1 != 1) goto label_0x1a61b8;
    r265 = DY_SDK_CALL(objc_begin_catch, r264);
    r266 = DY_SDK_CALL(objc_end_catch, r265);
    goto label_0x1a5b24;
    if (w1 != 1) goto label_0x1a61b8;
    r267 = DY_SDK_CALL(objc_begin_catch, r266);
    r268 = DY_SDK_CALL(objc_end_catch, r267);
    goto label_0x1a57ac;
    if (w1 != 1) goto label_0x1a61b8;
    r269 = DY_SDK_CALL(objc_begin_catch, r268);
    r270 = DY_SDK_CALL(objc_end_catch, r269);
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [NSMutableArray array];
    r6 = [self setFriends:r5];
    r7 = [self setFilteredFriends:NSArray0__struct];
    r8 = [NSMutableDictionary dictionary];
    r9 = [self setFriendByUID:r8];
    r10 = [NSMutableSet set];
    r11 = [self setSelectedUIDs:r10];
    r12 = [[NSCache alloc] init];
    r13 = [self setAvatarCache:r12];
    r14 = [self avatarCache];
    r15 = [(id)r14 setCountLimit:300];
    r16 = hook_or_fn_0x1a2440(r14, @selector(viewDidLoad), 300);
    r17 = hook_or_fn_0x1a89bc(r16, @selector(viewDidLoad), 300);
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r18) goto label_0x19ce7c;

label_0x19cddc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x19cdec;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = [self selectedUIDs];
    r21 = [(*v8)[0] uid];
    r22 = [(id)r20 addObject:r21];
    r23 = [self friendByUID];
    r24 = [(*v8)[0] uid];
    r25 = [(id)r23 setObject:(*v8)[0] forKeyedSubscript:r24];
    r26 = [self friends];
    r27 = [(id)r26 addObject:(*v8)[0]];
    if ((0 + 1) < r18) goto label_0x19cde0;
    r28 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r28) goto label_0x19cddc;

label_0x19ce7c: ;
    r29 = [self buildUI];
    r30 = [self rebuildFilteredList];
    r31 = [self refreshBottomBar];
    r32 = [self startScanMutualFriends];
    if ((*stack_chk_guard) != v8) goto label_0x19ceac;
    return;

label_0x19ceac: ;

label_0x19cde0: ;
label_0x19cdec: ;
    return;
}

// [0x19ceb0..0x19cefc]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x19cefc..0x19cf40]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self setCancelRequested:1];
    r3 = [self persistSelection];
    return;
}

// [0x19cf40..0x19d140]
- (id)makeTopBarCircleIconButton:(id)makeTopBarCircleIconButton action:(SEL)action accessibility:(id)accessibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [UIButton buttonWithType:1];
    r2 = [(id)r1 setTranslatesAutoresizingMaskIntoConstraints:0];
    r3 = [DAITheme cardBg];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [DAITheme primaryText];
    r6 = [(id)r1 setTintColor:r5];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setCornerRadius:18];
    r9 = [(id)r1 layer];
    r10 = [(id)r9 setBorderWidth:0.6];
    r11 = [DAITheme cardBorder];
    r12 = [(id)r11 CGColor];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setBorderColor:r12];
    r15 = [(id)r1 setAccessibilityLabel:accessibility];
    r16 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:action];
    r17 = [UIImage systemImageNamed:makeTopBarCircleIconButton withConfiguration:r16];
    r18 = [(id)r1 setImage:r17 forState:0];
    r19 = [(id)r1 addTarget:self action:action forControlEvents:64];
    r20 = [(id)r1 widthAnchor];
    r21 = [(id)r20 constraintEqualToConstant:self];
    r22 = [(id)r1 heightAnchor];
    r23 = [(id)r22 constraintEqualToConstant:self];
    r24 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r25 = [NSLayoutConstraint activateConstraints:r24];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x19d13c;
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
    r1 = [self makeTopBarCircleIconButton:@"arrow.clockwise" action:@selector(startScanMutualFriends) accessibility:@"重新扫描"];
    r2 = [self makeTopBarCircleIconButton:@"plus" action:@selector(promptAddFriendManually) accessibility:@"手动添加"];
    r3 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r4 = [DAITheme buildDYinsTopBarForViewController:self title:@"发送对象" rightButtons:r3];
    r5 = [self view];
    r6 = [(id)r5 addSubview:r4];
    r7 = [[UIView alloc] init];
    r8 = [(id)r7 setTranslatesAutoresizingMaskIntoConstraints:0];
    r9 = [DAITheme cardBg];
    r10 = [(id)r7 setBackgroundColor:r9];
    r11 = [(id)r7 layer];
    r12 = [(id)r11 setCornerRadius:21];
    r13 = [(id)r7 layer];
    r14 = [(id)r13 setCornerCurve:(*kCACornerCurveContinuous)];
    r15 = [(id)r7 layer];
    r16 = [(id)r15 setBorderWidth:0.6];
    r17 = [DAITheme cardBorder];
    r18 = [(id)r17 CGColor];
    r19 = [(id)r7 layer];
    r20 = [(id)r19 setBorderColor:r18];
    r21 = [UIColor blackColor];
    r22 = [(id)r21 CGColor];
    r23 = [(id)r7 layer];
    r24 = [(id)r23 setShadowColor:r22];
    r25 = [(id)r7 layer];
    r26 = [(id)r25 setShadowOpacity:r22];
    r27 = [(id)r7 layer];
    r28 = [(id)r27 setShadowRadius:r22];
    r29 = [(id)r7 layer];
    r30 = [(id)r29 setShadowOffset:r22];
    r31 = [self view];
    r32 = [(id)r31 addSubview:r7];
    r33 = [self setSearchCardView:r7];
    r34 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@"发送对象"];
    r35 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r34];
    r36 = [[UIImageView alloc] initWithImage:r35];
    r37 = [(id)r36 setTranslatesAutoresizingMaskIntoConstraints:0];
    r38 = [DAITheme secondaryText];
    r39 = [(id)r36 setTintColor:r38];
    r40 = [(id)r36 setContentMode:1];
    r41 = [(id)r7 addSubview:r36];
    r42 = [[UITextField alloc] init];
    r43 = [(id)r42 setTranslatesAutoresizingMaskIntoConstraints:0];
    r44 = [(id)r42 setDelegate:self];
    r45 = [UIFont systemFontOfSize:self weight:r34];
    r46 = [(id)r42 setFont:r45];
    r47 = [DAITheme primaryText];
    r48 = [(id)r42 setTextColor:r47];
    r49 = [DAITheme primaryText];
    r50 = [(id)r42 setTintColor:r49];
    r51 = [(id)r42 setReturnKeyType:6];
    r52 = [DAITheme secondaryText];
    r53 = [(id)r52 colorWithAlphaComponent:6];
    r54 = [UIFont systemFontOfSize:6 weight:r34];
    r55 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xa0) count:2];
    r56 = [[NSAttributedString alloc] initWithString:@"搜索昵称、备注或抖音号" attributes:r55];
    r57 = [(id)r42 setAttributedPlaceholder:r56];
    r58 = [(id)r42 addTarget:self action:@selector(handleSearchTextChanged) forControlEvents:0x20000];
    r59 = [(id)r7 addSubview:r42];
    r60 = [self setSearchField:r42];
    r61 = [UIButton buttonWithType:1];
    r62 = [(id)r61 setTranslatesAutoresizingMaskIntoConstraints:0];
    r63 = [UIImage systemImageNamed:@"xmark.circle.fill" withConfiguration:r34];
    r64 = [(id)r61 setImage:r63 forState:0];
    r65 = [DAITheme secondaryText];
    r66 = [(id)r65 colorWithAlphaComponent:r63];
    r67 = [(id)r61 setTintColor:r66];
    r68 = [(id)r61 setHidden:1];
    r69 = [(id)r61 addTarget:self action:@selector(handleSearchClearTap) forControlEvents:64];
    r70 = [(id)r7 addSubview:r61];
    r71 = [self setSearchClearBtn:r61];
    r72 = [[UIView alloc] init];
    r73 = [(id)r72 setTranslatesAutoresizingMaskIntoConstraints:0];
    r74 = [self view];
    r75 = [(id)r74 addSubview:r72];
    r76 = [[UIView alloc] init];
    r77 = [self setStatusDot:r76];
    r78 = [self statusDot];
    r79 = [(id)r78 setTranslatesAutoresizingMaskIntoConstraints:0];
    r80 = [DAITheme secondaryText];
    r81 = [self statusDot];
    r82 = [(id)r81 setBackgroundColor:r80];
    r83 = [self statusDot];
    r84 = [(id)r83 layer];
    r85 = [(id)r84 setCornerRadius:3.5];
    r86 = [self statusDot];
    r87 = [(id)r72 addSubview:r86];
    r88 = [[UILabel alloc] init];
    r89 = [self setStatusLabel:r88];
    r90 = [self statusLabel];
    r91 = [(id)r90 setTranslatesAutoresizingMaskIntoConstraints:0];
    r92 = [UIFont systemFontOfSize:0 weight:@selector(handleSearchClearTap)];
    r93 = [self statusLabel];
    r94 = [(id)r93 setFont:r92];
    r95 = [DAITheme secondaryText];
    r96 = [self statusLabel];
    r97 = [(id)r96 setTextColor:r95];
    r98 = [self statusLabel];
    r99 = [(id)r98 setLineBreakMode:4];
    r100 = [self statusLabel];
    r101 = [(id)r100 setText:@"正在扫描互关好友…"];
    r102 = [self statusLabel];
    r103 = [(id)r72 addSubview:r102];
    r104 = [UIButton buttonWithType:1];
    r105 = [self setSelectAllButton:r104];
    r106 = [self selectAllButton];
    r107 = [(id)r106 setTranslatesAutoresizingMaskIntoConstraints:0];
    r108 = [self selectAllButton];
    r109 = [(id)r108 setTag:0x251d];
    r110 = [DAITheme monoSoftBg];
    r111 = [self selectAllButton];
    r112 = [(id)r111 setBackgroundColor:r110];
    r113 = [self selectAllButton];
    r114 = [(id)r113 setTitle:@"全选" forState:0];
    r115 = [self selectAllButton];
    r116 = [DAITheme primaryText];
    r117 = [(id)r115 setTitleColor:r116 forState:0];
    r118 = [UIFont systemFontOfSize:r116 weight:0];
    r119 = [self selectAllButton];
    r120 = [(id)r119 titleLabel];
    r121 = [(id)r120 setFont:r118];
    r122 = [self selectAllButton];
    r123 = [(id)r122 layer];
    r124 = [(id)r123 setCornerRadius:13];
    r125 = [self selectAllButton];
    r126 = [(id)r125 layer];
    r127 = [(id)r126 setCornerCurve:(*kCACornerCurveContinuous)];
    r128 = [self selectAllButton];
    r129 = [(id)r128 setContentEdgeInsets:(*kCACornerCurveContinuous)];
    r130 = [self selectAllButton];
    r131 = [(id)r130 addTarget:self action:@selector(toggleSelectAll) forControlEvents:64];
    r132 = [self selectAllButton];
    r133 = [(id)r72 addSubview:r132];
    r134 = [[UITableView alloc] initWithFrame:1 style:@selector(toggleSelectAll)];
    r135 = [self setTableView:r134];
    r136 = [self tableView];
    r137 = [(id)r136 setTranslatesAutoresizingMaskIntoConstraints:0];
    r138 = [UIColor clearColor];
    r139 = [self tableView];
    r140 = [(id)r139 setBackgroundColor:r138];
    r141 = [self tableView];
    r142 = [(id)r141 setSeparatorStyle:0];
    r143 = [self tableView];
    r144 = [(id)r143 setShowsVerticalScrollIndicator:0];
    r145 = [self tableView];
    r146 = [(id)r145 setDataSource:self];
    r147 = [self tableView];
    r148 = [(id)r147 setDelegate:self];
    r149 = [self tableView];
    r150 = [(id)r149 setRowHeight:self];
    r151 = [self tableView];
    r152 = [(id)r151 setContentInset:self];
    r153 = [self tableView];
    r154 = [(id)r153 setKeyboardDismissMode:1];
    r155 = hook_or_fn_0x038560(r153, 15, 0, 0);
    if (!r155) goto label_0x19db20;
    r156 = [self tableView];
    r157 = [(id)r156 setSectionHeaderTopPadding:0];

label_0x19db20: ;
    r158 = [self tableView];
    r159 = [DAISparkFriendRowCell class];
    r160 = [(id)r158 registerClass:r159 forCellReuseIdentifier:@"spark_friend_row"];
    r161 = [self view];
    r162 = [self tableView];
    r163 = [(id)r161 addSubview:r162];
    r164 = [UIBlurEffect effectWithStyle:10];
    r165 = [[UIVisualEffectView alloc] initWithEffect:r164];
    r166 = [(id)r165 setTranslatesAutoresizingMaskIntoConstraints:0];
    r167 = [self view];
    r168 = [(id)r167 addSubview:r165];
    r169 = [[UIView alloc] init];
    r170 = [(id)r169 setTranslatesAutoresizingMaskIntoConstraints:0];
    r171 = [DAITheme separatorColor];
    r172 = [(id)r169 setBackgroundColor:r171];
    r173 = [(id)r165 contentView];
    r174 = [(id)r173 addSubview:r169];
    r175 = [[UILabel alloc] init];
    r176 = [self setSelectedCountLabel:r175];
    r177 = [self selectedCountLabel];
    r178 = [(id)r177 setTranslatesAutoresizingMaskIntoConstraints:0];
    r179 = [(id)r165 contentView];
    r180 = [self selectedCountLabel];
    r181 = [(id)r179 addSubview:r180];
    r182 = [UIButton buttonWithType:1];
    r183 = [self setTestSendButton:r182];
    r184 = [self testSendButton];
    r185 = [(id)r184 setTranslatesAutoresizingMaskIntoConstraints:0];
    r186 = [self testSendButton];
    r187 = [(id)r186 setTitle:@"测试发送" forState:0];
    r188 = [UIFont systemFontOfSize:@"测试发送" weight:0];
    r189 = [self testSendButton];
    r190 = [(id)r189 titleLabel];
    r191 = [(id)r190 setFont:r188];
    r192 = [self testSendButton];
    r193 = [(id)r192 layer];
    r194 = [(id)r193 setCornerRadius:20];
    r195 = [self testSendButton];
    r196 = [(id)r195 layer];
    r197 = [(id)r196 setCornerCurve:(*kCACornerCurveContinuous)];
    r198 = [self testSendButton];
    r199 = [(id)r198 addTarget:self action:@selector(testSendTapped) forControlEvents:64];
    r200 = [(id)r165 contentView];
    r201 = [self testSendButton];
    r202 = [(id)r200 addSubview:r201];
    r203 = [(id)r4 topAnchor];
    r204 = [self view];
    r205 = [(id)r204 topAnchor];
    r206 = [(id)r203 constraintEqualToAnchor:r205];
    r207 = [(id)r4 leadingAnchor];
    r208 = [self view];
    r209 = [(id)r208 leadingAnchor];
    r210 = [(id)r207 constraintEqualToAnchor:r209];
    r211 = [(id)r4 trailingAnchor];
    r212 = [self view];
    r213 = [(id)r212 trailingAnchor];
    r214 = [(id)r211 constraintEqualToAnchor:r213];
    r215 = [(id)r4 bottomAnchor];
    r216 = [self view];
    r217 = [(id)r216 safeAreaLayoutGuide];
    r218 = [(id)r217 topAnchor];
    r219 = [(id)r215 constraintEqualToAnchor:r218 constant:@selector(testSendTapped)];
    r220 = [(id)r7 topAnchor];
    r221 = [(id)r4 bottomAnchor];
    r222 = [(id)r220 constraintEqualToAnchor:r221 constant:@selector(testSendTapped)];
    r223 = [(id)r7 leadingAnchor];
    r224 = [self view];
    r225 = [(id)r224 leadingAnchor];
    r226 = [(id)r223 constraintEqualToAnchor:r225 constant:@selector(testSendTapped)];
    r227 = [(id)r7 trailingAnchor];
    r228 = [self view];
    r229 = [(id)r228 trailingAnchor];
    r230 = [(id)r227 constraintEqualToAnchor:r229 constant:@selector(testSendTapped)];
    r231 = [(id)r7 heightAnchor];
    r232 = [(id)r231 constraintEqualToConstant:r229];
    r233 = [(id)r36 leadingAnchor];
    r234 = [(id)r7 leadingAnchor];
    r235 = [(id)r233 constraintEqualToAnchor:r234 constant:@selector(testSendTapped)];
    r236 = [(id)r36 centerYAnchor];
    r237 = [(id)r7 centerYAnchor];
    r238 = [(id)r236 constraintEqualToAnchor:r237];
    r239 = [(id)r36 widthAnchor];
    r240 = [(id)r239 constraintEqualToConstant:r237];
    r241 = [(id)r36 heightAnchor];
    r242 = [(id)r241 constraintEqualToConstant:r237];
    r243 = [(id)r42 leadingAnchor];
    r244 = [(id)r36 trailingAnchor];
    r245 = [(id)r243 constraintEqualToAnchor:r244 constant:@selector(testSendTapped)];
    r246 = [(id)r42 trailingAnchor];
    r247 = [(id)r61 leadingAnchor];
    r248 = [(id)r246 constraintEqualToAnchor:r247 constant:@selector(testSendTapped)];
    r249 = [(id)r42 topAnchor];
    r250 = [(id)r7 topAnchor];
    r251 = [(id)r249 constraintEqualToAnchor:r250];
    r252 = [(id)r42 bottomAnchor];
    r253 = [(id)r7 bottomAnchor];
    r254 = [(id)r252 constraintEqualToAnchor:r253];
    r255 = [(id)r61 trailingAnchor];
    r256 = [(id)r7 trailingAnchor];
    r257 = [(id)r255 constraintEqualToAnchor:r256 constant:@selector(testSendTapped)];
    r258 = [(id)r61 centerYAnchor];
    r259 = [(id)r7 centerYAnchor];
    r260 = [(id)r258 constraintEqualToAnchor:r259];
    r261 = [(id)r61 widthAnchor];
    r262 = [(id)r261 constraintEqualToConstant:r259];
    r263 = [(id)r61 heightAnchor];
    r264 = [(id)r263 constraintEqualToConstant:r259];
    r265 = [(id)r72 topAnchor];
    r266 = [(id)r7 bottomAnchor];
    r267 = [(id)r265 constraintEqualToAnchor:r266 constant:@selector(testSendTapped)];
    r268 = [(id)r72 leadingAnchor];
    r269 = [self view];
    r270 = [(id)r269 leadingAnchor];
    r271 = [(id)r268 constraintEqualToAnchor:r270 constant:@selector(testSendTapped)];
    r272 = [(id)r72 trailingAnchor];
    r273 = [self view];
    r274 = [(id)r273 trailingAnchor];
    r275 = [(id)r272 constraintEqualToAnchor:r274 constant:@selector(testSendTapped)];
    r276 = [(id)r72 heightAnchor];
    r277 = [(id)r276 constraintEqualToConstant:r274];
    r278 = [self statusDot];
    r279 = [(id)r278 leadingAnchor];
    r280 = [(id)r72 leadingAnchor];
    r281 = [(id)r279 constraintEqualToAnchor:r280 constant:@selector(testSendTapped)];
    r282 = [self statusDot];
    r283 = [(id)r282 centerYAnchor];
    r284 = [(id)r72 centerYAnchor];
    r285 = [(id)r283 constraintEqualToAnchor:r284];
    r286 = [self statusDot];
    r287 = [(id)r286 widthAnchor];
    r288 = [(id)r287 constraintEqualToConstant:r284];
    r289 = [self statusDot];
    r290 = [(id)r289 heightAnchor];
    r291 = [(id)r290 constraintEqualToConstant:r284];
    r292 = [self statusLabel];
    r293 = [(id)r292 leadingAnchor];
    r294 = [self statusDot];
    r295 = [(id)r294 trailingAnchor];
    r296 = [(id)r293 constraintEqualToAnchor:r295 constant:@selector(testSendTapped)];
    r297 = [self statusLabel];
    r298 = [(id)r297 centerYAnchor];
    r299 = [(id)r72 centerYAnchor];
    r300 = [(id)r298 constraintEqualToAnchor:r299];
    r301 = [self statusLabel];
    r302 = [(id)r301 trailingAnchor];
    r303 = [self selectAllButton];
    r304 = [(id)r303 leadingAnchor];
    r305 = [(id)r302 constraintLessThanOrEqualToAnchor:r304 constant:@selector(testSendTapped)];
    r306 = [self selectAllButton];
    r307 = [(id)r306 trailingAnchor];
    r308 = [(id)r72 trailingAnchor];
    r309 = [(id)r307 constraintEqualToAnchor:r308];
    r310 = [self selectAllButton];
    r311 = [(id)r310 centerYAnchor];
    r312 = [(id)r72 centerYAnchor];
    r313 = [(id)r311 constraintEqualToAnchor:r312];
    r314 = [self selectAllButton];
    r315 = [(id)r314 heightAnchor];
    r316 = [(id)r315 constraintEqualToConstant:r312];
    r317 = [self tableView];
    r318 = [(id)r317 topAnchor];
    r319 = [(id)r72 bottomAnchor];
    r320 = [(id)r318 constraintEqualToAnchor:r319 constant:@selector(testSendTapped)];
    r321 = [self tableView];
    r322 = [(id)r321 leadingAnchor];
    r323 = [self view];
    r324 = [(id)r323 leadingAnchor];
    r325 = [(id)r322 constraintEqualToAnchor:r324];
    r326 = [self tableView];
    r327 = [(id)r326 trailingAnchor];
    r328 = [self view];
    r329 = [(id)r328 trailingAnchor];
    r330 = [(id)r327 constraintEqualToAnchor:r329];
    r331 = [self tableView];
    r332 = [(id)r331 bottomAnchor];
    r333 = [(id)r165 topAnchor];
    r334 = [(id)r332 constraintEqualToAnchor:r333];
    r335 = [(id)r165 leadingAnchor];
    r336 = [self view];
    r337 = [(id)r336 leadingAnchor];
    r338 = [(id)r335 constraintEqualToAnchor:r337];
    r339 = [(id)r165 trailingAnchor];
    r340 = [self view];
    r341 = [(id)r340 trailingAnchor];
    r342 = [(id)r339 constraintEqualToAnchor:r341];
    r343 = [(id)r165 bottomAnchor];
    r344 = [self view];
    r345 = [(id)r344 bottomAnchor];
    r346 = [(id)r343 constraintEqualToAnchor:r345];
    r347 = [(id)r169 topAnchor];
    r348 = [(id)r165 contentView];
    r349 = [(id)r348 topAnchor];
    r350 = [(id)r347 constraintEqualToAnchor:r349];
    r351 = [(id)r169 leadingAnchor];
    r352 = [(id)r165 contentView];
    r353 = [(id)r352 leadingAnchor];
    r354 = [(id)r351 constraintEqualToAnchor:r353];
    r355 = [(id)r169 trailingAnchor];
    r356 = [(id)r165 contentView];
    r357 = [(id)r356 trailingAnchor];
    r358 = [(id)r355 constraintEqualToAnchor:r357];
    r359 = [(id)r169 heightAnchor];
    r360 = UIScreen.mainScreen;
    r361 = [(id)r360 scale];
    r362 = [(id)r359 constraintEqualToConstant:r357];
    r363 = [self selectedCountLabel];
    r364 = [(id)r363 leadingAnchor];
    r365 = [(id)r165 contentView];
    r366 = [(id)r365 leadingAnchor];
    r367 = [(id)r364 constraintEqualToAnchor:r366 constant:@selector(testSendTapped)];
    r368 = [self selectedCountLabel];
    r369 = [(id)r368 centerYAnchor];
    r370 = [self testSendButton];
    r371 = [(id)r370 centerYAnchor];
    r372 = [(id)r369 constraintEqualToAnchor:r371];
    r373 = [self selectedCountLabel];
    r374 = [(id)r373 trailingAnchor];
    r375 = [self testSendButton];
    r376 = [(id)r375 leadingAnchor];
    r377 = [(id)r374 constraintLessThanOrEqualToAnchor:r376 constant:@selector(testSendTapped)];
    r378 = [self testSendButton];
    r379 = [(id)r378 topAnchor];
    r380 = [(id)r165 contentView];
    r381 = [(id)r380 topAnchor];
    r382 = [(id)r379 constraintEqualToAnchor:r381 constant:@selector(testSendTapped)];
    r383 = [self testSendButton];
    r384 = [(id)r383 trailingAnchor];
    r385 = [(id)r165 contentView];
    r386 = [(id)r385 trailingAnchor];
    r387 = [(id)r384 constraintEqualToAnchor:r386 constant:@selector(testSendTapped)];
    r388 = [self testSendButton];
    r389 = [(id)r388 bottomAnchor];
    r390 = [self view];
    r391 = [(id)r390 safeAreaLayoutGuide];
    r392 = [(id)r391 bottomAnchor];
    r393 = [(id)r389 constraintEqualToAnchor:r392 constant:@selector(testSendTapped)];
    r394 = [self testSendButton];
    r395 = [(id)r394 widthAnchor];
    r396 = [(id)r395 constraintEqualToConstant:r392];
    r397 = [self testSendButton];
    r398 = [(id)r397 heightAnchor];
    r399 = [(id)r398 constraintEqualToConstant:r392];
    r400 = [NSArray arrayWithObjects:&local_0x638 count:53];
    r401 = [NSLayoutConstraint activateConstraints:r400];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x19f334;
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
    r1 = [self searchField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [((r2 == 0) ? @"" : r2) stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 lowercaseString];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x19f578;
    r7 = [NSMutableArray array];
    r8 = [self friends];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r9) goto label_0x19f560;

label_0x19f418: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x19f42c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x19f42c: ;
    r11 = [v8[0] nickname];
    r12 = [(id)r11 lowercaseString];
    r13 = [(id)r12 containsString:r5];
    if ((r13 & 1)) goto label_0x19f4cc;
    r14 = [v8[0] remarkName];
    r15 = [(id)r14 lowercaseString];
    r16 = [(id)r15 containsString:r5];
    if ((r16 & 1)) goto label_0x19f4c0;
    r17 = [v8[0] uniqueId];
    r18 = [(id)r17 lowercaseString];
    r19 = [(id)r18 containsString:r5];
    if (!(r19 & 1)) goto label_0x19f4e4;
    r20 = [(id)r7 addObject:v8[0]];
    if ((0 + 1) < r9) goto label_0x19f420;
    goto label_0x19f550;

label_0x19f4e4: ;
    r21 = [v8[0] uid];
    r22 = [(id)r21 lowercaseString];
    r23 = [(id)r22 containsString:r5];
    if ((r23 & 1)) goto label_0x19f4d4;
    goto label_0x19f4d8;

label_0x19f550: ;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r24) goto label_0x19f418;
    r25 = [self setFilteredFriends:r7];
    goto label_0x19f59c;

label_0x19f578: ;
    r26 = [v8[0] friends];
    r27 = [(id)r26 copy];
    r28 = [v8[0] setFilteredFriends:r27];

label_0x19f59c: ;
    if ((*stack_chk_guard) != v8) goto label_0x19f5b4;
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
    r1 = [self searchField];
    r2 = [(id)r1 text];
    r3 = [(id)r2 length];
    r4 = [self searchClearBtn];
    r5 = [(id)r4 setHidden:(r3 == 0)];
    r6 = [self rebuildFilteredList];
    r7 = [self tableView];
    r8 = [(id)r7 reloadData];
    return;
}

// [0x19f638..0x19f6a4]
- (void)handleSearchClearTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self searchField];
    r2 = [(id)r1 setText:@""];
    r3 = [self searchClearBtn];
    r4 = [(id)r3 setHidden:1];
    r5 = [self rebuildFilteredList];
    r6 = [self tableView];
    r7 = [(id)r6 reloadData];
    return;
}

// [0x19f6a4..0x19f6bc]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x19f6bc..0x19f700]
- (void)textFieldDidBeginEditing:(id)textFieldDidBeginEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x19f700..0x19f744]
- (void)textFieldDidEndEditing:(id)textFieldDidEndEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x19f744..0x19f964] // Keys: dai_v104_spark_targets_by_uid
- (void)persistSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x1a2440(self, v30);
    r2 = [NSMutableArray array];
    r3 = [self friends];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r4) goto label_0x19f7f0;

label_0x19f7b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x19f7c0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x19f7c0: ;
    r6 = [v8[0] selected];
    if (!r6) goto label_0x19f7d8;
    r7 = [(id)r2 addObject:v8[0]];
    if ((0 + 1) < r4) goto label_0x19f7b4;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r8) goto label_0x19f7b0;
    r9 = [(id)r1 length];
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [(id)r10 dictionaryForKey:@"dai_v104_spark_targets_by_uid"];
    r12 = [(id)r11 mutableCopy];
    if (!r12) goto label_0x19f850;
    goto label_0x19f868;

label_0x19f850: ;
    r13 = [NSMutableDictionary dictionary];
    r14 = [NSMutableArray array];
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r15) goto label_0x19f908;

label_0x19f8a0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x19f8b0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x19f8b0: ;
    r17 = [v8[0] uid];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x19f8f0;
    r19 = [v8[0] toDictionary];
    r20 = [(id)r14 addObject:r19];
    if ((0 + 1) < r15) goto label_0x19f8a4;
    r21 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r21) goto label_0x19f8a0;
    r22 = [(id)r13 setObject:r14 forKeyedSubscript:@selector(iconOnlyMode)];
    r23 = [(id)r10 setObject:r13 forKey:@"dai_v104_spark_targets_by_uid"];
    r24 = [(id)r10 synchronize];
    if ((*stack_chk_guard) != v8) goto label_0x19f960;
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
    r1 = [self friends];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r2) goto label_0x19f9d4;

label_0x19f9a0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x19f9b0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] selected];
    if ((0 + 1) < r2) goto label_0x19f9a4;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r5) goto label_0x19f9a0;
    goto label_0x19f9d8;

label_0x19f9d4: ;
    r6 = [[NSMutableAttributedString alloc] init];
    r7 = [NSString stringWithFormat:@"已选 %ld "];
    r8 = [UIFont systemFontOfSize:@"已选 %ld " weight:v3];
    r9 = [DAITheme primaryText];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:&local_0x70 count:2];
    r11 = [[NSAttributedString alloc] initWithString:r7 attributes:r10];
    r12 = [(id)r6 appendAttributedString:r11];
    r13 = [self friends];
    r14 = [(id)r13 count];
    r15 = [NSString stringWithFormat:@"/ %lu 位互关"];
    r16 = [UIFont systemFontOfSize:@"/ %lu 位互关" weight:r10];
    r17 = [DAITheme secondaryText];
    r18 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x50 count:2];
    r19 = [[NSAttributedString alloc] initWithString:r15 attributes:r18];
    r20 = [(id)r6 appendAttributedString:r19];
    r21 = [self selectedCountLabel];
    r22 = [(id)r21 setAttributedText:r6];
    r23 = [self testSendButton];
    r24 = [(id)r23 setAlpha:1];
    if (0 < 1) goto label_0x19fba8;
    r25 = [DAITheme monoAccentBg];
    goto label_0x19fbb4;

label_0x19fba8: ;
    r26 = [(id)v0 monoSoftBg];
    r27 = [self testSendButton];
    r28 = [(id)r27 setBackgroundColor:r26];
    r29 = [self testSendButton];
    if (0 < 1) goto label_0x19fc00;
    r30 = [DAITheme monoAccentFg];
    goto label_0x19fc0c;

label_0x19fc00: ;
    r31 = [(id)v0 secondaryText];
    r32 = [(id)r29 setTitleColor:r31 forState:0];
    if (0 <= 0) goto label_0x19fc54;
    r33 = [self friends];
    r34 = [(id)r33 count];
    goto label_0x19fc60;

label_0x19fc54: ;
    r35 = [self selectAllButton];
    r36 = [(id)r35 setTitle:@"全选" forState:0];
    r37 = [self isScanning];
    if (!r37) goto label_0x19fca4;
    r38 = [DAITheme primaryText];
    goto label_0x19fcb0;

label_0x19fca4: ;
    r39 = [(id)v0 emeraldAccent];
    r40 = [self statusDot];
    r41 = [(id)r40 setBackgroundColor:r39];
    if ((*stack_chk_guard) != v8) goto label_0x19fce4;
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
    r1 = [self friends];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x19fe38;
    r3 = [self friends];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r4) goto label_0x19fd74;

label_0x19fd3c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x19fd4c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] selected];
    if (!r6) goto label_0x19fd70;
    if ((0 + 1) < r4) goto label_0x19fd40;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r7) goto label_0x19fd3c;
    goto label_0x19fd74;

label_0x19fd70: ;
    r8 = [self friends];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r9) goto label_0x19fe10;

label_0x19fd98: ;
    if ((*v8) == (*v8)) goto label_0x19fda8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [(*v8)[0] setSelected:1];
    r12 = [(*v8)[0] selected];
    r13 = [self selectedUIDs];
    r14 = [(*v8)[0] uid];
    if (!r12) goto label_0x19fdf0;
    r15 = [(id)r13 addObject:r14];
    goto label_0x19fdf4;

label_0x19fdf0: ;
    r16 = [(id)v0 removeObject:v2];
    if ((0 + 1) < r9) goto label_0x19fd9c;
    r17 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r17) goto label_0x19fd98;
    r18 = [self persistSelection];
    r19 = [self refreshBottomBar];
    r20 = [self tableView];
    r21 = [(id)r20 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x19fe48;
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
    r1 = [UIAlertController alertControllerWithTitle:@"手动添加发送对象" message:@"如果个别好友未出现在列表，可直接输入对方抖音号或数字 UID 添加并勾选：" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x1a87d8];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"查找并添加" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [self presentViewController:r1 animated:1 completion:0];
    return;
}

// [0x19ff20..0x1a0128]
- (void)lookupAndAddManualFriend:(id)lookupAndAddManualFriend {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x38, local_0x60, local_0x68, local_0x78;
    DYVal stack_chk_guard, v1, v30;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", v30, lookupAndAddManualFriend);
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x19ff98;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r1, lookupAndAddManualFriend);
    if (!(r2 & 1)) goto label_0x19ff98;
    r3 = [NSCharacterSet decimalDigitCharacterSet];
    r4 = [(id)r3 invertedSet];
    r5 = lookupAndAddManualFriend.length;
    if (r5 < 6) goto label_0x19ffc4;
    r6 = [lookupAndAddManualFriend rangeOfCharacterFromSet:r4];
    goto label_0x19ffc8;
    r7 = [DAITheme coralDanger];
    r8 = hook_or_fn_0x1a439c(@"未找到抖音网络服务，无法查询", r7, r4);
    goto label_0x1a00f4;

label_0x19ffc4: ;

label_0x19ffc8: ;
    *&local_0x60 = /* weak */ self;
    if (!0) goto label_0x1a00d8;
    r9 = [NSDictionary dictionaryWithObjects:&local_0x78 forKeys:&local_0x68 count:2];
    r10 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r1, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");
    goto label_0x1a00e4;
    if (r1 != 1) goto label_0x1a0114;
    r11 = DY_SDK_CALL(objc_begin_catch, r9, r1, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r9);
    r12 = DY_SDK_CALL(objc_end_catch, r11, r1, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r9);
    r13 = [self searchAndAddManualFriendByKeyword:lookupAndAddManualFriend applyBlock:&local_0x38];
    if ((*stack_chk_guard) != &hook_or_fn_0x1a85fc) goto label_0x1a0108;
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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", searchAndAddManualFriendByKeyword, applyBlock);
    r2 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x38 count:5];
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r1, @"https://aweme.snssdk.com/aweme/v1/discover/search/");
    if ((*stack_chk_guard) != &hook_or_fn_0x1a815c) goto label_0x1a0254;
    return;

label_0x1a0254: ;
    if (w1 != 1) goto label_0x1a02a8;
    r4 = DY_SDK_CALL(objc_begin_catch, v0);
    r5 = [DAITheme coralDanger];
    r6 = hook_or_fn_0x1a439c(@"查询异常，请稍后重试", r5);
    r7 = DY_SDK_CALL(objc_end_catch, r4, r5);
    goto label_0x1a0238;
    r8 = DY_SDK_CALL(objc_end_catch, r7, r5);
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
    r1 = [self persistSelection];
    r2 = [NSMutableArray array];
    r3 = [self friends];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:&local_0x88 count:16];
    if (!r4) goto label_0x1a0344;

label_0x1a0308: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1a0318;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x1a0318: ;
    r6 = [v8[0] selected];
    if (!r6) goto label_0x1a032c;
    r7 = [(id)r2 addObject:v8[0]];
    if ((0 + 1) < r4) goto label_0x1a030c;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:&local_0x88 count:16];
    if (r8) goto label_0x1a0308;
    r9 = [(id)r2 count];
    if (!r9) goto label_0x1a0380;
    if (g_data_0x88ba31 != 1) goto label_0x1a03a8;
    r10 = [DAITheme amberAccent];
    goto label_0x1a039c;
    r11 = [DAITheme amberAccent];

label_0x1a039c: ;
    r12 = hook_or_fn_0x1a439c(r11);
    goto label_0x1a0464;
    r13 = [DAIConfig shared];
    r14 = [(id)r13 autoSparkMessageText];
    r15 = [(id)r2 count];
    r16 = [NSString stringWithFormat:@"将立即向已勾选的 %lu 位互关好友各发送 1 条「%@」（测试发送不受今日次数和时段限制）。"];
    r17 = [DAITheme presentInsDialogFromViewController:self symbolName:@"flame" title:@"确认测试发送火花" message:r16 primaryButtonTitle:@"立即测试发送" secondaryButtonTitle:@"取消" onPrimary:&local_0x10 onSecondary:0x751610];
    if ((*stack_chk_guard) != &local_0x10) goto label_0x1a0488;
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
    r3 = [(id)r1 length];
    if (!r3) goto label_0x1a0548;
    r4 = [self scanGeneration];
    r5 = [self setScanGeneration:(r4 + 1)];
    r6 = [self scanGeneration];
    r7 = [self setIsScanning:1];
    r8 = [self setCancelRequested:0];
    r9 = [self setScannedFollowingTotal:0];
    r10 = [NSString stringWithFormat:@"正在全量扫描账号 %@ 的互关好友（IM 关系链 + 好友列表 + 完整关注分页）…"];
    r11 = [self statusLabel];
    r12 = [(id)r11 setText:r10];
    r13 = [self fetchIMSpotlightRelationMaxTime:0 pageIdx:1 gen:r6 myUID:r1 mySecUID:r2];
    goto label_0x1a056c;

label_0x1a0548: ;
    r14 = [self statusLabel];
    r15 = [(id)r14 setText:@"⚠️ 暂未获取到登录 ID，请先确认已登录抖音或切到「我」主页后重试"];
    return;

label_0x1a056c: ;
    return;
}

// [0x1a057c..0x1a0608]
- (void)finishMutualScanWithNote:(id)note {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self setIsScanning:0];
    r2 = [self friends];
    r3 = [(id)r2 sortUsingComparator:__global_block_0x1a42b8];
    r4 = [self statusLabel];
    r5 = [(id)r4 setText:note];
    r6 = [self rebuildFilteredList];
    r7 = [self refreshBottomBar];
    r8 = [self tableView];
    r9 = [(id)r8 reloadData];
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
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1a0890;
    r4 = hook_or_fn_0x1a2440(r3, @"userID", ingestUserObj, forceMutual);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x1a0674;
    r6 = [(id)r2 isEqualToString:r4];
    if ((r6 & 1)) goto label_0x1a0934;

label_0x1a0674: ;
    r7 = [self scannedFollowingTotal];
    r8 = [self setScannedFollowingTotal:(r7 + 1)];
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
    r22 = [self friendByUID];
    r23 = [(id)r22 objectForKeyedSubscript:r2];
    if (!r23) goto label_0x1a093c;
    r24 = [(id)r10 length];
    if (!r24) goto label_0x1a083c;
    r25 = [(id)r23 setSecUid:r10];
    r26 = [(id)r12 length];
    if (!r26) goto label_0x1a0854;
    r27 = [(id)r23 setNickname:r12];
    r28 = [(id)r15 length];
    if (!r28) goto label_0x1a0864;
    r29 = [(id)r23 setRemarkName:r15];
    r30 = [(id)r18 length];
    if (!r30) goto label_0x1a0874;
    r31 = [(id)r23 setUniqueId:r18];
    r32 = [(id)r21 length];
    if (!r32) goto label_0x1a0a00;
    r33 = [(id)r23 setAvatarURL:r21];
    goto label_0x1a0a00;

label_0x1a0888: ;
    goto label_0x1a0a20;

label_0x1a0890: ;
    goto label_0x1a0a1c;

label_0x1a0898: ;
    r34 = hook_or_fn_0x1a2a24(ingestUserObj, @"followStatus");
    r35 = [(id)r34 integerValue];
    r36 = hook_or_fn_0x1a2a24(ingestUserObj, @"followerStatus");
    r37 = [(id)r36 integerValue];
    r38 = hook_or_fn_0x1a2a24(ingestUserObj, @"closeFriendType");
    r39 = [(id)r38 integerValue];
    r40 = hook_or_fn_0x1a2a24(ingestUserObj, @"isFriend");
    r41 = [(id)r40 boolValue];
    if (r35 > 2) goto label_0x1a0688;
    if (r41) goto label_0x1a0688;

label_0x1a0934: ;
    goto label_0x1a0a18;
    r42 = [[DAISparkFriend alloc] init];
    r43 = [(id)r42 setUid:r2];
    r44 = [(id)r42 setSecUid:r10];
    r45 = [(id)r12 length];
    r46 = [(id)r42 setNickname:((r45 == 0) ? r2 : r12)];
    r47 = [(id)r42 setRemarkName:r15];
    r48 = [(id)r42 setUniqueId:r37];
    r49 = [(id)r42 setAvatarURL:r21];
    r50 = [(id)r15 selectedUIDs];
    r51 = [(id)r50 containsObject:r2];
    r52 = [(id)r42 setSelected:r51];
    r53 = [(id)r15 friendByUID];
    r54 = [(id)r53 setObject:r42 forKeyedSubscript:r2];
    r55 = [(id)r15 friends];
    r56 = [(id)r55 addObject:r42];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, ingestUserDict, r1, ingestUserDict, forceMutual);
    if (!(r2 & 1)) goto label_0x1a0c60;
    r3 = [ingestUserDict objectForKeyedSubscript:@"uid"];
    if (r3) goto label_0x1a0a90;
    r4 = [ingestUserDict objectForKeyedSubscript:@"user_id"];

label_0x1a0a90: ;
    r5 = hook_or_fn_0x1a2a8c(r4);
    if (r3) goto label_0x1a0aac;
    r6 = [(id)r5 length];
    if (!r6) goto label_0x1a0c68;
    r7 = hook_or_fn_0x1a2440(r6);
    r8 = [(id)r7 length];
    if (!r8) goto label_0x1a0ad4;
    r9 = [(id)r5 isEqualToString:r7];
    if ((r9 & 1)) goto label_0x1a0d0c;

label_0x1a0ad4: ;
    r10 = [self scannedFollowingTotal];
    r11 = [self setScannedFollowingTotal:(r10 + 1)];
    if (!(forceMutual & 1)) goto label_0x1a0c70;

label_0x1a0ae8: ;
    r12 = [ingestUserDict objectForKeyedSubscript:@"sec_uid"];
    if (r12) goto label_0x1a0b24;
    r13 = [ingestUserDict objectForKeyedSubscript:@"sec_user_id"];

label_0x1a0b24: ;
    r14 = hook_or_fn_0x1a2a8c(r13);
    if (r12) goto label_0x1a0b40;
    r15 = [ingestUserDict objectForKeyedSubscript:@"nickname"];
    r16 = hook_or_fn_0x1a2a8c(r15, @"nickname");
    r17 = [ingestUserDict objectForKeyedSubscript:@"remark_name"];
    if (r17) goto label_0x1a0ba8;
    r18 = [ingestUserDict objectForKeyedSubscript:@"alias"];

label_0x1a0ba8: ;
    r19 = hook_or_fn_0x1a2a8c(r18);
    if (r17) goto label_0x1a0bc4;
    r20 = [ingestUserDict objectForKeyedSubscript:@"unique_id"];
    r21 = hook_or_fn_0x1a2a8c(r20, @"unique_id");
    r22 = [(id)r21 length];
    if (r22) goto label_0x1a0c30;
    r23 = [ingestUserDict objectForKeyedSubscript:@"short_id"];
    r24 = hook_or_fn_0x1a2a8c(r23, @"short_id");

label_0x1a0c30: ;
    r25 = [ingestUserDict objectForKeyedSubscript:@"avatar_thumb"];
    if (!r25) goto label_0x1a0d14;
    goto label_0x1a0d60;

label_0x1a0c60: ;
    goto label_0x1a0ef4;

label_0x1a0c68: ;
    goto label_0x1a0ef0;

label_0x1a0c70: ;
    r26 = [ingestUserDict objectForKeyedSubscript:@"follow_status"];
    r27 = [(id)r26 integerValue];
    r28 = [ingestUserDict objectForKeyedSubscript:@"follower_status"];
    r29 = [(id)r28 integerValue];
    r30 = [ingestUserDict objectForKeyedSubscript:@"close_friend_type"];
    r31 = [(id)r30 integerValue];
    r32 = [ingestUserDict objectForKeyedSubscript:@"is_friend"];
    r33 = [(id)r32 boolValue];
    if (r27 > 2) goto label_0x1a0ae8;
    if (r33) goto label_0x1a0ae8;

label_0x1a0d0c: ;
    goto label_0x1a0eec;

label_0x1a0d14: ;
    r34 = [ingestUserDict objectForKeyedSubscript:@"avatar_medium"];
    if (!r34) goto label_0x1a0d40;
    goto label_0x1a0d60;

label_0x1a0d40: ;
    r35 = [ingestUserDict objectForKeyedSubscript:@"avatar_168x168"];

label_0x1a0d60: ;
    r36 = hook_or_fn_0x1a4084(r35);
    if (!1) goto label_0x1a0d7c;

label_0x1a0d7c: ;
    if (r33) goto label_0x1a0d84;
    r37 = [self friendByUID];
    r38 = [(id)r37 objectForKeyedSubscript:r5];
    if (!r38) goto label_0x1a0e18;
    r39 = [(id)r14 length];
    if (!r39) goto label_0x1a0dd0;
    r40 = [(id)r38 setSecUid:r14];
    r41 = [(id)r16 length];
    if (!r41) goto label_0x1a0de4;
    r42 = [(id)r38 setNickname:r16];
    r43 = [(id)r19 length];
    if (!r43) goto label_0x1a0df4;
    r44 = [(id)r38 setRemarkName:r19];
    r45 = [(id)r31 length];
    if (!r45) goto label_0x1a0e04;
    r46 = [(id)r38 setUniqueId:r31];
    r47 = [(id)r36 length];
    if (!r47) goto label_0x1a0ed4;
    r48 = [(id)r38 setAvatarURL:r36];
    goto label_0x1a0ed4;
    r49 = [[DAISparkFriend alloc] init];
    r50 = [(id)r49 setUid:r5];
    r51 = [(id)r49 setSecUid:r14];
    r52 = [(id)r16 length];
    r53 = [(id)r49 setNickname:((r52 == 0) ? r5 : r16)];
    r54 = [(id)r49 setRemarkName:r19];
    r55 = [(id)r49 setUniqueId:r31];
    r56 = [(id)r49 setAvatarURL:r36];
    r57 = [(id)r14 selectedUIDs];
    r58 = [(id)r57 containsObject:r5];
    r59 = [(id)r49 setSelected:r58];
    r60 = [(id)r14 friendByUID];
    r61 = [(id)r60 setObject:r49 forKeyedSubscript:r5];
    r62 = [(id)r14 friends];
    r63 = [(id)r62 addObject:r49];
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
    r1 = [self cancelRequested];
    if ((r1 & 1)) goto label_0x1a1088;
    r2 = [self scanGeneration];
    if (r2 != gen) goto label_0x1a1088;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", v30, fetchIMSpotlightRelationMaxTime, pageIdx);
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x1a107c;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r3, fetchIMSpotlightRelationMaxTime, pageIdx);
    if (!(r4 & 1)) goto label_0x1a107c;
    r5 = [NSString stringWithFormat:@"%lld"];
    r6 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:&local_0x60 count:4];
    *&local_0x58 = /* weak */ self;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r3, @"https://aweme.snssdk.com/aweme/v1/im/spotlight/relation/");
    goto label_0x1a1088;
    r8 = [self startNativeFollowingFallbackGen:gen myUID:myUID mySecUID:mySecUID];
    if ((*stack_chk_guard) != &hook_or_fn_0x1a3c68) goto label_0x1a10a0;
    return;

label_0x1a10a0: ;
    if (v1 != 1) goto label_0x1a10e8;
    r9 = DY_SDK_CALL(objc_begin_catch, v0);
    r10 = [self fetchFriendListCursor:0 pageIdx:1 emptyStreak:0 gen:gen myUID:myUID mySecUID:mySecUID];
    r11 = DY_SDK_CALL(objc_end_catch, r9, 0, 1);
    goto label_0x1a1070;
    r12 = DY_SDK_CALL(objc_end_catch, r11, 0, 1);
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
    r1 = [self cancelRequested];
    if ((r1 & 1)) goto label_0x1a1298;
    r2 = [self scanGeneration];
    if (r2 != gen) goto label_0x1a1298;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", v30, fetchFriendListCursor, pageIdx);
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x1a128c;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r3, fetchFriendListCursor, pageIdx);
    if (!(r4 & 1)) goto label_0x1a128c;
    r5 = [NSString stringWithFormat:@"%lld"];
    r6 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:&local_0x80 count:2];
    r7 = [(id)r6 mutableCopy];
    r8 = myUID.length;
    if (!r8) goto label_0x1a11e4;
    r9 = [(id)r7 setObject:myUID forKeyedSubscript:@"user_id"];
    r10 = mySecUID.length;
    if (!r10) goto label_0x1a11fc;
    r11 = [(id)r7 setObject:mySecUID forKeyedSubscript:@"sec_user_id"];

label_0x1a11fc: ;
    *&local_0x78 = /* weak */ self;
    r12 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), &local_0x78, @"https://aweme.snssdk.com/aweme/v1/user/friend/list/");
    goto label_0x1a1298;
    r13 = [self startNativeFollowingFallbackGen:gen myUID:myUID mySecUID:mySecUID];
    if ((*stack_chk_guard) != &hook_or_fn_0x1a38d4) goto label_0x1a12b0;
    return;

label_0x1a12b0: ;
    if (v1 != 1) goto label_0x1a12f8;
    r14 = DY_SDK_CALL(objc_begin_catch, v0);
    r15 = [self fetchNetworkFollowingMaxTime:0 offset:0 pageIdx:1 stalePages:0 gen:gen myUID:myUID mySecUID:v8];
    r16 = DY_SDK_CALL(objc_end_catch, r14, 0, 0);
    goto label_0x1a1280;
    r17 = DY_SDK_CALL(objc_end_catch, r16, 0, 0);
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
    r1 = [self cancelRequested];
    if ((r1 & 1)) goto label_0x1a1500;
    r2 = [self scanGeneration];
    if (r2 != gen) goto label_0x1a1500;
    r3 = [NSString stringWithFormat:@"%lld"];
    r4 = [NSString stringWithFormat:@"%lld"];
    r5 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:&local_0x80 count:4];
    r6 = [(id)r5 mutableCopy];
    r7 = myUID.length;
    if (!r7) goto label_0x1a142c;
    r8 = [(id)r6 setObject:myUID forKeyedSubscript:@"user_id"];
    r9 = [v29[0x10] length];
    if (!r9) goto label_0x1a1444;
    r10 = [(id)r6 setObject:v29[0x10] forKeyedSubscript:@"sec_user_id"];
    r11 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", v30, v29[0x10], @"sec_user_id");
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x1a14f4;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r11, v29[0x10], @"sec_user_id");
    if (!(r12 & 1)) goto label_0x1a14f4;
    *&local_0x78 = /* weak */ self;
    r13 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r11, @"https://aweme.snssdk.com/aweme/v1/user/following/list/");
    goto label_0x1a14fc;
    r14 = [self startNativeFollowingFallbackGen:gen myUID:myUID mySecUID:v29[0x10]];
    if ((*stack_chk_guard) != &hook_or_fn_0x1a33cc) goto label_0x1a1518;
    return;

label_0x1a1518: ;
    if (v1 != 1) goto label_0x1a15b4;
    r15 = DY_SDK_CALL(objc_begin_catch, v0);
    r16 = [self friends];
    r17 = [(id)r16 count];
    if ((r17 == 0)) goto label_0x1a159c;
    r18 = [self friends];
    r19 = [(id)r18 count];
    r20 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r21 = [self finishMutualScanWithNote:r20];
    goto label_0x1a15a4;
    r22 = [self startNativeFollowingFallbackGen:r20 myUID:myUID mySecUID:v29[0x10]];
    r23 = DY_SDK_CALL(objc_end_catch, r15, r20, myUID);
    goto label_0x1a14ec;
    r24 = DY_SDK_CALL(objc_end_catch, r23, r20, myUID);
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserFollowingManager")) goto label_0x1a1674;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"initWithUserID:", v30, startNativeFollowingFallbackGen, myUID);
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWEUserFollowingManager") instancesRespondToSelector:r1];
    if (!r2) goto label_0x1a1674;
    r3 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWEUserFollowingManager") alloc], r1, myUID);
    if (!r3) goto label_0x1a1670;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"fetchUserFollowingWithCompletion:", r1, myUID, myUID);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, myUID, myUID);
    if ((r5 & 1)) goto label_0x1a1650;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"loadMoreWithCompletion:", r4, myUID, myUID);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r6, myUID, myUID);
    if (!(r7 & 1)) goto label_0x1a1670;
    r8 = [self setFollowingManager:r3];
    r9 = [self fetchNextNativePage:1 gen:startNativeFollowingFallbackGen myUID:myUID mySecUID:mySecUID];
    goto label_0x1a16ac;
    r10 = [self friends];
    r11 = [(id)r10 count];
    r12 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r13 = [self finishMutualScanWithNote:r12];
    return;
    if (r6 != 1) goto label_0x1a16d4;
    r14 = DY_SDK_CALL(objc_begin_catch, myUID, r6, r12, startNativeFollowingFallbackGen);
    r15 = DY_SDK_CALL(objc_end_catch, r14, r6, r12, startNativeFollowingFallbackGen);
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
    r1 = [self cancelRequested];
    if ((r1 & 1)) goto label_0x1a1898;
    r2 = [self scanGeneration];
    if (r2 != gen) goto label_0x1a1898;
    r3 = [self followingManager];
    if (!r3) goto label_0x1a1898;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"loadMoreWithCompletion:", v30, fetchNextNativePage, gen);
    r5 = DY_SDK_CALL(NSSelectorFromString, @"fetchUserFollowingWithCompletion:", v30, fetchNextNativePage, gen);
    if (fetchNextNativePage < 2) goto label_0x1a1770;
    r6 = [self followingManager];
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r4, fetchNextNativePage, gen);

label_0x1a1770: ;
    r8 = [self followingManager];
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, ((fetchNextNativePage != 2) ? r4 : r5));
    if (!(r9 & 1)) goto label_0x1a1898;
    *(v29 - 0x70) = /* weak */ self;
    r10 = DY_SDK_CALL(dispatch_time, 0, 0x1836e2100);
    r11 = DY_SDK_CALL(dispatch_after, r10, dispatch_main_q, &local_0x58);
    r12 = [self followingManager];
    r13 = objc_msgSend(r12, ((fetchNextNativePage != 2) ? r4 : r5), &local_0x8);
    r14 = __Block_object_dispose(&local_0x90, 8, &local_0x8);
    goto label_0x1a18d4;
    r15 = [self friends];
    r16 = [(id)r15 count];
    r17 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r18 = [self finishMutualScanWithNote:r17];
    return;
    if (8 != 1) goto label_0x1a1958;
    r19 = DY_SDK_CALL(objc_begin_catch, myUID, 8, r17);
    g_data_0x878018 = 1;
    r20 = [self friends];
    r21 = [(id)r20 count];
    r22 = [NSString stringWithFormat:@"已同步 %lu 位互关好友"];
    r23 = [self finishMutualScanWithNote:r22];
    r24 = DY_SDK_CALL(objc_end_catch, r19, 8, r22);
    goto label_0x1a1888;
    r25 = DY_SDK_CALL(objc_end_catch, r24, 8, r22);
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
    r1 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, 0.01)];
    return r1;
}

// [0x1a199c..0x1a19e4]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    r1 = [self filteredFriends];
    r2 = [(id)r1 count];
    return tableView;
}

// [0x1a19e4..0x1a1a10]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self filteredFriends];
    r2 = [(id)r1 count];
    return ((r2 hi 1) ? r2 : (0 + 1));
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
    r1 = [self filteredFriends];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x1a1b24;
    r3 = [tableView dequeueReusableCellWithIdentifier:@"spark_friend_row" forIndexPath:cellForRowAtIndexPath];
    r4 = [self filteredFriends];
    r5 = [cellForRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = hook_or_fn_0x1a2440(r4, v30, r5, cellForRowAtIndexPath);
    r8 = hook_or_fn_0x1a2494(r7, v30, r5, cellForRowAtIndexPath);
    r9 = [(id)r6 uid];
    r10 = [(id)r8 objectForKeyedSubscript:r9];
    r11 = [(id)r6 avatarURL];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x1a1d7c;
    r13 = [self avatarCache];
    r14 = [(id)r6 avatarURL];
    r15 = [(id)r13 objectForKey:r14];
    goto label_0x1a1d80;
    r16 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r17 = [UIColor clearColor];
    r18 = [(id)r16 setBackgroundColor:r17];
    r19 = [(id)r16 setSelectionStyle:0];
    r20 = [(id)r3 bounds];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, v30, 0, 0);
    r22 = [[UIView alloc] initWithFrame:CGRectMake(16, 0.0, (tableView + -32), 86)];
    r23 = [(id)r22 setAutoresizingMask:2];
    r24 = [DAITheme cardBg];
    r25 = [(id)r22 setBackgroundColor:r24];
    r26 = [(id)r22 layer];
    r27 = [(id)r26 setCornerRadius:18];
    r28 = [(id)r22 layer];
    r29 = [(id)r28 setCornerCurve:(*kCACornerCurveContinuous)];
    r30 = [(id)r16 contentView];
    r31 = [(id)r30 addSubview:r22];
    r32 = [self searchField];
    r33 = [(id)r32 text];
    r34 = [(id)r33 length];
    r35 = [(id)r22 bounds];
    r36 = DY_SDK_CALL(CGRectGetWidth, r35, v30, r22, 0);
    r37 = [[UILabel alloc] initWithFrame:CGRectMake(18, 18, (18 + -36), 22)];
    r38 = [(id)r37 setAutoresizingMask:2];
    r39 = [self isScanning];
    r40 = [(id)r37 setText:((r39 != 0) ? @"正在扫描互关好友…" : ((r34 == 0) ? @"暂未扫描到互关好友" : @"未找到匹配的互关好友"))];
    r41 = [UIFont systemFontOfSize:((r39 != 0) ? @"正在扫描互关好友…" : ((r34 == 0) ? @"暂未扫描到互关好友" : @"未找到匹配的互关好友")) weight:0];
    r42 = [(id)r37 setFont:r41];
    r43 = [DAITheme primaryText];
    r44 = [(id)r37 setTextColor:r43];
    r45 = [(id)r37 setTextAlignment:1];
    r46 = [(id)r22 addSubview:r37];
    r47 = [(id)r22 bounds];
    r48 = DY_SDK_CALL(CGRectGetWidth, r47, v30, r37, 0);
    r49 = [[UILabel alloc] initWithFrame:CGRectMake(18, 44, (15 + -36), 20)];
    r50 = [(id)r49 setAutoresizingMask:2];
    r51 = [(id)r49 setText:((r34 == 0) ? @"可点右上角刷新重扫，或点 + 输入抖音号添加" : @"试试清空搜索词，或点右上角 + 手动添加")];
    r52 = [UIFont systemFontOfSize:((r34 == 0) ? @"可点右上角刷新重扫，或点 + 输入抖音号添加" : @"试试清空搜索词，或点右上角 + 手动添加") weight:0];
    r53 = [(id)r49 setFont:r52];
    r54 = [DAITheme secondaryText];
    r55 = [(id)r49 setTextColor:r54];
    r56 = [(id)r49 setTextAlignment:1];
    r57 = [(id)r22 addSubview:r49];
    goto label_0x1a1ed4;

label_0x1a1d7c: ;
    r58 = [(id)r54 filteredFriends];
    r59 = [(id)r58 count];
    r60 = [cellForRowAtIndexPath row];
    r61 = [cellForRowAtIndexPath row];
    r62 = [(id)r3 configureFriend:r22 sentTime:r49 avatar:0 isSingle:(r59 < 2) isFirst:(r60 == 0) isLast:(r61 == (r59 - 1))];
    if (0) goto label_0x1a1ebc;
    r63 = [(id)r22 avatarURL];
    r64 = [(id)r63 length];
    if (!r64) goto label_0x1a1ebc;
    r65 = [(id)r22 avatarURL];
    *&local_0x48 = /* weak */ r54;
    r66 = [NSURLSession sharedSession];
    r67 = [NSURL URLWithString:r65];
    r68 = [(id)r66 dataTaskWithURL:r67 completionHandler:&local_0x10];
    r69 = [(id)r68 resume];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:0];
    r2 = [self filteredFriends];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1a201c;
    r4 = [[UISelectionFeedbackGenerator alloc] init];
    r5 = [(id)r4 selectionChanged];
    r6 = [self filteredFriends];
    r7 = [didSelectRowAtIndexPath row];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [(id)r8 selected];
    r10 = [(id)r8 setSelected:r7];
    r11 = [(id)r8 selected];
    r12 = [self selectedUIDs];
    r13 = [(id)r8 uid];
    if (!r11) goto label_0x1a1fd8;
    r14 = [(id)r12 addObject:r13];
    goto label_0x1a1fdc;

label_0x1a1fd8: ;
    r15 = [(id)v0 removeObject:v2];
    r16 = [self persistSelection];
    r17 = [self refreshBottomBar];
    r18 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r19 = [tableView reloadRowsAtIndexPaths:r18 withRowAnimation:5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1a2034;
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

// [0x1a23e0..0x1a2440]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
