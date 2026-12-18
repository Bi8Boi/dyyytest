// ============================================================================
//  TKKSMessageCoordinator.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSMessageCoordinator : NSObject <TKKSMessageOverlayDelegate>
//  Layout    : Binary Class @ 0x880fc0 | Instance Size: 520 bytes
//  Members   : 70 ivars, 74 properties, 242 methods, 62 helper/hook funcs
//  Pref Keys : DYInsDisableReadReceipt, tkks.msg.cachedDaily.owner, tkks.msg.cachedDaily.v1, tkks.msg.cachedOrbit.v1, tkks.readMarkers.v1.%@
//  Class Refs: AWEIMChatListConsecutiveChatDaysHintProvider, AWEIMConsecutiveChatDaysUtils, AWEIMConsecutiveChatIcon, AWEIMMessageTabBaseListComponent, AWEIMSkylightBizViewModel, AWEIMSkylightListView, AWEIMSwipeAction, AWEIMTransferUtility (+57 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0a42dc..0x0a43a4]
DYVal hook_or_fn_0x0a42dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    double d0 = 0.0;
    r1 = [arg0[0x20] lastDailyTapTime];
    if (d0 != arg0[0x30]) goto label_0x0a439c;
    r2 = [arg0[0x20] overlayView];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x0a4348;
    r4 = [arg0[0x20] overlayView];
    r5 = [(id)r4 isHidden];
    if (!(r5 & 1)) goto label_0x0a4354;

label_0x0a4348: ;
    return r2;

label_0x0a4354: ;
    r6 = [arg0[0x20] tkks_currentOpenSignature];
    r7 = [(id)r6 isEqualToString:arg0[0x28]];
    if (!r7) goto label_0x0a439c;
    return [arg0[0x20] openDailyCamera];

label_0x0a439c: ;
    return v0;
}

// [0x0a43a4..0x0a43a8]
DYVal hook_or_fn_0x0a43a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x0a43a8..0x0a43ec]
DYVal hook_or_fn_0x0a43a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0a43ec(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0a4490(arg0, r1, arg2, arg3);
    return r2;
}

// [0x0a43ec..0x0a4490] // Refs: AWEUserService, TKKSRuntime
DYVal hook_or_fn_0x0a43ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"currentLoginUser"]];
    r3 = [TKKSRuntime safeStringFrom:r2 selectors:@[@"uid", @"userID"]];
    r4 = [(id)r3 length];
    return ((r4 == 0) ? 0 : r3);
}

// [0x0a4490..0x0a4588]
DYVal hook_or_fn_0x0a4490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x0a44f0;
    r2 = [(id)arg0 hasPrefix:@"0:1:"];
    if (!r2) goto label_0x0a44f0;
    r3 = [(id)arg0 componentsSeparatedByString:@":"];
    r4 = [(id)r3 count];
    if (r4 >= 4) goto label_0x0a44f8;
    goto label_0x0a4570;

label_0x0a44f0: ;
    goto label_0x0a4574;
    r5 = [(id)r3 objectAtIndexedSubscript:2];
    r6 = [(id)r3 objectAtIndexedSubscript:3];
    r7 = [(id)arg1 length];
    if (!r7) goto label_0x0a4564;
    r8 = [(id)r5 isEqualToString:arg1];
    if (!r8) goto label_0x0a4540;
    r9 = hook_or_fn_0x0a4588(r6, arg1);
    if ((r9 & 1)) goto label_0x0a455c;
    r10 = [(id)r6 isEqualToString:arg1];
    if (!r10) goto label_0x0a4564;
    r11 = hook_or_fn_0x0a4588(r5, arg1);
    if (!r11) goto label_0x0a4564;
    goto label_0x0a4568;

label_0x0a4564: ;
    return 0;

label_0x0a44f8: ;
label_0x0a4540: ;
label_0x0a455c: ;
label_0x0a4568: ;
label_0x0a4570: ;
label_0x0a4574: ;
    return (DYVal)DYVal();
}

// [0x0a4588..0x0a4604]
DYVal hook_or_fn_0x0a4588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 length];
    if (r1 < 4) goto label_0x0a45b0;
    r2 = [(id)arg0 length];
    if (r2 ls 24) goto label_0x0a45b8;

label_0x0a45b0: ;
    goto label_0x0a45dc;

label_0x0a45b8: ;
    if (g_data_0x88d030 != -1) goto label_0x0a45ec;

label_0x0a45c8: ;
    r3 = [(id)arg0 rangeOfCharacterFromSet:g_data_0x88d028];
    return (r3 == 9223372036854775807);

label_0x0a45ec: ;
    r4 = DY_SDK_CALL(dispatch_once, 0x88d030, __global_block_0x0a4604);
    goto label_0x0a45c8;

label_0x0a45dc: ;
    return (DYVal)DYVal();
}

// [0x0a4604..0x0a4654] // GlobalBlock struct @ 0x73c7c8 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x0a4604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    r2 = [(id)r1 invertedSet];
    g_data_0x88d028 = r2;
    return r1;
}

// [0x0a4654..0x0a4708] // Refs: NSDate
DYVal hook_or_fn_0x0a4654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0a4694;
    r1 = hook_or_fn_0x0a4bb0(arg0, @[@"isExpired", @"expired"], arg2, arg3);
    r2 = [(id)r1 boolValue];
    if (!(r2 & 1)) goto label_0x0a469c;

label_0x0a4694: ;
    goto label_0x0a46f8;

label_0x0a469c: ;
    r3 = hook_or_fn_0x0a4ce4(arg0, @[@"expireTime", @"expireAt", @"expirationTime", @"expireTimestamp"]);
    if (d0 <= 0.0) goto label_0x0a46f0;
    r4 = [NSDate date];
    r5 = [(id)r4 timeIntervalSince1970];
    if (d8 ls d9) goto label_0x0a4694;
    if (!0) goto label_0x0a46f0;
    if ((*0) <= 0.0) goto label_0x0a46f0;
    *0 = d8;
    return arg0;

label_0x0a46f0: ;
label_0x0a46f8: ;
    return (DYVal)DYVal();
}

// [0x0a4708..0x0a4814] // Refs: NSDictionary, NSNumber, NSString, TKKSRuntime
DYVal hook_or_fn_0x0a4708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0a47d4;
    r3 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x0a47c8;

label_0x0a4748: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a4758;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r5 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, (*v8)[0]);
    if (!(r7 & 1)) goto label_0x0a4798;
    r8 = [(id)r5 stringValue];

label_0x0a4798: ;
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x0a47b0;
    r11 = [(id)r8 length];
    if (r11) goto label_0x0a47f0;
    if ((0 + 1) < r3) goto label_0x0a474c;
    r12 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x0a4748;
    goto label_0x0a47f4;
    r13 = [TKKSRuntime safeStringFrom:arg0 selectors:arg1];
    goto label_0x0a47f4;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0a4810;
    return r13;

label_0x0a4810: ;

label_0x0a474c: ;
label_0x0a4758: ;
label_0x0a47b0: ;
label_0x0a47c8: ;
label_0x0a47d4: ;
label_0x0a47f0: ;
label_0x0a47f4: ;
    return (DYVal)DYVal();
}

// [0x0a4814..0x0a48b4] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0a4814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x0a4708(arg0, @[@"awemeID", @"awemeId", @"aweme_id", @"itemID", @"itemId", @"item_id"], arg2, arg3);
    r2 = [(id)r1 length];
    if (r2) goto label_0x0a4888;
    r3 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"awemeModel", @"aweme"]];
    r4 = hook_or_fn_0x0a4708(r3, @[@"awemeID", @"awemeId", @"itemID", @"itemId"], arg0, @[@"awemeModel", @"aweme"]);

label_0x0a4888: ;
    r5 = [(id)r4 isEqualToString:@"0"];
    return ((r5 != 0) ? 0 : r4);
}

// [0x0a48b4..0x0a4a1c]
DYVal hook_or_fn_0x0a48b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    if (!arg0) goto label_0x0a4a0c;
    r1 = hook_or_fn_0x0a4708(arg0, @[@"uid", @"userID", @"userId", @"authorUid", @"authorUID"], v30, arg3);
    r2 = hook_or_fn_0x0a4708(arg0, @[@"secUid", @"secUserID"], v30, arg3);
    r3 = hook_or_fn_0x0a4814(arg0, @[@"secUid", @"secUserID"], v30, arg3);
    r4 = [(id)r1 length];
    if (!r4) goto label_0x0a4968;
    r5 = [(id)arg1 uid];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x0a4964;
    r7 = [(id)arg1 uid];
    r8 = [(id)r1 isEqualToString:r7];
    if (r8) goto label_0x0a4968;
    goto label_0x0a49ac;
    r9 = [(id)r2 length];
    if (!r9) goto label_0x0a49b8;
    r10 = [(id)arg1 secUid];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x0a49b4;
    r12 = [(id)arg1 secUid];
    r13 = [(id)r2 isEqualToString:r12];
    if (r13) goto label_0x0a49b8;

label_0x0a49ac: ;
    goto label_0x0a4a00;

label_0x0a49b8: ;
    r14 = [(id)arg1 storyID];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x0a49f8;
    r16 = [(id)r3 length];
    if (!r16) goto label_0x0a49f8;
    r17 = [(id)arg1 storyID];
    r18 = [(id)r3 isEqualToString:r17];
    goto label_0x0a49fc;

label_0x0a49f8: ;
    return 1;

label_0x0a4964: ;
label_0x0a4968: ;
label_0x0a49b4: ;
label_0x0a49fc: ;
label_0x0a4a00: ;
label_0x0a4a0c: ;
    return (DYVal)DYVal();
}

// [0x0a4a1c..0x0a4acc]
DYVal hook_or_fn_0x0a4a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"canResponseSelectCellWithRingInfo:", arg1, arg2, arg3);
    if (!arg1) goto label_0x0a4ab0;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0a4ab0;
    r3 = [(id)arg0 methodSignatureForSelector:r1];
    r4 = [(id)r3 numberOfArguments];
    if (r4 != 3) goto label_0x0a4a94;
    r5 = [(id)r3 getArgumentTypeAtIndex:2];
    if ((*r5) != 64) goto label_0x0a4a94;
    r6 = [(id)r3 methodReturnType];
    r7 = DY_SDK_CALL(memchr, "BcC", (*r6), 4, arg3);
    if (!r7) goto label_0x0a4a94;
    r8 = objc_msgSend(arg0, r1, arg1);
    goto label_0x0a4a98;

label_0x0a4a94: ;
    goto label_0x0a4ab4;
    if (w1 != 1) goto label_0x0a4ac8;
    r9 = DY_SDK_CALL(objc_begin_catch, r3);
    r10 = DY_SDK_CALL(objc_end_catch, r9);

label_0x0a4ab0: ;
    return 0;

label_0x0a4ac8: ;
    r11 = __Unwind_Resume();

label_0x0a4a98: ;
label_0x0a4ab4: ;
    return (DYVal)DYVal();
}

// [0x0a4acc..0x0a4bb0]
DYVal hook_or_fn_0x0a4acc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0a4b90;
    r3 = [(id)arg0 methodSignatureForSelector:r1];
    if (!r3) goto label_0x0a4b68;
    r4 = [(id)r3 methodReturnType];
    if ((*r4) != 0x76) goto label_0x0a4b68;
    r5 = [(id)r3 numberOfArguments];
    if (r5 != 2) goto label_0x0a4b3c;
    r6 = objc_msgSend(arg0, r1, r1);

label_0x0a4b34: ;
    goto label_0x0a4b6c;
    r7 = [(id)r3 numberOfArguments];
    if (r7 != 3) goto label_0x0a4b68;
    r8 = [(id)r3 getArgumentTypeAtIndex:2];
    if ((*r8) != 64) goto label_0x0a4b68;
    r9 = [(id)r3 getArgumentTypeAtIndex:2];
    if (r9[0x1] != 63) goto label_0x0a4b74;

label_0x0a4b68: ;
    goto label_0x0a4b94;
    r10 = objc_msgSend(arg0, 0, arg2);
    goto label_0x0a4b34;
    if (0 != 1) goto label_0x0a4bac;
    r11 = DY_SDK_CALL(objc_begin_catch, r10, 0, arg2);
    r12 = DY_SDK_CALL(objc_end_catch, r11, 0, arg2);

label_0x0a4b90: ;
    return 0;

label_0x0a4bac: ;
    r13 = __Unwind_Resume();

label_0x0a4b3c: ;
label_0x0a4b6c: ;
label_0x0a4b74: ;
label_0x0a4b94: ;
    return (DYVal)DYVal();
}

// [0x0a4bb0..0x0a4ce4] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x0a4bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x0a4cb8;

label_0x0a4bf4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0a4c04;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0a4c30;
    r5 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    goto label_0x0a4c50;
    r6 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0], r3, (*v8)[0]);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r6, (*v8)[0]);
    if (!(r7 & 1)) goto label_0x0a4c58;
    r8 = [(id)arg0 valueForKey:(*v8)[0]];

label_0x0a4c50: ;
    goto label_0x0a4c5c;

label_0x0a4c58: ;

label_0x0a4c5c: ;
    r9 = [NSNumber class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x0a4c88;
    r11 = [0 isEqual:kCFBooleanTrue];
    if ((r11 & 1)) goto label_0x0a4cbc;
    r12 = [0 isEqual:kCFBooleanFalse];
    if ((r12 & 1)) goto label_0x0a4cbc;
    if ((0 + 1) < r1) goto label_0x0a4bf8;
    goto label_0x0a4cac;
    if (r9 != 1) goto label_0x0a4ce0;
    r13 = DY_SDK_CALL(objc_begin_catch, 0, r9, kCFBooleanFalse);
    r14 = DY_SDK_CALL(objc_end_catch, r13, r9, kCFBooleanFalse);
    goto label_0x0a4c8c;
    r15 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r15) goto label_0x0a4bf4;

label_0x0a4cb8: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a4cdc;
    return 0;

label_0x0a4cdc: ;

label_0x0a4ce0: ;
    r16 = __Unwind_Resume();

label_0x0a4bf8: ;
label_0x0a4c04: ;
label_0x0a4c30: ;
label_0x0a4c88: ;
label_0x0a4c8c: ;
label_0x0a4cac: ;
label_0x0a4cbc: ;
    return (DYVal)DYVal();
}

// [0x0a4ce4..0x0a4e78] // Refs: NSDate, NSDictionary
DYVal hook_or_fn_0x0a4ce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8, w1;
    double d11 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x0a4e34;

label_0x0a4d3c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0a4d50;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0a4d7c;
    r5 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    goto label_0x0a4d9c;
    r6 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0], r3, (*v8)[0]);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r6, (*v8)[0]);
    if (!(r7 & 1)) goto label_0x0a4da4;
    r8 = [(id)arg0 valueForKey:(*v8)[0]];

label_0x0a4d9c: ;
    goto label_0x0a4da8;

label_0x0a4da4: ;

label_0x0a4da8: ;
    r9 = [NSDate class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x0a4dc8;
    r11 = [0 timeIntervalSince1970];
    goto label_0x0a4e3c;

label_0x0a4dc8: ;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(doubleValue));
    if (!(r12 & 1)) goto label_0x0a4e00;
    r13 = [0 doubleValue];
    if (d8 <= d11) goto label_0x0a4e00;
    if (d8 == inf) goto label_0x0a4e00;
    if (d8 > inf) goto label_0x0a4e00;
    goto label_0x0a4e40;
    if ((0 + 1) < r1) goto label_0x0a4d44;
    goto label_0x0a4e28;
    goto label_0x0a4e14;

label_0x0a4e14: ;
    if (w1 != 1) goto label_0x0a4e74;
    r14 = DY_SDK_CALL(objc_begin_catch);
    r15 = DY_SDK_CALL(objc_end_catch, r14);
    goto label_0x0a4e04;
    r16 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x0a4d3c;

label_0x0a4e34: ;
    goto label_0x0a4e44;

label_0x0a4e3c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a4e70;
    return v30;

label_0x0a4e70: ;

label_0x0a4e74: ;
    r17 = __Unwind_Resume();

label_0x0a4d44: ;
label_0x0a4d50: ;
label_0x0a4d7c: ;
label_0x0a4e00: ;
label_0x0a4e04: ;
label_0x0a4e28: ;
label_0x0a4e40: ;
label_0x0a4e44: ;
    return (DYVal)DYVal();
}

// [0x0a4e78..0x0a50e8] // Refs: NSDate, TKKSRuntime
DYVal hook_or_fn_0x0a4e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    double d0 = 0.0;
    r1 = [(id)arg0 nativeCellVM];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"model"]];
    if (!r2) goto label_0x0a4ed4;
    goto label_0x0a4ee8;

label_0x0a4ed4: ;
    r3 = [(id)arg0 nativeCellVM];
    r4 = [(id)arg0 nativeCellVM];
    r5 = [(id)arg0 nativeModel];
    r6 = hook_or_fn_0x0a58d0(r3, r4, r5);
    if (!r6) goto label_0x0a4fd8;
    r7 = hook_or_fn_0x0a5a24(r3, r4, r5);
    r8 = [(id)arg0 nativeCellVM];
    if (r3 == r8) goto label_0x0a4f6c;
    r9 = hook_or_fn_0x0a5b90(r7, r4, r5);
    r10 = [(id)r9 length];
    if (!r10) goto label_0x0a4fe0;

label_0x0a4f70: ;
    r11 = hook_or_fn_0x0a5b90(r7);
    r12 = hook_or_fn_0x0a5b9c(r7);
    r13 = [(id)r11 length];
    if (!r13) goto label_0x0a5034;
    r14 = [(id)arg0 uid];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x0a5030;
    r16 = [(id)arg0 uid];
    r17 = [(id)r11 isEqualToString:r16];
    if (r17) goto label_0x0a5034;
    goto label_0x0a5078;

label_0x0a4fd8: ;
    goto label_0x0a50d4;

label_0x0a4fe0: ;
    r18 = hook_or_fn_0x0a5b9c(r7);
    r19 = [(id)r18 length];
    if (r19) goto label_0x0a4f70;
    r20 = [(id)arg0 nativeCellVM];
    r21 = hook_or_fn_0x0a5a24(r20);
    goto label_0x0a4f68;
    r22 = [(id)r7 length];
    if (!r22) goto label_0x0a5084;
    r23 = [(id)arg0 secUid];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x0a5080;
    r25 = [(id)arg0 secUid];
    r26 = [(id)r7 isEqualToString:r25];
    if (r26) goto label_0x0a5084;

label_0x0a5078: ;
    goto label_0x0a50c8;

label_0x0a5084: ;
    r27 = [(id)arg0 storyExpiresAt];
    if (d0 == 0.0) goto label_0x0a50c4;
    r28 = [(id)arg0 storyExpiresAt];
    r29 = [NSDate date];
    r30 = [(id)r29 timeIntervalSince1970];
    goto label_0x0a50c8;

label_0x0a50c4: ;
    return 1;

label_0x0a4ee8: ;
label_0x0a4f68: ;
label_0x0a4f6c: ;
label_0x0a5030: ;
label_0x0a5034: ;
label_0x0a5080: ;
label_0x0a50c8: ;
label_0x0a50d4: ;
    return (DYVal)DYVal();
}

// [0x0a50e8..0x0a5638] // Refs: NSArray, NSMutableArray, UIControl, UIImageView
DYVal hook_or_fn_0x0a50e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x128, local_0x1a8, local_0x20, local_0x228, local_0x2a8, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 nativeCellVM];
    if (!r1) goto label_0x0a5198;
    r2 = [(id)arg1 nativeModel];
    if (!r2) goto label_0x0a5198;
    if (!arg0) goto label_0x0a51a0;
    r3 = [(id)arg1 nativeCellVM];
    r4 = [(id)arg1 nativeModel];
    r5 = [NSArray arrayWithObjects:(v29 - 0x98) count:3];
    goto label_0x0a51e8;

label_0x0a5198: ;
    goto label_0x0a5610;

label_0x0a51a0: ;
    r6 = [(id)arg1 nativeCellVM];
    r7 = [(id)arg1 nativeModel];
    r8 = [NSArray arrayWithObjects:(v29 - 0xa8) count:2];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2a8 count:16];
    if (!r9) goto label_0x0a526c;

label_0x0a521c: ;
    if ((*v8) == (*v8)) goto label_0x0a522c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x0a522c: ;
    r11 = hook_or_fn_0x0a4acc(v8[0], @"didTapAvatar", 0);
    if ((r11 & 1)) goto label_0x0a5514;
    r12 = hook_or_fn_0x0a4acc(v8[0], @"didClickAvatar", 0);
    if ((r12 & 1)) goto label_0x0a5514;
    if ((0 + 1) < r9) goto label_0x0a5220;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2a8 count:16];
    if (r13) goto label_0x0a521c;
    r14 = [(id)arg0 contentView];
    r15 = [(id)r14 subviews];
    r16 = [NSMutableArray arrayWithArray:((r15 == 0) ? NSArray0__struct : r15)];
    r17 = [(id)r16 count];
    if (0 >= r17) goto label_0x0a5520;
    if (0 hi 0x5f) goto label_0x0a5520;
    r18 = [(id)r16 objectAtIndexedSubscript:0];
    r19 = [(id)r18 isHidden];
    if ((r19 & 1)) goto label_0x0a5508;
    r20 = [(id)r18 alpha];
    if (d0 > 0.05) goto label_0x0a5508;
    r21 = [(id)r18 subviews];
    r22 = [(id)r16 addObjectsFromArray:r21];
    r23 = [(id)r18 class];
    r24 = DY_SDK_CALL(NSStringFromClass, r23, @"didClickAvatar", r21, &local_0x2a8);
    r25 = [(id)r24 lowercaseString];
    r26 = [(id)r18 bounds];
    r27 = [UIImageView class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r27, r21, &local_0x2a8);
    if (((d8 hi 100) ? 0 : (d8 >= 34)) > 1) goto label_0x0a53d8;
    r29 = [(id)r25 containsString:@"avatar"];
    if ((r29 & 1)) goto label_0x0a53d8;
    r30 = [(id)r25 containsString:@"story"];
    if ((r30 & 1)) goto label_0x0a53d8;
    r31 = [(id)r25 containsString:@"colorring"];
    if (!r31) goto label_0x0a5504;

label_0x0a53d8: ;
    r32 = [UIControl class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r32);
    if (!(r33 & 1)) goto label_0x0a540c;
    r34 = [(id)r18 isEnabled];
    if (!r34) goto label_0x0a5408;
    r35 = [(id)r18 allControlEvents];
    if (((r35 >> 6) & 1)) goto label_0x0a55e8;
    r36 = [(id)r18 gestureRecognizers];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0xa0 objects:&local_0x228 count:16];
    if (!r37) goto label_0x0a5500;

label_0x0a5438: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a5448;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);

label_0x0a5448: ;
    r39 = [UITapGestureRecognizer class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r39);
    if (!(r40 & 1)) goto label_0x0a549c;
    r41 = [v8[0] isEnabled];
    if (!r41) goto label_0x0a549c;
    r42 = [v8[0] numberOfTapsRequired];
    if (r42 != 1) goto label_0x0a549c;
    r43 = [v8[0] numberOfTouchesRequired];
    if (r43 != 1) goto label_0x0a549c;
    r44 = [v8[0] state];
    if (!r44) goto label_0x0a54a8;
    if ((0 + 1) < r37) goto label_0x0a543c;
    goto label_0x0a54ec;

label_0x0a54a8: ;
    r45 = [(id)r18 window];
    if (((r45 == 0) & 1)) goto label_0x0a549c;
    r46 = [v8[0] setState:3];
    goto label_0x0a55f4;
    if (w1 != 1) goto label_0x0a5634;
    r47 = DY_SDK_CALL(objc_begin_catch, r46, 3);
    r48 = DY_SDK_CALL(objc_end_catch, r47, 3);
    goto label_0x0a549c;

label_0x0a54ec: ;
    r49 = [(id)r36 countByEnumeratingWithState:&local_0xa0 objects:&local_0x228 count:16];
    if (r49) goto label_0x0a5438;
    goto label_0x0a52d0;

label_0x0a5514: ;
    goto label_0x0a5608;
    r50 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a8 count:16];
    if (!r50) goto label_0x0a55e0;

label_0x0a5548: ;
    if ((*v8) == (*v8)) goto label_0x0a5558;
    r51 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x0a5558: ;
    r52 = [@[@"didTapAvatar:", @"avatarTapped:", @"onTapAvatar:", @"tapAvatarAction:", @"handleAvatarTap:"] countByEnumeratingWithState:&local_0x20 objects:&local_0x128 count:16];
    if (!r52) goto label_0x0a55bc;

label_0x0a557c: ;
    if ((*v8) == (*v8)) goto label_0x0a558c;
    r53 = DY_SDK_CALL(objc_enumerationMutation, @[@"didTapAvatar:", @"avatarTapped:", @"onTapAvatar:", @"tapAvatarAction:", @"handleAvatarTap:"]);

label_0x0a558c: ;
    r54 = hook_or_fn_0x0a4acc(v8[0], v8[0], 0);
    if ((r54 & 1)) goto label_0x0a55dc;
    if ((0 + 1) < r52) goto label_0x0a5580;
    r55 = [@[@"didTapAvatar:", @"avatarTapped:", @"onTapAvatar:", @"tapAvatarAction:", @"handleAvatarTap:"] countByEnumeratingWithState:&local_0x20 objects:&local_0x128 count:16];
    if (r55) goto label_0x0a557c;
    if ((0 + 1) < r50) goto label_0x0a554c;
    r56 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a8 count:16];
    if (!r56) goto label_0x0a55e0;
    goto label_0x0a5548;

label_0x0a55dc: ;

label_0x0a55e0: ;
    goto label_0x0a5600;

label_0x0a55e8: ;
    r57 = [(id)r8 sendActionsForControlEvents:64];

label_0x0a5608: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a5630;
    return 1;

label_0x0a5630: ;

label_0x0a5634: ;
    r58 = __Unwind_Resume();

label_0x0a51e8: ;
label_0x0a5220: ;
label_0x0a526c: ;
label_0x0a52d0: ;
label_0x0a5408: ;
label_0x0a540c: ;
label_0x0a543c: ;
label_0x0a549c: ;
label_0x0a5500: ;
label_0x0a5504: ;
label_0x0a5508: ;
label_0x0a5520: ;
label_0x0a554c: ;
label_0x0a5580: ;
label_0x0a55bc: ;
label_0x0a55f4: ;
label_0x0a5600: ;
label_0x0a5610: ;
    return (DYVal)DYVal();
}

// [0x0a5638..0x0a56dc]
DYVal hook_or_fn_0x0a5638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [arg0[0x20] count];
    if (0 >= r1) goto label_0x0a56d4;
    r2 = [arg0[0x28] objectAtIndexedSubscript:0];
    r3 = [(id)r2 boolValue];
    r4 = [arg0[0x20] objectAtIndexedSubscript:0];
    r5 = [(id)r4 setHidden:r3];
    r6 = [arg0[0x30] objectAtIndexedSubscript:0];
    r7 = [(id)r6 boolValue];
    r8 = [arg0[0x20] objectAtIndexedSubscript:0];
    r9 = [(id)r8 setUserInteractionEnabled:r7];
    goto label_0x0a5650;

label_0x0a56d4: ;
    return v0;

label_0x0a5650: ;
    return (DYVal)DYVal();
}

// [0x0a56dc..0x0a575c] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0a56dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x0a5720;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b973, arg2, arg3);
    if (!r1) goto label_0x0a5728;
    goto label_0x0a5748;

label_0x0a5720: ;
    goto label_0x0a574c;
    r2 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"cellViewModel", @"viewModel"]];
    return r2;

label_0x0a5728: ;
label_0x0a5748: ;
label_0x0a574c: ;
    return (DYVal)DYVal();
}

// [0x0a575c..0x0a57a8]
DYVal hook_or_fn_0x0a575c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0a56dc(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0a58d0(r1, arg1, arg2, arg3);
    return r2;
}

// [0x0a57a8..0x0a58d0] // Refs: UILabel
DYVal hook_or_fn_0x0a57a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x0a57e4;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0a57e4;
    r2 = [(id)arg0 alpha];
    if (d0 <= 0.05) goto label_0x0a5800;

label_0x0a57e4: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a58cc;
    return 0;
    r3 = [UILabel class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0a5848;
    r5 = [(id)arg0 text];
    r6 = [(id)r5 isEqualToString:@"直播"];
    if ((r6 & 1)) goto label_0x0a5840;
    r7 = [(id)r5 isEqualToString:@"直播中"];
    if (!(r7 & 1)) goto label_0x0a58b4;

label_0x0a5840: ;
    goto label_0x0a58c4;

label_0x0a5848: ;
    if (!r5) goto label_0x0a57e4;
    r8 = [(id)arg0 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x0a58a0;

label_0x0a586c: ;
    if ((*v8) == (*v8)) goto label_0x0a587c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x0a57a8((*v8)[0], (r5 - 1));
    if ((r11 & 1)) goto label_0x0a58a8;
    if ((0 + 1) < r9) goto label_0x0a5870;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x0a586c;
    goto label_0x0a57e4;
    goto label_0x0a57e8;

label_0x0a58b4: ;
    r13 = [(r5 - 1) isEqualToString:@"正在直播"];
    goto label_0x0a57e8;

label_0x0a58cc: ;

label_0x0a57e8: ;
label_0x0a5800: ;
label_0x0a5870: ;
label_0x0a587c: ;
label_0x0a58a0: ;
label_0x0a58a8: ;
label_0x0a58c4: ;
    return (DYVal)DYVal();
}

// [0x0a58d0..0x0a5a24] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0a58d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if (!arg0) goto label_0x0a5a10;
    if (!arg1) goto label_0x0a5a10;
    if (!arg2) goto label_0x0a5a10;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"model"]];
    if (arg0 != arg2) goto label_0x0a5938;
    goto label_0x0a5a0c;

label_0x0a5938: ;
    r2 = hook_or_fn_0x0a5a24(((r1 == 0) ? arg0 : r1));
    r3 = hook_or_fn_0x0a5a24(arg2);
    r4 = hook_or_fn_0x0a5b90(r2);
    r5 = hook_or_fn_0x0a5b90(r3);
    r6 = hook_or_fn_0x0a5b9c(r2);
    r7 = hook_or_fn_0x0a5b9c(r3);
    r8 = [(id)r4 length];
    if (!r8) goto label_0x0a59b4;
    r9 = [(id)r5 length];
    if (!r9) goto label_0x0a59b4;
    r10 = [(id)r4 isEqualToString:r5];
    if (!r10) goto label_0x0a59e0;
    r11 = [(id)r6 length];
    if (!r11) goto label_0x0a59d0;
    r12 = [(id)r7 length];
    if (!r12) goto label_0x0a59d0;
    r13 = [(id)r6 isEqualToString:r7];
    if (!r13) goto label_0x0a59e0;
    r14 = [(id)r4 isEqualToString:r5];
    if (!(r14 & 1)) goto label_0x0a59e8;
    goto label_0x0a59f4;

label_0x0a59e0: ;
    goto label_0x0a59f4;
    r15 = [(id)r6 isEqualToString:r7];
    return r15;

label_0x0a59b4: ;
label_0x0a59d0: ;
label_0x0a59e8: ;
label_0x0a59f4: ;
label_0x0a5a0c: ;
label_0x0a5a10: ;
    return (DYVal)DYVal();
}

// [0x0a5a24..0x0a5b90] // Refs: NSArray, NSNull, TKKSRuntime
DYVal hook_or_fn_0x0a5a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"friendInfoModel", @"userModel", @"imUser", @"user", @"peerUser", @"author"]];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"user", @"imUser", @"userModel", @"aweUser"]];
    r3 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"info"]];
    if (r1) goto label_0x0a5abc;
    r4 = [NSNull null];

label_0x0a5abc: ;
    if (r2) goto label_0x0a5adc;
    r5 = [NSNull null];

label_0x0a5adc: ;
    if (r3) goto label_0x0a5afc;
    r6 = [NSNull null];

label_0x0a5afc: ;
    if (arg0) goto label_0x0a5b1c;
    r7 = [NSNull null];

label_0x0a5b1c: ;
    r8 = [NSArray arrayWithObjects:&local_0x8 count:4];
    if (!arg0) goto label_0x0a5b6c;
    if (!r3) goto label_0x0a5b74;

label_0x0a5b40: ;
    if (!r2) goto label_0x0a5b7c;

label_0x0a5b44: ;
    if (!r1) goto label_0x0a5b84;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0a5b8c;
    return r8;
    if (r3) goto label_0x0a5b40;
    if (r2) goto label_0x0a5b44;
    if (r1) goto label_0x0a5b48;
    goto label_0x0a5b48;

label_0x0a5b8c: ;

label_0x0a5b48: ;
label_0x0a5b6c: ;
label_0x0a5b74: ;
label_0x0a5b7c: ;
label_0x0a5b84: ;
    return (DYVal)DYVal();
}

// [0x0a5b90..0x0a5b9c]
DYVal hook_or_fn_0x0a5b90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0a5ba8(arg0, @[@"uid", @"userID", @"userId", @"authorUid"], arg2, arg3);
}

// [0x0a5b9c..0x0a5ba8]
DYVal hook_or_fn_0x0a5b9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0a5ba8(arg0, @[@"secUid", @"secUserID", @"secUserId", @"secUID"], arg2, arg3);
}

// [0x0a5ba8..0x0a5c78] // Refs: NSNull, TKKSRuntime
DYVal hook_or_fn_0x0a5ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x0a5c50;

label_0x0a5be4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0a5bf4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r3 = [NSNull null];
    if ((*v8)[0] == r3) goto label_0x0a5c3c;
    r4 = [TKKSRuntime safeStringFrom:(*v8)[0] selectors:arg1];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x0a5c38;
    r6 = [(id)r4 isEqualToString:@"0"];
    if (!r6) goto label_0x0a5c54;
    if ((0 + 1) < r1) goto label_0x0a5be8;
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r7) goto label_0x0a5be4;

label_0x0a5c50: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a5c74;
    return 0;

label_0x0a5c74: ;

label_0x0a5be8: ;
label_0x0a5bf4: ;
label_0x0a5c38: ;
label_0x0a5c3c: ;
label_0x0a5c54: ;
    return (DYVal)DYVal();
}

// [0x0a5c78..0x0a5d7c] // Refs: AWEIMSwipeAction, NSArray, TKKSRuntime
DYVal hook_or_fn_0x0a5c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x0a5d34;
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x0a5d34;
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x0a5d48;

label_0x0a5cc4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a5cd4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x0a5cd4: ;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEIMSwipeAction"));
    if (!(r6 & 1)) goto label_0x0a5d1c;
    r7 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"title"]];
    r8 = [(id)r7 isEqualToString:arg1];
    if (!r8) goto label_0x0a5d1c;
    if (0) goto label_0x0a5d3c;
    if ((0 + 1) < r4) goto label_0x0a5cc8;
    r9 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x0a5cc4;
    goto label_0x0a5d4c;

label_0x0a5d34: ;
    goto label_0x0a5d5c;
    goto label_0x0a5d58;

label_0x0a5d48: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a5d78;
    return 0;

label_0x0a5d78: ;

label_0x0a5cc8: ;
label_0x0a5d1c: ;
label_0x0a5d3c: ;
label_0x0a5d4c: ;
label_0x0a5d58: ;
label_0x0a5d5c: ;
    return (DYVal)DYVal();
}

// [0x0a5d7c..0x0a5dbc]
DYVal hook_or_fn_0x0a5d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x30) performChatSwipeWithTitle:arg2 item:arg3];
    r2 = (arg3[0x10])(arg3, r1, arg2, arg3);
    return *(arg0 + 0x30);
}

// [0x0a5dbc..0x0a5eb4] // Refs: NSArray, TKKSRuntime
DYVal hook_or_fn_0x0a5dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x30) nativeSwipeActionsForChatItem:arg0[0x20] indexPath:&local_0x8];
    r2 = hook_or_fn_0x0a5c78(r1, arg0[0x28], arg0[0x20], &local_0x8);
    if (!r2) goto label_0x0a5ea0;
    if (!0) goto label_0x0a5ea0;
    r3 = [TKKSRuntime safeBoolFrom:r2 selectors:@[@"needReConfirm"] defaultValue:0];
    if (!r3) goto label_0x0a5ea0;
    r4 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"reConfirmActions"]];
    r5 = [(id)arg1 length];
    if (!r5) goto label_0x0a5e74;
    r6 = hook_or_fn_0x0a5c78(r4, arg1, r2, @[@"reConfirmActions"]);
    goto label_0x0a5e88;
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r7, r2, @[@"reConfirmActions"]);
    if (!(r8 & 1)) goto label_0x0a5e88;
    r9 = [(id)r4 count];
    if (r9) goto label_0x0a5e9c;
    r10 = [(id)*(arg0 + 0x30) invokeNativeSwipeAction:r6 indexPath:0];
    return arg1;

label_0x0a5e74: ;
label_0x0a5e88: ;
label_0x0a5e9c: ;
label_0x0a5ea0: ;
    return (DYVal)DYVal();
}

// [0x0a5eb4..0x0a5eb8]
DYVal hook_or_fn_0x0a5eb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x0a5eb8..0x0a5ec0]
DYVal hook_or_fn_0x0a5eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], 0, arg0[0x20][0x10], arg3);
}

// [0x0a5ec0..0x0a5f6c] // Refs: NSArray, TKKSRuntime
DYVal hook_or_fn_0x0a5ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r2 = [TKKSRuntime safeObjectFrom:arg0 selectors:r1];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg0, r1);
    if (!(r4 & 1)) goto label_0x0a5f4c;
    r5 = [(id)r2 copy];
    goto label_0x0a5f50;

label_0x0a5f4c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0a5f68;
    return 0;

label_0x0a5f68: ;

label_0x0a5f50: ;
    return (DYVal)DYVal();
}

// [0x0a5f6c..0x0a5ff4] // Refs: NSNull
DYVal hook_or_fn_0x0a5f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x0a5fd8;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0a5fd8;
    r2 = objc_msgSend(arg0, arg1, arg2);
    r3 = [NSNull null];
    goto label_0x0a5fdc;
    if (arg1 != 1) goto label_0x0a5ff0;
    r4 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(objc_end_catch, r4, arg1, arg2, arg3);

label_0x0a5fd8: ;
    return 0;

label_0x0a5ff0: ;
    r6 = __Unwind_Resume();

label_0x0a5fdc: ;
    return (DYVal)DYVal();
}

// [0x0a5ff4..0x0a6098] // Refs: NSCharacterSet
DYVal hook_or_fn_0x0a5ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x0a6060;
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)arg0 stringByTrimmingCharactersInSet:r2];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x0a6068;
    if (g_data_0x88d020 != -1) goto label_0x0a6080;

label_0x0a604c: ;
    r5 = [(id)g_data_0x88d018 containsObject:r3];
    goto label_0x0a606c;

label_0x0a6060: ;
    goto label_0x0a6070;

label_0x0a6068: ;
    return 0;

label_0x0a6080: ;
    r6 = DY_SDK_CALL(dispatch_once, 0x88d020, __global_block_0x0a6270);
    goto label_0x0a604c;

label_0x0a606c: ;
label_0x0a6070: ;
    return (DYVal)DYVal();
}

// [0x0a6098..0x0a6244]
DYVal hook_or_fn_0x0a6098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48, local_0x50, local_0x58, local_0x60, local_0x68;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0a6154;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x0a6154;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.05) goto label_0x0a6154;
    r3 = [(id)arg0 bounds];
    if (d2 > 6) goto label_0x0a618c;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (!r5) goto label_0x0a6150;

label_0x0a611c: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x0a612c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x0a6098((*v8)[0]);
    if ((r7 & 1)) goto label_0x0a6180;
    if ((0 + 1) < r5) goto label_0x0a6120;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (r8) goto label_0x0a611c;

label_0x0a6154: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a6240;
    return 0;

label_0x0a6184: ;
    goto label_0x0a6158;
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 cornerRadius];
    if (d9 < (d8 * 0.35)) goto label_0x0a60fc;
    r11 = [(id)arg0 backgroundColor];
    r12 = [(id)r11 getRed:&local_0x60 green:&local_0x58 blue:&local_0x50 alpha:&local_0x48];
    if (!r12) goto label_0x0a6238;
    if (0.35 <= 0.5) goto label_0x0a6238;
    if ((d8 * 0.35) <= 0.58) goto label_0x0a6238;
    if ((d8 * 0.35) <= (0.58 + 0.16)) goto label_0x0a6238;
    if ((d8 * 0.35) <= ((0.58 + 0.16) + 0.08)) goto label_0x0a60fc;
    goto label_0x0a6184;
    goto label_0x0a60fc;

label_0x0a6240: ;

label_0x0a60fc: ;
label_0x0a6120: ;
label_0x0a612c: ;
label_0x0a6150: ;
label_0x0a6158: ;
label_0x0a6180: ;
label_0x0a618c: ;
label_0x0a6238: ;
    return (DYVal)DYVal();
}

// [0x0a6244..0x0a6270] // GlobalBlock struct @ 0x73c628 | Refs: TKKSMessageCoordinator
DYVal __global_block_invoke_0x0a6244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 scheduleSyncSkylight];
    return r1;
}

// [0x0a6270..0x0a62ac] // GlobalBlock struct @ 0x73c7a8 | Refs: NSSet
DYVal __global_block_invoke_0x0a6270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSSet setWithArray:@[@"群通知", @"评论弹幕", @"评论与弹幕", @"评论和弹幕", @"评论和@", @"评论", @"粉丝", @"新粉丝", @"新增粉丝", @"新的关注", @"赞与收藏", @"赞和收藏", /* +10 more */]];
    g_data_0x88d018 = r1;
    return g_data_0x88d018;
}

// [0x0a62ac..0x0a63bc] // GlobalBlock struct @ 0x73c608 | Refs: TKKSConfig, TKKSMessageCoordinator
DYVal __global_block_invoke_0x0a62ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0, d8 = 0.0;
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 dailyRecoveryTimer];
    if (arg1 != r2) goto label_0x0a6350;
    r3 = [(id)r1 setDailyRecoveryTimer:0];
    r4 = [(id)r1 overlayView];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x0a634c;
    r6 = [(id)r1 overlayView];
    r7 = [(id)r6 isHidden];
    if (!(r7 & 1)) goto label_0x0a635c;

label_0x0a6350: ;
    return r1;
    r8 = [TKKSConfig shared];
    r9 = [(id)r8 enabled];
    if (!r9) goto label_0x0a6350;
    r10 = [(id)r1 dailyRecoveryAttempt];
    if (r10 != 3) goto label_0x0a63b4;
    r11 = DY_SDK_CALL(CACurrentMediaTime, r10);
    r12 = [(id)r1 lastNativeSkylightRefreshReq];
    if ((d8 - d0) <= 5) goto label_0x0a63b4;
    r13 = [(id)r1 refreshExternalDaily];
    goto label_0x0a6350;
    r14 = [(id)r1 scheduleSyncSkylight];
    goto label_0x0a6350;

label_0x0a634c: ;
label_0x0a635c: ;
label_0x0a63b4: ;
    return (DYVal)DYVal();
}

// [0x0a63bc..0x0a63e0]
DYVal hook_or_fn_0x0a63bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) syncNativeSkylightMountState];
    return *(arg0 + 0x20);
}

// [0x0a63e0..0x0a6498]
DYVal hook_or_fn_0x0a63e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) overlayView];
    r2 = [(id)r1 dailyCard];
    if (!r2) goto label_0x0a6490;
    r3 = [(id)*(arg0 + 0x20) overlayView];
    r4 = [(id)r3 dailyCard];
    r5 = [(id)r4 setNativeContentHeight:arg2];
    r6 = [(id)*(arg0 + 0x20) overlayView];
    r7 = [(id)r6 relayoutHeaderAnimated:0];
    return *(arg0 + 0x20);

label_0x0a6490: ;
    return v0;
}

// [0x0a6498..0x0a65cc] // Refs: UIBezierPath, UIColor, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x0a6498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v4, v5;
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r3 = [(id)r2 setFill];
    r4 = [(id)r1 fill];
    r5 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:arg3];
    r6 = [UIImage systemImageNamed:@"face.smiling" withConfiguration:r5];
    r7 = [UIColor colorWithRed:@"face.smiling" green:r5 blue:v4 alpha:v5];
    r8 = [(id)r6 imageWithTintColor:r7 renderingMode:1];
    if (!r8) goto label_0x0a65b4;
    r9 = [(id)r8 size];
    r10 = [(id)r8 drawInRect:r7];
    return r1;

label_0x0a65b4: ;
    return (DYVal)DYVal();
}

// [0x0a65cc..0x0a65d4]
DYVal hook_or_fn_0x0a65cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] scheduleSyncSkylight];
}

// [0x0a65d4..0x0a6610]
DYVal hook_or_fn_0x0a65d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] setSkylightSyncScheduled:0];
    r2 = [arg0[0x20] skylightDataComponent];
    r3 = [arg0[0x20] syncSkylightFromComponent:r2];
    return r2;
}

// [0x0a6610..0x0a6670]
DYVal hook_or_fn_0x0a6610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg0 == 2) goto label_0x0a6648;
    r1 = [(id)arg1 isEqualToString:@"gray"];
    if ((r1 & 1)) goto label_0x0a6648;
    r2 = [(id)arg1 isEqualToString:@"disable"];
    if (!(r2 & 1)) goto label_0x0a665c;

label_0x0a6648: ;
    return 1;

label_0x0a665c: ;
    r3 = [(id)arg1 isEqualToString:@"chat_days_disable"];
    goto label_0x0a664c;

label_0x0a664c: ;
    return (DYVal)DYVal();
}

// [0x0a6670..0x0a69a8] // Refs: TKKSStreakSnapshot
DYVal hook_or_fn_0x0a6670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v0;
    if (arg0[0x58] > 0) goto label_0x0a669c;
    r1 = [arg0[0x20] length];
    if (!r1) goto label_0x0a6804;

label_0x0a669c: ;
    r2 = [arg0[0x28] streakCacheBySessionId];
    r3 = [(id)r2 objectForKeyedSubscript:arg0[0x30]];
    if (!r3) goto label_0x0a68b4;
    r4 = [(id)r3 days];
    if (r4 != arg0[0x58]) goto label_0x0a68b4;
    r5 = [(id)r3 dimmed];
    if (arg0[0x68] != r5) goto label_0x0a68b4;
    r6 = [(id)r3 nativeState];
    if (r6 != arg0[0x60]) goto label_0x0a68b4;
    r7 = [(id)r3 level];
    r8 = [((r7 == 0) ? @"" : r7) isEqualToString:((arg0[0x38] == 0) ? @"" : arg0[0x38])];
    if (!r8) goto label_0x0a68b0;
    r9 = [(id)r3 text];
    r10 = [((r9 == 0) ? @"" : r9) isEqualToString:((arg0[0x20] == 0) ? @"" : arg0[0x20])];
    if (!r10) goto label_0x0a68ac;
    r11 = [(id)r3 iconURL];
    r12 = [((r11 == 0) ? @"" : r11) isEqualToString:((arg0[0x40] == 0) ? @"" : arg0[0x40])];
    if (!r12) goto label_0x0a68a8;
    r13 = [(id)r3 iconImage];
    if ((r13 != 0) == (arg0[0x48] == 0)) goto label_0x0a68a4;
    r14 = [(id)r3 textColor];
    if (r14 == arg0[0x50]) goto label_0x0a6998;
    r15 = [(id)r3 textColor];
    r16 = [(id)r15 isEqual:arg0[0x50]];
    if (!(r16 & 1)) goto label_0x0a68b4;
    goto label_0x0a698c;

label_0x0a6804: ;
    r17 = [arg0[0x28] streakCacheBySessionId];
    r18 = [(id)r17 objectForKeyedSubscript:arg0[0x30]];
    if (!r18) goto label_0x0a689c;
    r19 = [arg0[0x28] streakCacheBySessionId];
    r20 = [(id)r19 removeObjectForKey:arg0[0x30]];
    r21 = [arg0[0x28] chatListVC];
    if (!r21) goto label_0x0a689c;
    r22 = [arg0[0x28] overlayView];
    if (!r22) goto label_0x0a689c;
    r23 = [arg0[0x28] chatListVC];
    r24 = [arg0[0x28] scheduleSyncChatListFromVC:r23];
    goto label_0x0a698c;

label_0x0a689c: ;
    return v0;

label_0x0a68b4: ;
    r25 = [[TKKSStreakSnapshot alloc] init];
    r26 = [(id)r25 setDays:arg0[0x28][0x58]];
    r27 = [(id)r25 setText:arg0[0x28][0x20]];
    r28 = [(id)r25 setIconURL:arg0[0x28][0x40]];
    r29 = [(id)r25 setIconImage:arg0[0x28][0x48]];
    r30 = [(id)r25 setTextColor:arg0[0x28][0x50]];
    r31 = [(id)r25 setLevel:arg0[0x28][0x38]];
    r32 = [(id)r25 setDimmed:arg0[0x28][0x68]];
    r33 = [(id)r25 setNativeState:arg0[0x28][0x60]];
    r34 = [arg0[0x28][0x28] streakCacheBySessionId];
    r35 = [(id)r34 setObject:r25 forKeyedSubscript:arg0[0x28][0x30]];
    r36 = [arg0[0x28][0x28] chatListVC];
    if (!r36) goto label_0x0a6988;
    r37 = [arg0[0x28][0x28] overlayView];
    if (!r37) goto label_0x0a6988;
    r38 = [arg0[0x28][0x28] chatListVC];
    r39 = [arg0[0x28][0x28] scheduleSyncChatListFromVC:r38];

label_0x0a698c: ;
    return r23;
    goto label_0x0a6984;

label_0x0a68a4: ;
label_0x0a68a8: ;
label_0x0a68ac: ;
label_0x0a68b0: ;
label_0x0a6984: ;
label_0x0a6988: ;
label_0x0a6998: ;
    return (DYVal)DYVal();
}

// [0x0a69a8..0x0a69d8]
DYVal hook_or_fn_0x0a69a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x50];
}

// [0x0a69d8..0x0a6a10]
DYVal hook_or_fn_0x0a69d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x0a6a10..0x0a6ab4] // GlobalBlock struct @ 0x73c5b8 | Refs: NSNumber
DYVal __global_block_invoke_0x0a6a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = [(id)arg2 objectForKeyedSubscript:@"ts"];
    r2 = [(id)r1 doubleValue];
    r3 = [NSNumber numberWithDouble:d0];
    r4 = [(id)arg1 objectForKeyedSubscript:@"ts"];
    r5 = [(id)r4 doubleValue];
    r6 = [NSNumber numberWithDouble:d0];
    r7 = [(id)r3 compare:r6];
    return r7;
}

// [0x0a6ab4..0x0a6c84] // Refs: TKKSSkylightAvatarItem
DYVal hook_or_fn_0x0a6ab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x0a6c68;

label_0x0a6ae0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0a6af0;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = [arg0[0x20] count];
    if (r3 >= arg0[0x30]) goto label_0x0a6c68;
    r4 = [(*v8)[0] identifier];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x0a6b48;
    r6 = [(*v8)[0] identifier];
    r7 = [arg0[0x28] containsObject:r6];
    if ((r7 & 1)) goto label_0x0a6c54;
    if (arg2) goto label_0x0a6b50;
    goto label_0x0a6b8c;
    if (!arg2) goto label_0x0a6b8c;

label_0x0a6b50: ;
    r8 = [(*v8)[0] avatarURL];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x0a6b70;
    goto label_0x0a6b8c;

label_0x0a6b70: ;
    r10 = [(*v8)[0] placeholderAvatar];
    if (!r10) goto label_0x0a6c54;
    r11 = [[TKKSSkylightAvatarItem alloc] init];
    r12 = [(*v8)[0] identifier];
    r13 = [(id)r11 setIdentifier:r12];
    r14 = [(*v8)[0] title];
    r15 = [(id)r11 setDisplayName:r14];
    r16 = [(*v8)[0] avatarURL];
    r17 = [(id)r11 setAvatarURL:r16];
    r18 = [(*v8)[0] placeholderAvatar];
    r19 = [(id)r11 setFallbackImage:r18];
    r20 = [(id)r11 setNativeModel:(*v8)[0]];
    r21 = [arg0[0x20] addObject:r11];
    r22 = [(*v8)[0] identifier];
    r23 = [(id)r22 length];
    if (!r23) goto label_0x0a6c50;
    r24 = [(*v8)[0] identifier];
    r25 = [arg0[0x28] addObject:r24];
    if ((0 + 1) < r1) goto label_0x0a6ae4;
    r26 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r26) goto label_0x0a6ae0;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0a6c80;
    return arg1;

label_0x0a6c80: ;

label_0x0a6ae4: ;
label_0x0a6af0: ;
label_0x0a6b48: ;
label_0x0a6b8c: ;
label_0x0a6c50: ;
label_0x0a6c54: ;
label_0x0a6c68: ;
    return (DYVal)DYVal();
}

// [0x0a6c84..0x0a6cbc]
DYVal hook_or_fn_0x0a6c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x0a6cb4;
    r1 = [arg0[0x20] syncChatListFromVC:*(arg0 + 0x28)];
    return *(arg0 + 0x28);

label_0x0a6cb4: ;
    return v0;
}

// [0x0a6cbc..0x0a6d50]
DYVal hook_or_fn_0x0a6cbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x0a6d48;
    if (!*(arg0 + 0x28)) goto label_0x0a6d3c;
    r1 = [(id)*(arg0 + 0x20) pendingEmptySyncGeneration];
    if (r1 != arg0[0x30]) goto label_0x0a6d48;
    r2 = [(id)*(arg0 + 0x20) setConfirmedEmptyChatList:1];
    r3 = [(id)*(arg0 + 0x20) syncChatListFromVC:*(arg0 + 0x28)];
    r4 = [(id)*(arg0 + 0x20) setConfirmedEmptyChatList:0];

label_0x0a6d3c: ;
    return *(arg0 + 0x20);

label_0x0a6d48: ;
    return v0;
}

// [0x0a6d50..0x0a6e78] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0a6d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v24;
    if (!arg1) goto label_0x0a6e6c;
    r1 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"chat"]];
    r2 = [(id)r1 count];
    if (r2 hi 11) goto label_0x0a6dbc;
    r3 = [(id)v24 convertChatModel:((r1 == 0) ? arg1 : r1) index:arg2 debugLog:((r2 hi 11) ? 0 : &local_0x8)];
    if (r2 ls 11) goto label_0x0a6de8;
    if (r3) goto label_0x0a6df0;
    goto label_0x0a6e64;
    if (!r3) goto label_0x0a6e64;

label_0x0a6df0: ;
    r4 = [(id)r3 identifier];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x0a6e64;
    r6 = [(id)r3 identifier];
    r7 = [arg0[0x30] containsObject:r6];
    if ((r7 & 1)) goto label_0x0a6e64;
    r8 = [(id)r3 identifier];
    r9 = [arg0[0x30] addObject:r8];
    r10 = [arg0[0x28] addObject:r3];
    r11 = [0 length];
    if (!r11) goto label_0x0a6e64;
    r12 = [arg0[0x38] addObject:0];
    return arg1;

label_0x0a6dbc: ;
label_0x0a6de8: ;
label_0x0a6e64: ;
label_0x0a6e6c: ;
    return (DYVal)DYVal();
}

// [0x0a6e78..0x0a6e84]
DYVal hook_or_fn_0x0a6e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 scheduleSyncChatListFromVC:arg2];
}

// [0x0a6e84..0x0a7054] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0a6e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    if (!*(arg0 + 0x28)) goto label_0x0a7014;
    if (!*(arg0 + 0x20)) goto label_0x0a7014;
    r1 = [(id)*(arg0 + 0x28) setHasRequestedLoadMore:0];
    r2 = [(id)*(arg0 + 0x28) syncChatListFromVC:*(arg0 + 0x20)];
    r3 = [(id)*(arg0 + 0x28) nativeTableViewForVC:*(arg0 + 0x20)];
    r4 = [(id)*(arg0 + 0x28) nativeTableTotalRows:r3];
    r5 = [(id)*(arg0 + 0x28) accumulatedChatsById];
    r6 = [(id)r5 count];
    if (r4 > arg0[0x30]) goto label_0x0a6f4c;
    r7 = [(id)*(arg0 + 0x28) lastLoadMoreNativeRows];
    if (r4 > r7) goto label_0x0a6f48;
    if (r6 ls arg0[0x38]) goto label_0x0a7020;
    r8 = [(id)*(arg0 + 0x28) lastLoadMoreNativeRows];
    r9 = [(id)*(arg0 + 0x28) setLastLoadMoreNativeRows:((r4 > r8) ? r4 : r8)];
    r10 = [(id)*(arg0 + 0x28) lastLoadMoreChatCount];
    r11 = [(id)*(arg0 + 0x28) setLastLoadMoreChatCount:((r6 hi r10) ? r6 : r10)];

label_0x0a6fa4: ;
    r12 = [(id)v0 setStagnantLoadMoreRounds:v2];
    r13 = [(id)*(arg0 + 0x28) autoLoadMoreSteps];
    r14 = [(id)*(arg0 + 0x28) stagnantLoadMoreRounds];
    r15 = [TKKSRuntime log:@"[LoadMore] Round %ld (wait=%.2fs): rows=%ld->%ld chats=%lu->%lu stall=%ld/%ld"];
    r16 = [(id)*(arg0 + 0x28) triggerNativeLoadMoreIfNeeded:*(arg0 + 0x20)];

label_0x0a7014: ;
    return *(arg0 + 0x20);
    r17 = [(id)*(*(arg0 + 0x28) + 0x28) lastLoadMoreChatCount];
    if (r6 hi r17) goto label_0x0a6f4c;
    r18 = [(id)*(*(arg0 + 0x28) + 0x28) stagnantLoadMoreRounds];
    goto label_0x0a6fa4;

label_0x0a6f48: ;
label_0x0a6f4c: ;
label_0x0a7020: ;
    return (DYVal)DYVal();
}

// [0x0a7054..0x0a709c]
DYVal hook_or_fn_0x0a7054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x20);
}

// [0x0a709c..0x0a70ec]
DYVal hook_or_fn_0x0a709c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x0a70e4;
    if (!*(arg0 + 0x28)) goto label_0x0a70e4;
    r1 = [(id)*(arg0 + 0x20) scheduleSyncChatListFromVC:*(arg0 + 0x28)];
    return *(arg0 + 0x20);

label_0x0a70e4: ;
    return v0;
}

// [0x0a70ec..0x0a7148] // Refs: NSValue
DYVal hook_or_fn_0x0a70ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg1) goto label_0x0a713c;
    r1 = [NSValue valueWithPointer:arg1];
    r2 = [arg0[0x20] containsObject:r1];
    if ((r2 & 1)) goto label_0x0a7138;
    r3 = [arg0[0x20] addObject:r1];
    r4 = [arg0[0x28] addObject:arg1];

label_0x0a713c: ;
    return arg1;

label_0x0a7138: ;
    return (DYVal)DYVal();
}

// [0x0a7148..0x0a71a0]
DYVal hook_or_fn_0x0a7148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) setSyncScheduled:0];
    r2 = [(id)*(arg0 + 0x20) chatListVC];
    if (!r2) goto label_0x0a7194;
    r3 = [(id)*(arg0 + 0x20) syncChatListFromVC:r2];

label_0x0a7194: ;
    return r2;
}

// [0x0a71a0..0x0a77b4] // Keys: tkks.msg.cachedDaily.v1, tkks.msg.cachedOrbit.v1 | Refs: NSMutableArray, TKKSConfig, TKKSMessageOverlayView, TKKSRuntime
DYVal hook_or_fn_0x0a71a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v1, v2, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] messageTabVC];
    if (!r1) goto label_0x0a71d4;
    goto label_0x0a71ec;

label_0x0a71d4: ;
    r2 = [arg0[0x20] chatListVC];
    if (!r2) goto label_0x0a779c;
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x0a779c;
    r4 = [arg0[0x20] overlayView];
    if (r4) goto label_0x0a7368;
    r5 = [(id)r2 view];
    r6 = [(id)r5 bounds];
    r7 = [[TKKSMessageOverlayView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = [arg0[0x20] setOverlayView:r7];
    r9 = [arg0[0x20] overlayView];
    r10 = [(id)r9 setAutoresizingMask:18];
    r11 = [arg0[0x20] overlayView];
    r12 = [(id)r11 setDelegate:arg0[0x20]];
    r13 = [arg0[0x20] loadCachedAvatarsForKey:@"tkks.msg.cachedOrbit.v1"];
    r14 = [(id)r13 count];
    if (!r14) goto label_0x0a72d0;
    r15 = [arg0[0x20] overlayView];
    r16 = [(id)r15 store];
    r17 = [(id)r16 updateWithSkylightItems:r13];

label_0x0a72d0: ;
    r18 = [arg0[0x20] loadCachedAvatarsForKey:@"tkks.msg.cachedDaily.v1"];
    r19 = [(id)r18 count];
    if (!r19) goto label_0x0a7338;
    r20 = hook_or_fn_0x0a43ec(r19, @"tkks.msg.cachedDaily.v1");
    r21 = [arg0[0x20] setActiveLoginUID:r20];
    r22 = [arg0[0x20] overlayView];
    r23 = [(id)r22 store];
    r24 = [(id)r23 updateWithDailySkylightItems:r18];
    r25 = [(id)r2 class];
    r26 = DY_SDK_CALL(NSStringFromClass, r25, r18);
    r27 = [TKKSRuntime log:@"[Overlay] Created overlay on %@"];

label_0x0a7368: ;
    r28 = [arg0[0x20] overlayView];
    r29 = [(id)r28 superview];
    r30 = [(id)r2 view];
    if (r29 == r30) goto label_0x0a7414;
    r31 = [(id)r2 view];
    r32 = [(id)r31 bounds];
    r33 = [arg0[0x20] overlayView];
    r34 = [(id)r33 setFrame:CGRectMake(d0, d1, d2, d3)];
    r35 = [(id)r2 view];
    r36 = [arg0[0x20] overlayView];
    r37 = [(id)r35 addSubview:r36];
    goto label_0x0a747c;

label_0x0a7414: ;
    r38 = [arg0[0x20] overlayView];
    r39 = [(id)r38 frame];
    r40 = [(id)r2 view];
    r41 = [(id)r40 bounds];
    r42 = DY_SDK_CALL(CGRectEqualToRect, r41);
    if ((r42 & 1)) goto label_0x0a7484;
    r43 = [(id)r2 view];
    r44 = [(id)r43 bounds];
    r45 = [arg0[0x20] overlayView];
    r46 = [(id)r45 setFrame:CGRectMake(d0, d1, d2, d3)];
    r47 = [TKKSConfig shared];
    r48 = [(id)r47 enabled];
    r49 = [arg0[0x20] overlayView];
    r50 = [(id)r49 isHidden];
    if (r48 != r50) goto label_0x0a74d8;
    r51 = [arg0[0x20] overlayView];
    r52 = [(id)r51 setHidden:v2];

label_0x0a74d8: ;
    r53 = [arg0[0x20] overlayView];
    r54 = [(id)r53 isHidden];
    if ((r54 & 1)) goto label_0x0a7794;
    r55 = [(id)r2 view];
    r56 = [(id)r55 subviews];
    r57 = [(id)r56 lastObject];
    r58 = [arg0[0x20] overlayView];
    if (r57 == r58) goto label_0x0a7584;
    r59 = [(id)r2 view];
    r60 = [arg0[0x20] overlayView];
    r61 = [(id)r59 bringSubviewToFront:r60];

label_0x0a7584: ;
    if (!r4) goto label_0x0a7590;
    if (r29 == r30) goto label_0x0a75b0;

label_0x0a7590: ;
    r62 = [arg0[0x20] overlayView];
    r63 = [(id)r62 reloadAllData];
    r64 = [arg0[0x20] scheduleSyncSkylight];

label_0x0a75b0: ;
    r65 = [arg0[0x20] chatListVC];
    if (r65) goto label_0x0a76cc;
    r66 = [arg0[0x20] messageTabVC];
    if (!r66) goto label_0x0a76d0;
    r67 = [arg0[0x20] messageTabVC];
    r68 = [NSMutableArray arrayWithObject:r67];
    r69 = [(id)r68 count];
    if (0 >= r69) goto label_0x0a76c8;
    if (0 hi 47) goto label_0x0a76c8;
    r70 = [(id)r68 objectAtIndexedSubscript:0];
    r71 = [(id)r70 class];
    r72 = DY_SDK_CALL(NSStringFromClass, r71, 0);
    r73 = [(id)r72 containsString:@"AWEIMChatListViewController"];
    if (r73) goto label_0x0a76bc;
    r74 = [(id)r70 childViewControllers];
    r75 = [(id)r74 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r75) goto label_0x0a76ac;

label_0x0a767c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a768c;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r74);
    r77 = [(id)r68 addObject:(*v8)[0]];
    if ((0 + 1) < r75) goto label_0x0a7680;
    r78 = [(id)r74 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r78) goto label_0x0a767c;
    goto label_0x0a7614;
    r79 = [arg0[0x20] setChatListVC:r70];

label_0x0a76c8: ;

label_0x0a76cc: ;

label_0x0a76d0: ;
    r80 = [arg0[0x20] chatListVC];
    if (!r80) goto label_0x0a7778;
    r81 = [arg0[0x20] overlayView];
    r82 = [(id)r81 hasLoadedNativeChatList];
    if (!r82) goto label_0x0a7750;
    r83 = [arg0[0x20] overlayView];
    r84 = [(id)r83 store];
    r85 = [(id)r84 allItems];
    r86 = [(id)r85 count];
    if (!r86) goto label_0x0a7758;
    goto label_0x0a7778;

label_0x0a7758: ;
    r87 = [arg0[0x20] chatListVC];
    r88 = [arg0[0x20] scheduleSyncChatListFromVC:r87];

label_0x0a7778: ;
    r89 = [arg0[0x20] overlayView];
    r90 = [(id)r89 syncExternalThemeBackgroundIfNeeded];

label_0x0a7794: ;
    r91 = [arg0[0x20] syncNativeSkylightMountState];
    if ((*stack_chk_guard) != v8) goto label_0x0a77b0;
    return r2;

label_0x0a77b0: ;

label_0x0a71ec: ;
label_0x0a7338: ;
label_0x0a747c: ;
label_0x0a7484: ;
label_0x0a7614: ;
label_0x0a7680: ;
label_0x0a768c: ;
label_0x0a76ac: ;
label_0x0a76bc: ;
label_0x0a7750: ;
label_0x0a779c: ;
    return (DYVal)DYVal();
}

// [0x0a77b4..0x0a78d0] // Refs: TKKSConfig
DYVal hook_or_fn_0x0a77b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    r3 = [arg0[0x20] overlayView];
    if (!r3) goto label_0x0a7880;
    r4 = [arg0[0x20] overlayView];
    r5 = [(id)r4 setHidden:r2];
    if ((r2 & 1)) goto label_0x0a78c4;
    r6 = [arg0[0x20] overlayView];
    r7 = [(id)r6 superview];
    r8 = [arg0[0x20] overlayView];
    r9 = [(id)r7 bringSubviewToFront:r8];
    r10 = [arg0[0x20] overlayView];
    r11 = [(id)r10 applyConfigChanges];
    goto label_0x0a7884;

label_0x0a7880: ;
    if (!r10) goto label_0x0a78c4;

label_0x0a7884: ;
    r12 = [arg0[0x20] attachOverlayIfPossible];
    r13 = [arg0[0x20] chatListVC];
    if (!r13) goto label_0x0a78c4;
    r14 = [arg0[0x20] chatListVC];
    r15 = [arg0[0x20] scheduleSyncChatListFromVC:r14];

label_0x0a78c4: ;
    return [arg0[0x20] syncNativeSkylightMountState];
}

// [0x0a78d0..0x0a7974]
DYVal hook_or_fn_0x0a78d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = [arg0[0x20] setDeepLoadAllManualMode:1];
    r2 = [arg0[0x20] setAutoLoadMoreSteps:0];
    r3 = [arg0[0x20] setStagnantLoadMoreRounds:0];
    r4 = [arg0[0x20] setHasRequestedLoadMore:0];
    r5 = [arg0[0x20] setAutoPrefetchCompletedOnce:0];
    r6 = [arg0[0x20] chatListVC];
    if (!r6) goto label_0x0a796c;
    r7 = [arg0[0x20] chatListVC];
    r8 = [arg0[0x20] syncChatListFromVC:r7];
    r9 = [arg0[0x20] chatListVC];
    r10 = [arg0[0x20] triggerNativeLoadMoreIfNeeded:r9];
    return r9;

label_0x0a796c: ;
    return v0;
}

// [0x0a7974..0x0a7998]
DYVal hook_or_fn_0x0a7974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) restoreNativeSkylightOffsetIfNeeded];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSMessageCoordinator

@implementation TKKSMessageCoordinator

// [0x091460..0x09167c]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [super init];
    if (!r1) goto label_0x091670;
    r2 = [[NSDateFormatter alloc] init];
    *(r1 + 0x80) = r2;
    r3 = [r1[0x80] setDateFormat:@"HH:mm"];
    r4 = [[NSDateFormatter alloc] init];
    *(r1 + 0x88) = r4;
    r5 = [r1[0x88] setDateFormat:@"MM-dd"];
    r6 = [NSMutableDictionary dictionary];
    *(r1 + 0x168) = r6;
    r7 = [NSMutableDictionary dictionary];
    *(r1 + 0x110) = r7;
    r8 = [NSMutableArray array];
    *(r1 + 0x118) = r8;
    r9 = [NSMutableDictionary dictionary];
    *(r1 + 0x120) = r9;
    r10 = [NSHashTable hashTableWithOptions:517];
    *(r1 + 0x130) = r10;
    *(r1 + 0x180) = 0x405c000000000000;
    r11 = NSNotificationCenter.defaultCenter;
    r12 = [(id)r11 addObserver:r1 selector:@selector(messageAppWillResignActive:) name:(*UIApplicationWillResignActiveNotification) object:0];
    r13 = NSNotificationCenter.defaultCenter;
    r14 = [(id)r13 addObserver:r1 selector:@selector(messageAppBecameActive:) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    r15 = [NSMutableArray array];
    *(r1 + 0x1b0) = r15;
    r16 = NSNotificationCenter.defaultCenter;
    r17 = [(id)r16 addObserver:r1 selector:@selector(handleConfigChanged) name:@"TKKSConfigDidChangeNotification" object:0];
    r18 = NSNotificationCenter.defaultCenter;
    r19 = [(id)r18 addObserver:r1 selector:@selector(refreshExternalDaily) name:@"TKKSCardRequestDailyRefreshNotification" object:0];
    r20 = NSNotificationCenter.defaultCenter;
    r21 = [(id)r20 addObserver:r1 selector:@selector(handleRequestLoadAllFriends) name:@"TKKSCardRequestLoadAllFriendsNotification" object:0];

label_0x091670: ;
    return r1;
}

// [0x09167c..0x0916c8]
- (void)saveNativeSkylightOffsetIfNeeded {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = [self nativeSkylightCollectionView];
    if (!r1) goto label_0x0916bc;
    r2 = [self nativeSkylightMounted];
    if (!r2) goto label_0x0916bc;
    r3 = [(id)r1 contentOffset];
    r4 = [self setNativeSkylightSavedOffsetX:v2];
    r5 = [self setNativeSkylightHasSavedOffset:1];

label_0x0916bc: ;
    return;
}

// [0x0916c8..0x091760]
- (void)restoreNativeSkylightOffsetIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    double d2 = 0.0, d8 = 0.0;
    r1 = [self nativeSkylightCollectionView];
    if (!r1) goto label_0x091754;
    r2 = [self nativeSkylightMounted];
    if (!r2) goto label_0x091754;
    r3 = [self nativeSkylightHasSavedOffset];
    if (!r3) goto label_0x091754;
    r4 = [(id)r1 contentSize];
    r5 = [(id)r1 bounds];
    r6 = [self nativeSkylightSavedOffsetX];
    r7 = [(id)r1 contentOffset];
    if ((d8 - d2) <= 1) goto label_0x091754;
    r8 = [self setNativeSkylightRestoring:1];
    r9 = [(id)r1 contentOffset];
    r10 = [(id)r1 setContentOffset:0 animated:v3];
    r11 = [self setNativeSkylightRestoring:0];

label_0x091754: ;
    return;
}

// [0x091760..0x0917b0]
- (BOOL)isManagedNativeSkylightCollectionView:(id)isManagedNativeSkylightCollectionView {
    DYVal r1, r2;
    r1 = [self nativeSkylightMounted];
    if (!isManagedNativeSkylightCollectionView) goto label_0x0917a0;
    if (!r1) goto label_0x0917a0;
    r2 = [self nativeSkylightCollectionView];
    return (isManagedNativeSkylightCollectionView == r2);

label_0x0917a0: ;
    return (BOOL)DYVal();
}

// [0x0917b0..0x091880]
- (BOOL)shouldBlockProgrammaticSkylightScroll:(id)shouldBlockProgrammaticSkylightScroll targetOffset:(CGPoint)targetOffset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v2;
    double d0 = 0.0, d9 = 0.0;
    r1 = [self isManagedNativeSkylightCollectionView:shouldBlockProgrammaticSkylightScroll];
    if (!r1) goto label_0x091818;
    r2 = [self nativeSkylightRestoring];
    if ((r2 & 1)) goto label_0x091818;
    r3 = [self nativeSkylightAllowRefresh];
    if ((r3 & 1)) goto label_0x091818;
    r4 = [shouldBlockProgrammaticSkylightScroll isDragging];
    if ((r4 & 1)) goto label_0x091800;
    r5 = [shouldBlockProgrammaticSkylightScroll isTracking];
    if ((r5 & 1)) goto label_0x091800;
    r6 = [shouldBlockProgrammaticSkylightScroll isDecelerating];
    if (!r6) goto label_0x09182c;
    r7 = [self setNativeSkylightSavedOffsetX:shouldBlockProgrammaticSkylightScroll];
    r8 = [self setNativeSkylightHasSavedOffset:1];
    r9 = [self setNativeSkylightLockUntil:1];

label_0x091818: ;
    return 0;

label_0x09182c: ;
    r10 = DY_SDK_CALL(CACurrentMediaTime);
    r11 = [0 nativeSkylightLockUntil];
    if (d9 hi d0) goto label_0x091864;
    r12 = [0 nativeSkylightHasSavedOffset];
    if (!r12) goto label_0x091864;
    r13 = [0 nativeSkylightSavedOffsetX];
    if (d0 ls 20) goto label_0x091878;
    r14 = [0 setNativeSkylightSavedOffsetX:v2];
    r15 = [0 setNativeSkylightHasSavedOffset:1];
    goto label_0x091818;

label_0x091878: ;
    goto label_0x09181c;

label_0x091800: ;
label_0x09181c: ;
label_0x091864: ;
    return (BOOL)DYVal();
}

// [0x091880..0x0918f0]
- (BOOL)shouldSuppressNativeSkylightAutoRefresh:(id)shouldSuppressNativeSkylightAutoRefresh {
    DYVal r1, r2, r3, r4;
    if (!shouldSuppressNativeSkylightAutoRefresh) goto label_0x0918c8;
    r1 = [self nativeSkylightView];
    if (shouldSuppressNativeSkylightAutoRefresh != r1) goto label_0x0918c8;
    r2 = [self nativeSkylightMounted];
    if (!r2) goto label_0x0918c8;
    r3 = [self nativeSkylightAllowRefresh];
    if (!(r3 & 1)) goto label_0x0918dc;

label_0x0918c8: ;
    return 0;

label_0x0918dc: ;
    r4 = [0 nativeSkylightItemCount];
    goto label_0x0918cc;

label_0x0918cc: ;
    return (BOOL)DYVal();
}

// [0x0918f0..0x0918f4]
- (void)messageAppWillResignActive:(id)messageAppWillResignActive {
    [self saveNativeSkylightOffsetIfNeeded];
    return;
}

// [0x0918f4..0x0919e4]
- (void)messageAppBecameActive:(id)messageAppBecameActive {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    r1 = [self overlayView];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x0919dc;
    r3 = [self nativeSkylightMounted];
    if (!r3) goto label_0x09199c;
    r4 = [self nativeSkylightItemCount];
    if (r4 < 16) goto label_0x09199c;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, messageAppBecameActive);
    r6 = [self setNativeSkylightLockUntil:messageAppBecameActive];
    r7 = [self restoreNativeSkylightOffsetIfNeeded];
    *&local_0x28 = /* weak */ self;
    r8 = DY_SDK_CALL(dispatch_time, 0, 0x8f0d180, messageAppBecameActive);
    r9 = DY_SDK_CALL(dispatch_after, r8, dispatch_main_q, &local_0x0);
    goto label_0x0919a8;

label_0x09199c: ;
    r10 = [self resetDailyRecovery];
    r11 = [self scheduleSyncSkylight];

label_0x0919a8: ;
    r12 = [self chatListVC];
    if (!r12) goto label_0x0919dc;
    r13 = [self chatListVC];
    r14 = [self scheduleSyncChatListFromVC:r13];

label_0x0919dc: ;
    return;
}

// [0x0919e4..0x091b28]
- (void)refreshExternalDaily {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v30, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self overlayView];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x091b04;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 enabled];
    if (!r4) goto label_0x091a8c;
    r5 = [self nativeSkylightView];
    if (r5) goto label_0x091a64;
    r6 = [self scanForNativeSkylightView];
    r7 = [self scheduleSyncSkylight];
    r8 = [self isNativeSkylightScrolling];
    if ((r8 & 1)) goto label_0x091a8c;
    r9 = DY_SDK_CALL(CACurrentMediaTime, r8, v30);
    r10 = [self lastNativeSkylightRefreshReq];
    if ((d8 - d0) <= 1) goto label_0x091a94;

label_0x091a8c: ;
    return;

label_0x091a94: ;
    r11 = [self nativeSkylightView];
    r12 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithIgnoreFrequency:");
    r13 = [(id)r11 methodSignatureForSelector:r12];
    r14 = [(id)r13 numberOfArguments];
    if (r14 != 3) goto label_0x091b00;
    r15 = [(id)r13 getArgumentTypeAtIndex:2];
    r16 = DY_SDK_CALL(memchr, "BcC", (*r15), 4);
    if (!r16) goto label_0x091b00;
    r17 = [(id)r13 methodReturnType];
    if ((*r17) != 0x76) goto label_0x091b00;
    r18 = DY_SDK_CALL(CACurrentMediaTime, r17, (*r15), 4);
    r19 = [self setLastNativeSkylightRefreshReq:4];
    r20 = objc_msgSend(r11, r12, 1);

label_0x091b04: ;
    return;
    if (w1 != 1) goto label_0x091b24;
    r21 = DY_SDK_CALL(objc_begin_catch, r11);
    r22 = DY_SDK_CALL(objc_end_catch, r21);
    goto label_0x091b00;

label_0x091b24: ;
    r23 = __Unwind_Resume();

label_0x091a64: ;
label_0x091b00: ;
    return;
}

// [0x091b28..0x091b54]
- (void)handleRequestLoadAllFriends {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x091b54..0x091c48]
- (void)resumePrefetchOnAppearIfNeeded:(id)resumePrefetchOnAppearIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v8;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    if (!r2) goto label_0x091c3c;
    if (!resumePrefetchOnAppearIfNeeded) goto label_0x091b9c;
    goto label_0x091bb4;

label_0x091b9c: ;
    r3 = [self chatListVC];
    if (!r3) goto label_0x091c38;

label_0x091bb4: ;
    r4 = DY_SDK_CALL(CACurrentMediaTime);
    r5 = [self accumulatedChatsById];
    r6 = [(id)r5 count];
    r7 = [self lastPrefetchFinishedAt];
    if (d0 ls 0.0) goto label_0x091bf8;
    r8 = [self lastPrefetchFinishedAt];
    goto label_0x091bfc;

label_0x091bf8: ;

label_0x091bfc: ;
    r9 = [self hasRequestedLoadMore];
    if (r9) goto label_0x091c38;
    if (!(v8 & 1)) goto label_0x091c38;
    r10 = [self setAutoLoadMoreSteps:0];
    r11 = [self setStagnantLoadMoreRounds:0];
    r12 = [self setAutoPrefetchCompletedOnce:0];
    r13 = [self triggerNativeLoadMoreIfNeeded:r3];

label_0x091c3c: ;
    return;

label_0x091c38: ;
    return;
}

// [0x091c48..0x091c74]
- (void)handleConfigChanged {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x091c74..0x092104] // Keys: tkks.msg.cachedDaily.owner, tkks.msg.cachedDaily.v1
- (id)loadCachedAvatarsForKey:(id)loadCachedAvatarsForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v1, v2, v30, v8;
    r1 = [loadCachedAvatarsForKey isEqualToString:@"tkks.msg.cachedDaily.v1"];
    if (!r1) goto label_0x091cf8;
    r2 = hook_or_fn_0x0a43ec(r1, v30, @"tkks.msg.cachedDaily.v1");
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 stringForKey:@"tkks.msg.cachedDaily.owner"];
    r5 = [(id)r2 length];
    if (!r5) goto label_0x0920d8;
    r6 = [(id)r2 isEqualToString:r4];
    if (!(r6 & 1)) goto label_0x0920d8;

label_0x091cf8: ;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 arrayForKey:loadCachedAvatarsForKey];
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, loadCachedAvatarsForKey);
    if (!(r10 & 1)) goto label_0x0920c8;
    r11 = [(id)r8 count];
    if (!r11) goto label_0x0920c8;
    r12 = [NSMutableArray array];
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r13) goto label_0x0920bc;

label_0x091d80: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x091d94;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x091d94: ;
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x0920a4;
    r17 = [v8[0] objectForKeyedSubscript:@"avatarURL"];
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"avatarURL");
    if (!(r19 & 1)) goto label_0x091de8;
    r20 = [v8[0] objectForKeyedSubscript:@"avatarURL"];
    r21 = [v8[0] objectForKeyedSubscript:@"displayName"];
    r22 = [NSString class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, @"displayName");
    if (!(r23 & 1)) goto label_0x091e20;
    r24 = [v8[0] objectForKeyedSubscript:@"displayName"];
    goto label_0x091e24;

label_0x091e20: ;
    r25 = [v8[0] objectForKeyedSubscript:@"isSystemShortcut"];
    r26 = [(id)r25 boolValue];
    r27 = [0 length];
    if (!r27) goto label_0x09208c;
    r28 = [(id)r20 length];
    if (((r28 != 0) & 1)) goto label_0x091e70;
    r29 = [loadCachedAvatarsForKey isEqualToString:@"tkks.msg.cachedDaily.v1"];
    if (!r29) goto label_0x09208c;
    r30 = [[TKKSSkylightAvatarItem alloc] init];
    r31 = [v8[0] objectForKeyedSubscript:@"identifier"];
    r32 = [NSString class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r32, @"identifier");
    if (!(r33 & 1)) goto label_0x091ec4;
    r34 = [v8[0] objectForKeyedSubscript:@"identifier"];

label_0x091ec4: ;
    r35 = [(id)r30 setIdentifier:v2];
    if (!(r33 & 1)) goto label_0x091ed4;
    r36 = [(id)r30 setDisplayName:0];
    r37 = [(id)r30 setAvatarURL:r20];
    r38 = [v8[0] objectForKeyedSubscript:@"uid"];
    r39 = [NSString class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r39, @"uid");
    if (!(r40 & 1)) goto label_0x091f2c;
    r41 = [v8[0] objectForKeyedSubscript:@"uid"];
    goto label_0x091f30;

label_0x091f2c: ;

label_0x091f30: ;
    r42 = [(id)r30 setUid:v2];
    if (!(r40 & 1)) goto label_0x091f48;
    r43 = [v8[0] objectForKeyedSubscript:@"secUid"];
    r44 = [NSString class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r43, r44, @"secUid");
    if (!(r45 & 1)) goto label_0x091f84;
    r46 = [v8[0] objectForKeyedSubscript:@"secUid"];
    goto label_0x091f88;

label_0x091f84: ;

label_0x091f88: ;
    r47 = [(id)r30 setSecUid:v2];
    if (!(r45 & 1)) goto label_0x091fa0;
    r48 = [v8[0] objectForKeyedSubscript:@"conversationID"];
    r49 = [NSString class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r49, @"conversationID");
    if (!(r50 & 1)) goto label_0x091fe0;
    r51 = [v8[0] objectForKeyedSubscript:@"conversationID"];
    goto label_0x091fe4;

label_0x091fe0: ;

label_0x091fe4: ;
    r52 = [(id)r30 setConversationID:v2];
    if (!(r50 & 1)) goto label_0x091ff4;
    if (!r26) goto label_0x092064;
    r53 = [0 isEqualToString:@"状态设置"];
    if (!r53) goto label_0x092068;
    r54 = [(id)r20 length];
    if (r54) goto label_0x092070;
    r55 = [self cachedStatusShortcutIcon];
    if (r55) goto label_0x09204c;
    r56 = [self defaultStatusShortcutIcon];

label_0x09204c: ;
    r57 = [(id)r30 setFallbackImage:v2];
    if (r55) goto label_0x09205c;
    goto label_0x092070;

label_0x092064: ;

label_0x092068: ;

label_0x092070: ;
    r58 = [(id)r30 setIsSystemShortcut:r26];
    r59 = [(id)r12 addObject:r30];
    if ((0 + 1) < r13) goto label_0x091d88;
    r60 = [(id)r8 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r60) goto label_0x091d80;
    goto label_0x0920d0;
    goto label_0x0920e8;
    if ((*stack_chk_guard) != NSArray0__struct) goto label_0x092100;
    return NSArray0__struct;

label_0x092100: ;

label_0x091d88: ;
label_0x091de8: ;
label_0x091e24: ;
label_0x091e70: ;
label_0x091ed4: ;
label_0x091f48: ;
label_0x091fa0: ;
label_0x091ff4: ;
label_0x09205c: ;
label_0x09208c: ;
label_0x0920a4: ;
label_0x0920bc: ;
label_0x0920c8: ;
label_0x0920d0: ;
label_0x0920d8: ;
label_0x0920e8: ;
    return (id)DYVal();
}

// [0x092104..0x092504] // Keys: tkks.msg.cachedDaily.owner, tkks.msg.cachedDaily.v1
- (void)saveCachedAvatars:(id)saveCachedAvatars forKey:(id)forKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x30, local_0x70, local_0xa8, local_0xe0;
    DYVal stack_chk_guard, v0, v1, v8;
    r1 = saveCachedAvatars.count;
    if (!r1) goto label_0x0924e8;
    r2 = [forKey isEqualToString:@"tkks.msg.cachedDaily.v1"];
    r3 = [NSMutableArray array];
    r4 = [saveCachedAvatars countByEnumeratingWithState:&local_0x30 objects:&local_0xe0 count:16];
    if (!r4) goto label_0x092420;

label_0x09217c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x092190;
    r5 = DY_SDK_CALL(objc_enumerationMutation, saveCachedAvatars);

label_0x092190: ;
    r6 = [v8[0] displayName];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x092408;
    if (!r2) goto label_0x0921fc;
    r8 = [v8[0] identifier];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x092214;
    r10 = [v8[0] identifier];
    r11 = [(id)r10 hasPrefix:@"vm:"];
    if (!(r11 & 1)) goto label_0x092270;
    goto label_0x092408;

label_0x0921fc: ;
    r12 = [(id)v0 displayName];
    r13 = [(id)r12 isEqualToString:@"抖音会话"];
    if (!(r13 & 1)) goto label_0x09221c;
    goto label_0x092408;

label_0x09221c: ;
    r14 = [v8[0] displayName];
    r15 = [(id)r14 isEqualToString:@"群聊"];
    if ((r15 & 1)) goto label_0x092408;
    r16 = [v8[0] avatarURL];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x092260;
    goto label_0x092270;

label_0x092260: ;
    r18 = [v8[0] isSystemShortcut];
    if (!(r18 & 1)) goto label_0x092408;

label_0x092270: ;
    r19 = [v8[0] identifier];
    r20 = [v8[0] displayName];
    r21 = [v8[0] avatarURL];
    r22 = [v8[0] uid];
    r23 = [v8[0] secUid];
    r24 = [v8[0] conversationID];
    r25 = [v8[0] isSystemShortcut];
    r26 = [NSNumber numberWithBool:r25];
    r27 = [NSDictionary dictionaryWithObjects:&local_0xa8 forKeys:&local_0x70 count:7];
    r28 = [(id)r3 addObject:r27];
    if ((r2 & 1)) goto label_0x092408;
    r29 = [(id)r3 count];
    if (r29 hi 13) goto label_0x092420;
    if ((0 + 1) < r4) goto label_0x092184;
    r30 = [saveCachedAvatars countByEnumeratingWithState:&local_0x30 objects:&local_0xe0 count:16];
    if (r30) goto label_0x09217c;
    r31 = [(id)r3 count];
    if (!r31) goto label_0x0924e4;
    r32 = [@selector(iconOnlyMode) isEqualToString:@"tkks.msg.cachedDaily.v1"];
    if (!r32) goto label_0x0924c4;
    r33 = hook_or_fn_0x0a43ec(r32, @"tkks.msg.cachedDaily.v1", &local_0xe0);
    r34 = [(id)r33 length];
    if (!r34) goto label_0x0924e0;
    r35 = [(id)r2 activeLoginUID];
    r36 = [(id)r35 length];
    if (!r36) goto label_0x092498;
    r37 = [(id)r2 activeLoginUID];
    r38 = [(id)r37 isEqualToString:r33];
    if (r38) goto label_0x09249c;
    goto label_0x0924e0;

label_0x09249c: ;
    r39 = NSUserDefaults.standardUserDefaults;
    r40 = [(id)r39 setObject:r33 forKey:@"tkks.msg.cachedDaily.owner"];

label_0x0924c4: ;
    r41 = NSUserDefaults.standardUserDefaults;
    r42 = [(id)r41 setObject:r3 forKey:@selector(iconOnlyMode)];
    if ((*stack_chk_guard) != v8) goto label_0x092500;
    return;

label_0x092500: ;

label_0x092184: ;
label_0x092214: ;
label_0x092408: ;
label_0x092420: ;
label_0x092498: ;
label_0x0924e0: ;
label_0x0924e4: ;
label_0x0924e8: ;
    return;
}

// [0x092504..0x092554]
- (void)attachOverlayIfPossible {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x092544;
    (&local_0x8[0x10])(&local_0x8, _cmd);
    return;
    goto label_0x092548;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;

label_0x092544: ;
label_0x092548: ;
    return;
}

// [0x092554..0x0925c4]
- (void)scheduleSyncChatListFromVC:(id)scheduleSyncChatListFromVC {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    if (!scheduleSyncChatListFromVC) goto label_0x0925b8;
    r1 = [self setChatListVC:scheduleSyncChatListFromVC];
    r2 = [self syncScheduled];
    if ((r2 & 1)) goto label_0x0925b8;
    r3 = [self setSyncScheduled:1];
    *&local_0x28 = /* weak */ self;
    r4 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00, 1);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x0);
    return;

label_0x0925b8: ;
    return;
}

// [0x0925c4..0x092930]
- (id)collectPaginationHoldersForVC:(id)collectPaginationHoldersForVC tableView:(id)tableView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x118, local_0x148, local_0x150, local_0x1d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSMutableArray array];
    r2 = [NSMutableSet set];
    r3 = [tableView dataSource];
    if (!r3) goto label_0x09268c;
    r4 = [tableView dataSource];
    r5 = (&local_0x118[0x10])(&local_0x118, r4, collectPaginationHoldersForVC, tableView);

label_0x09268c: ;
    r6 = [tableView delegate];
    if (!r6) goto label_0x0926c8;
    r7 = [tableView delegate];
    r8 = (&local_0x118[0x10])(&local_0x118, r7);

label_0x0926c8: ;
    if (!collectPaginationHoldersForVC) goto label_0x0926d8;
    return (&local_0x118[0x10])(&local_0x118, collectPaginationHoldersForVC);

label_0x0926d8: ;
    r9 = [self messageTabVC];
    if (!r9) goto label_0x092790;
    r10 = [self messageTabVC];
    r11 = (&local_0x118[0x10])(&local_0x118, r10);
    r12 = [self messageTabVC];
    r13 = [(id)r12 childViewControllers];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r14) goto label_0x09278c;

label_0x092754: ;
    if ((*v8) == (*&local_0x118[0x10])) goto label_0x092764;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x092764: ;
    r16 = (&local_0x118[0x10])(&local_0x118, v8[0]);
    if ((0 + 1) < r14) goto label_0x092758;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x092754;

label_0x092790: ;
    r18 = [(id)r1 copy];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d0 count:16];
    if (!r19) goto label_0x0928e8;

label_0x0927d8: ;

label_0x0927dc: ;
    if ((*v8) == (*v8)) goto label_0x0927ec;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x0927ec: ;
    r21 = [@[@"chatListDataController", @"dataController", @"listDataController", @"chatDataSource", @"chatListDataSource", @"officialDataSource", @"viewModel", @"dataManager", @"manager", @"datasource", @"dataSource"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r21) goto label_0x0928cc;

label_0x092810: ;
    if ((*v8) == (*v8)) goto label_0x092820;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"chatListDataController", @"dataController", @"listDataController", @"chatDataSource", @"chatListDataSource", @"officialDataSource", @"viewModel", @"dataManager", @"manager", @"datasource", @"dataSource"]);

label_0x092820: ;
    r23 = [NSArray arrayWithObjects:&local_0x148 count:1];
    r24 = [TKKSRuntime safeObjectFrom:v8[0] selectors:r23];
    if (!r24) goto label_0x0928b0;
    r25 = [NSArray class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, v8[0], r23);
    if ((r26 & 1)) goto label_0x0928b0;
    r27 = [NSDictionary class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r27, v8[0], r23);
    if ((r28 & 1)) goto label_0x0928b0;
    r29 = [NSString class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r29, v8[0], r23);
    if ((r30 & 1)) goto label_0x0928b0;
    r31 = [NSNumber class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r31, v8[0], r23);
    if ((r32 & 1)) goto label_0x0928b0;
    return (&local_0x118[0x10])(&local_0x118, r24, v8[0], r23);
    if ((0 + 1) < r21) goto label_0x092814;
    r33 = [@[@"chatListDataController", @"dataController", @"listDataController", @"chatDataSource", @"chatListDataSource", @"officialDataSource", @"viewModel", @"dataManager", @"manager", @"datasource", @"dataSource"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r33) goto label_0x092810;

label_0x0928cc: ;
    if ((r23 + 1) < v8) goto label_0x0927dc;
    r34 = [(id)r18 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d0 count:16];
    if (r34) goto label_0x0927d8;

label_0x0928e8: ;
    if ((*stack_chk_guard) != v8) goto label_0x09292c;
    return r1;

label_0x09292c: ;

label_0x092758: ;
label_0x09278c: ;
label_0x092814: ;
label_0x0928b0: ;
    return (id)DYVal();
}

// [0x092930..0x092a50]
- (id)nativeTableViewForVC:(id)nativeTableViewForVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [TKKSRuntime safeObjectFrom:nativeTableViewForVC selectors:@[@"tableView"]];
    r2 = [UITableView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, nativeTableViewForVC, @[@"tableView"]);
    if (!(r3 & 1)) goto label_0x092988;
    goto label_0x092a34;
    r4 = [nativeTableViewForVC isViewLoaded];
    if (!r4) goto label_0x092a30;
    r5 = nativeTableViewForVC.view;
    r6 = [NSMutableArray arrayWithObject:r5];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x092a2c;
    r8 = [(id)r6 firstObject];
    r9 = [(id)r6 removeObjectAtIndex:0];
    r10 = [UITableView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r10, 0, @[@"tableView"]);
    if (!(r11 & 1)) goto label_0x092a0c;
    r12 = [self overlayView];
    if (r8 != r12) goto label_0x092a48;

label_0x092a0c: ;
    r13 = [(id)r8 subviews];
    r14 = [(id)r6 addObjectsFromArray:r13];
    goto label_0x0929bc;

label_0x092a30: ;
    return 0;
    goto label_0x092a34;

label_0x092988: ;
label_0x0929bc: ;
label_0x092a2c: ;
label_0x092a34: ;
label_0x092a48: ;
    return (id)DYVal();
}

// [0x092a50..0x092aa4]
- (NSInteger)nativeTableTotalRows:(id)nativeTableTotalRows {
    DYVal r1, r2;
    DYVal v22;
    if (!nativeTableTotalRows) goto label_0x092a90;
    r1 = [nativeTableTotalRows numberOfSections];

label_0x092a74: ;
    if (v22 == 0) goto label_0x092a94;
    r2 = [nativeTableTotalRows numberOfRowsInSection:0];
    goto label_0x092a74;

label_0x092a90: ;
    return 0;

label_0x092a94: ;
    return (NSInteger)DYVal();
}

// [0x092aa4..0x092bfc]
- (BOOL)nativeHasMoreChatsForVC:(id)nativeHasMoreChatsForVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!nativeHasMoreChatsForVC) goto label_0x092b04;
    r1 = [self nativeTableViewForVC:nativeHasMoreChatsForVC];
    if (!r1) goto label_0x092b0c;
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"mj_footer", @"awe_footer", @"loadMoreFooter"]];
    if (!r2) goto label_0x092b14;
    goto label_0x092b2c;

label_0x092b04: ;
    goto label_0x092be0;

label_0x092b0c: ;
    goto label_0x092b50;

label_0x092b14: ;
    r3 = [(id)r1 tableFooterView];
    if (!r3) goto label_0x092b50;

label_0x092b2c: ;
    r4 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"state"] defaultValue:0];
    if (r4 != 5) goto label_0x092b50;
    goto label_0x092bd8;
    r5 = [0 collectPaginationHoldersForVC:nativeHasMoreChatsForVC tableView:r1];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x092bb4;

label_0x092b7c: ;
    if ((*v8) == (*v8)) goto label_0x092b8c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [TKKSRuntime safeBoolFrom:(*v8)[0] selectors:@[@"hasMore", @"hasMoreData", @"hasMoreChats", @"canLoadMore", @"canLoadMoreForChatListTarget"] defaultValue:0];
    if ((r8 & 1)) goto label_0x092bd0;
    if ((0 + 1) < r6) goto label_0x092b80;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x092b7c;
    r10 = [0 autoPrefetchCompletedOnce];
    if (!r10) goto label_0x092bd4;
    r11 = [0 deepLoadAllManualMode];
    goto label_0x092bd8;

label_0x092bd4: ;
    if ((*stack_chk_guard) != v8) goto label_0x092bf8;
    return 1;

label_0x092bf8: ;

label_0x092b50: ;
label_0x092b80: ;
label_0x092b8c: ;
label_0x092bb4: ;
label_0x092bd0: ;
label_0x092bd8: ;
label_0x092be0: ;
    return (BOOL)DYVal();
}

// [0x092bfc..0x09339c]
- (BOOL)triggerSingleNativePaginationForVC:(id)triggerSingleNativePaginationForVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x258, local_0x2d8, local_0x30, local_0x358, local_0x3d8, local_0x458, local_0x4d8;
    DYVal local_0x60, local_0x68, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v8, w1;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    if (!triggerSingleNativePaginationForVC) goto label_0x093324;
    if (!r2) goto label_0x093324;
    r3 = [(id)r1 nativeTableViewForVC:triggerSingleNativePaginationForVC];
    if (!r3) goto label_0x092f18;
    r4 = [NSMutableArray array];
    r5 = [@[@"mj_footer", @"awe_footer", @"loadMoreFooter", @"footer", @"tableFooterView"] countByEnumeratingWithState:&local_0x1f0 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x092d30;

label_0x092ca4: ;

label_0x092ca8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x092cb8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"mj_footer", @"awe_footer", @"loadMoreFooter", @"footer", @"tableFooterView"]);

label_0x092cb8: ;
    r7 = [NSArray arrayWithObjects:(v29 - 0xf8) count:1];
    r8 = [TKKSRuntime safeObjectFrom:r3 selectors:r7];
    if (!r8) goto label_0x092d10;
    r9 = [(id)r4 containsObject:r8];
    if ((r9 & 1)) goto label_0x092d10;
    r10 = [(id)r4 addObject:r8];
    if ((0 + 1) < r5) goto label_0x092ca8;
    r11 = [@[@"mj_footer", @"awe_footer", @"loadMoreFooter", @"footer", @"tableFooterView"] countByEnumeratingWithState:&local_0x1f0 objects:(v29 - 0xf0) count:16];
    if (r11) goto label_0x092ca4;
    r12 = [(id)r3 subviews];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x4d8 count:16];
    if (!r13) goto label_0x092dfc;

label_0x092d7c: ;

label_0x092d80: ;
    if ((*v8) == (*v8[0])) goto label_0x092d90;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x092d90: ;
    r15 = [v8[0] class];
    r16 = DY_SDK_CALL(NSStringFromClass, r15);
    r17 = [(id)r16 containsString:@"Footer"];
    if ((r17 & 1)) goto label_0x092dcc;
    r18 = [(id)r16 containsString:@"LoadMore"];
    if ((r18 & 1)) goto label_0x092dcc;
    r19 = [(id)r16 containsString:@"Refresh"];
    if (!r19) goto label_0x092ddc;

label_0x092dcc: ;
    r20 = [(id)r4 containsObject:v8[0]];
    if ((r20 & 1)) goto label_0x092ddc;
    r21 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r13) goto label_0x092d80;
    r22 = [(id)r12 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x4d8 count:16];
    if (r22) goto label_0x092d7c;
    r23 = [(id)r4 countByEnumeratingWithState:&local_0x170 objects:&local_0x458 count:16];
    if (!r23) goto label_0x092f24;

label_0x092e30: ;

label_0x092e34: ;
    if ((*v8) == (*v8)) goto label_0x092e44;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x092e44: ;
    r25 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"state"] defaultValue:0];
    if (r25 == 5) goto label_0x092ef8;
    if (r25 == 3) goto label_0x092ef4;
    r26 = [@[@"beginRefreshing", @"executeRefreshingCallback", @"startLoading", @"triggerLoadMore"] countByEnumeratingWithState:&local_0x130 objects:&local_0x3d8 count:16];
    if (!r26) goto label_0x092ef8;

label_0x092e8c: ;

label_0x092e90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x092ea0;
    r27 = DY_SDK_CALL(objc_enumerationMutation, @[@"beginRefreshing", @"executeRefreshingCallback", @"startLoading", @"triggerLoadMore"]);

label_0x092ea0: ;
    r28 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r28);
    if (!(r29 & 1)) goto label_0x092ecc;
    r30 = [v8[0] class];
    r31 = DY_SDK_CALL(class_getInstanceMethod, r30, r28);
    if (!r31) goto label_0x092ecc;
    r32 = DY_SDK_CALL(method_getNumberOfArguments, r31, r28);
    if (r32 == 2) goto label_0x092eec;
    if ((0 + 1) < r26) goto label_0x092e90;
    r33 = [@[@"beginRefreshing", @"executeRefreshingCallback", @"startLoading", @"triggerLoadMore"] countByEnumeratingWithState:&local_0x130 objects:&local_0x3d8 count:16];
    if (r33) goto label_0x092e8c;
    goto label_0x092ef8;
    r34 = objc_msgSend(v8[0], r28, &local_0x130);
    if ((0 + 1) < r23) goto label_0x092e34;
    r35 = [(id)r4 countByEnumeratingWithState:&local_0x170 objects:&local_0x458 count:16];
    if (r35) goto label_0x092e30;
    goto label_0x092f28;

label_0x092f18: ;
    goto label_0x092f34;

label_0x092f24: ;

label_0x092f34: ;
    r36 = [(id)v0 collectPaginationHoldersForVC:v2 tableView:v3];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0xf0 objects:&local_0x358 count:16];
    if (!r37) goto label_0x093190;

label_0x092f84: ;

label_0x092f88: ;
    if ((*v8) == (*v8)) goto label_0x092f98;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);

label_0x092f98: ;
    r39 = [@[@"loadMore", @"loadMoreData", @"loadMoreChats", @"loadMoreConversations", @"loadMoreChatList", @"fetchMore", @"fetchMoreData", @"fetchMoreChats", @"loadNextPage", @"triggerLoadMore", @"loadMoreDataIfNeed", @"p_loadMoreData"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x2d8 count:16];
    if (!r39) goto label_0x093020;

label_0x092fbc: ;
    if ((*v8) == (*v8)) goto label_0x092fcc;
    r40 = DY_SDK_CALL(objc_enumerationMutation, @[@"loadMore", @"loadMoreData", @"loadMoreChats", @"loadMoreConversations", @"loadMoreChatList", @"fetchMore", @"fetchMoreData", @"fetchMoreChats", @"loadNextPage", @"triggerLoadMore", @"loadMoreDataIfNeed", @"p_loadMoreData"]);
    r41 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r42 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r41);
    if (!(r42 & 1)) goto label_0x092ff4;
    r43 = [v8[0] class];
    r44 = DY_SDK_CALL(class_getInstanceMethod, r43, r41);
    if (!r44) goto label_0x092ff4;
    r45 = DY_SDK_CALL(method_getNumberOfArguments, r44, r41);
    if (r45 == 2) goto label_0x093014;
    if ((0 + 1) < r39) goto label_0x092fc0;
    r46 = [@[@"loadMore", @"loadMoreData", @"loadMoreChats", @"loadMoreConversations", @"loadMoreChatList", @"fetchMore", @"fetchMoreData", @"fetchMoreChats", @"loadNextPage", @"triggerLoadMore", @"loadMoreDataIfNeed", @"p_loadMoreData"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x2d8 count:16];
    if (r46) goto label_0x092fbc;
    goto label_0x093020;
    r47 = objc_msgSend(v8[0], r41, &local_0xb0);
    r48 = [@[@"loadRemainingChatListWithCompletion:", @"loadMoreWithCompletion:", @"loadMoreDataWithCompletion:", @"fetchMoreWithCompletion:", @"loadMoreChatsWithCompletion:"] countByEnumeratingWithState:&local_0x70 objects:&local_0x258 count:16];
    if (!r48) goto label_0x093148;

label_0x09303c: ;
    if ((*v8) == (*1)) goto label_0x09304c;
    r49 = DY_SDK_CALL(objc_enumerationMutation, @[@"loadRemainingChatListWithCompletion:", @"loadMoreWithCompletion:", @"loadMoreDataWithCompletion:", @"fetchMoreWithCompletion:", @"loadMoreChatsWithCompletion:"]);
    r50 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r51 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r50);
    if (!(r51 & 1)) goto label_0x0930ac;
    r52 = [v8[0] class];
    r53 = DY_SDK_CALL(class_getInstanceMethod, r52, r50);
    if (!r53) goto label_0x0930ac;
    r54 = DY_SDK_CALL(method_getNumberOfArguments, r53, r50);
    if (r54 != 3) goto label_0x0930ac;
    r55 = DY_SDK_CALL(method_getArgumentType, r53, 2, &local_0x230, 32);
    if ((*v8) != 64) goto label_0x0930ac;
    if ((*v8) == 63) goto label_0x0930cc;
    if ((0 + 1) < r48) goto label_0x093040;
    r56 = [@[@"loadRemainingChatListWithCompletion:", @"loadMoreWithCompletion:", @"loadMoreDataWithCompletion:", @"fetchMoreWithCompletion:", @"loadMoreChatsWithCompletion:"] countByEnumeratingWithState:&local_0x70 objects:&local_0x258 count:16];
    if (r56) goto label_0x09303c;
    goto label_0x093148;

label_0x0930cc: ;
    *&local_0x68 = /* weak */ self;
    *&local_0x60 = /* weak */ triggerSingleNativePaginationForVC;
    r57 = objc_msgSend(v8[0], r50, &local_0x30);
    if ((0 + 1) < r37) goto label_0x092f88;
    goto label_0x09317c;
    if (r50 != 1) goto label_0x093348;
    r58 = DY_SDK_CALL(objc_begin_catch, &local_0x68, r50, &local_0x30);
    r59 = DY_SDK_CALL(objc_end_catch, r58, r50, &local_0x30);
    goto label_0x093130;
    if (r50 != 1) goto label_0x093398;
    r60 = DY_SDK_CALL(objc_begin_catch, r59, r50, &local_0x30);
    r61 = DY_SDK_CALL(objc_end_catch, r60, r50, &local_0x30);
    goto label_0x093020;

label_0x09317c: ;
    r62 = [(id)r36 countByEnumeratingWithState:&local_0xf0 objects:&local_0x358 count:16];
    if (r62) goto label_0x092f84;

label_0x093190: ;
    if (((r3 == 0) & 1)) goto label_0x09331c;
    r63 = [(id)r3 numberOfSections];

label_0x0931ac: ;
    if (r63 <= 0) goto label_0x093200;
    r64 = [(id)r3 numberOfRowsInSection:(r63 - 1)];
    if (r63 < 0) goto label_0x0931ac;
    r65 = [NSIndexPath indexPathForRow:(r64 - 1) inSection:(r63 - 1)];
    if (!r65) goto label_0x09320c;
    r66 = [(id)r3 scrollToRowAtIndexPath:r65 atScrollPosition:3 animated:0];
    r67 = [(id)r3 layoutIfNeeded];
    goto label_0x093210;

label_0x093200: ;
    goto label_0x093210;

label_0x09320c: ;
    r68 = [(id)r3 contentSize];
    r69 = [(id)r3 bounds];
    r70 = [(id)r3 setContentOffset:0 animated:v3];
    r71 = [(id)r3 layoutIfNeeded];
    r72 = [(id)r3 setContentOffset:0 animated:v3];
    r73 = [(id)r3 layoutIfNeeded];
    r74 = [(id)r3 delegate];
    if (((r74 == 0) ? 0 : 0) != 1) goto label_0x0932c0;
    r75 = DY_SDK_CALL(objc_opt_respondsToSelector, r74, @selector(tableView:willDisplayCell:forRowAtIndexPath:), 0);
    if (!(r75 & 1)) goto label_0x0932c4;
    r76 = [(id)r3 cellForRowAtIndexPath:0];
    if (!r76) goto label_0x0932b4;
    r77 = [(id)r74 tableView:r3 willDisplayCell:r76 forRowAtIndexPath:0];
    goto label_0x0932c4;

label_0x0932c0: ;
    if (!r74) goto label_0x093310;

label_0x0932c4: ;
    r78 = DY_SDK_CALL(objc_opt_respondsToSelector, r74, @selector(scrollViewDidScroll:));
    if (!(r78 & 1)) goto label_0x0932dc;
    r79 = [(id)r74 scrollViewDidScroll:r3];

label_0x0932dc: ;
    r80 = DY_SDK_CALL(objc_opt_respondsToSelector, r74, @selector(scrollViewDidEndDragging:willDecelerate:));
    if (!(r80 & 1)) goto label_0x0932f8;
    r81 = [(id)r74 scrollViewDidEndDragging:r3 willDecelerate:0];

label_0x0932f8: ;
    r82 = DY_SDK_CALL(objc_opt_respondsToSelector, r74, @selector(scrollViewDidEndDecelerating:));
    if (!(r82 & 1)) goto label_0x093310;
    r83 = [(id)r74 scrollViewDidEndDecelerating:r3];
    if ((*stack_chk_guard) != 1) goto label_0x093344;
    return triggerSingleNativePaginationForVC;

label_0x093344: ;

label_0x093348: ;
    goto label_0x093398;
    goto label_0x093380;
    goto label_0x093380;
    goto label_0x093380;
    goto label_0x093380;
    goto label_0x093380;
    goto label_0x093380;
    goto label_0x093380;
    goto label_0x093380;
    if (w1 != 1) goto label_0x093398;
    r84 = DY_SDK_CALL(objc_begin_catch, &local_0x68);
    r85 = DY_SDK_CALL(objc_end_catch, r84);
    goto label_0x09331c;
    r86 = __Unwind_Resume(r85);

label_0x092d10: ;
label_0x092d30: ;
label_0x092ddc: ;
label_0x092dfc: ;
label_0x092ecc: ;
label_0x092eec: ;
label_0x092ef4: ;
label_0x092ef8: ;
label_0x092f28: ;
label_0x092fc0: ;
label_0x092fcc: ;
label_0x092ff4: ;
label_0x093014: ;
label_0x093020: ;
label_0x093040: ;
label_0x09304c: ;
label_0x0930ac: ;
label_0x093130: ;
label_0x093148: ;
label_0x093210: ;
label_0x0932b4: ;
label_0x093310: ;
label_0x09331c: ;
label_0x093324: ;
label_0x093380: ;
label_0x093398: ;
    return (BOOL)DYVal();
}

// [0x09339c..0x0936a4]
- (void)triggerNativeLoadMoreIfNeeded:(id)triggerNativeLoadMoreIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x50, local_0x58;
    DYVal v2, v3, v30;
    double d1 = 0.0, d8 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    if (!triggerNativeLoadMoreIfNeeded) goto label_0x093548;
    if (!r2) goto label_0x093548;
    r3 = [self nativeTableViewForVC:triggerNativeLoadMoreIfNeeded];
    r4 = [self nativeHasMoreChatsForVC:triggerNativeLoadMoreIfNeeded];
    r5 = [TKKSCardDataBus shared];
    r6 = [(id)r5 setHasMoreFriends:r4];
    r7 = [self deepLoadAllManualMode];
    r8 = [self deepLoadAllManualMode];
    r9 = [self deepLoadAllManualMode];
    if (!r4) goto label_0x0934e0;
    r10 = [self hasRequestedLoadMore];
    if ((r10 & 1)) goto label_0x0934e0;
    r11 = [self autoLoadMoreSteps];
    if (r11 >= ((r7 != 0) ? 60 : 28)) goto label_0x0934e0;
    r12 = [self stagnantLoadMoreRounds];
    if (r12 >= ((r8 == 0) ? 4 : (4 + 1))) goto label_0x0934e0;
    r13 = [self accumulatedChatsById];
    r14 = [(id)r13 count];
    if (r14 >= ((r9 != 0) ? 0xbb8 : 0x5dc)) goto label_0x0934e0;
    r15 = [self autoLoadMoreSteps];
    if (r15) goto label_0x093590;
    r16 = DY_SDK_CALL(CACurrentMediaTime, r15, v30, r4);
    r17 = [self deepLoadAllManualMode];
    if ((r17 & 1)) goto label_0x0934cc;
    r18 = [self autoPrefetchCompletedOnce];
    if (!r18) goto label_0x0934cc;
    r19 = [self lastAutoPrefetchStart];
    if ((d8 - triggerNativeLoadMoreIfNeeded) > 12) goto label_0x093544;
    r20 = [self setLastAutoPrefetchStart:r4];
    if (!r3) goto label_0x093554;
    r21 = [(id)r3 contentOffset];
    goto label_0x093558;

label_0x0934e0: ;
    r22 = [self hasRequestedLoadMore];
    if ((r22 & 1)) goto label_0x093544;
    r23 = [TKKSCardDataBus shared];
    r24 = [(id)r23 setSyncingFriends:0];
    r25 = [self setAutoPrefetchCompletedOnce:1];
    r26 = [self setDeepLoadAllManualMode:0];
    r27 = DY_SDK_CALL(CACurrentMediaTime, r26, 0);
    r28 = [self setLastPrefetchFinishedAt:0];
    if (!r3) goto label_0x093544;
    r29 = [(id)r3 contentOffset];
    if (d1 <= 0.0) goto label_0x093544;
    r30 = [self savedNativeTableOffset];
    r31 = [(id)r3 setContentOffset:0 animated:v3];
    return;

label_0x093558: ;
    r32 = [self setSavedNativeTableOffset:v2];
    r33 = [self nativeTableTotalRows:r3];
    r34 = [self setLastLoadMoreNativeRows:r33];
    r35 = [self accumulatedChatsById];
    r36 = [(id)r35 count];
    r37 = [self setLastLoadMoreChatCount:r36];
    r38 = [self setHasRequestedLoadMore:1];
    r39 = [self autoLoadMoreSteps];
    r40 = [self setAutoLoadMoreSteps:(r39 + 1)];
    r41 = [TKKSCardDataBus shared];
    r42 = [(id)r41 setSyncingFriends:1];
    r43 = [self nativeTableTotalRows:r3];
    r44 = [self accumulatedChatsById];
    r45 = [(id)r44 count];
    r46 = [self triggerSingleNativePaginationForVC:triggerNativeLoadMoreIfNeeded];
    r47 = [self stagnantLoadMoreRounds];
    if (r47 != 1) goto label_0x093600;
    goto label_0x093634;
    r48 = [self stagnantLoadMoreRounds];
    if (r48 != 2) goto label_0x093618;
    goto label_0x093634;
    r49 = [self stagnantLoadMoreRounds];

label_0x093634: ;
    *&local_0x58 = /* weak */ self;
    *&local_0x50 = /* weak */ triggerNativeLoadMoreIfNeeded;
    r50 = DY_SDK_CALL(dispatch_time, 0, triggerNativeLoadMoreIfNeeded);
    r51 = DY_SDK_CALL(dispatch_after, r50, dispatch_main_q, &local_0x0);
    goto label_0x093544;

label_0x0934cc: ;
label_0x093544: ;
label_0x093548: ;
label_0x093554: ;
label_0x093590: ;
label_0x093600: ;
label_0x093618: ;
    return;
}

// [0x0936a4..0x094d30] // Keys: tkks.msg.cachedDaily.owner, tkks.msg.cachedDaily.v1
- (void)syncChatListFromVC:(id)syncChatListFromVC {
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
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281;
    DYVal local_0x130, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e0, local_0x320, local_0x360, local_0x3a0, local_0x3e0;
    DYVal local_0x420, local_0x460, local_0x498, local_0x4a0, local_0x4d0, local_0x4d8, local_0x558, local_0x5d8, local_0x658, local_0x6d8, local_0x758, local_0x7d8;
    DYVal local_0x858, local_0x8d8, local_0x958, local_0x960, local_0x9e0, local_0xf0;
    DYVal stack_chk_guard, v1, v10, v29, v30, v8, v9, w1;
    double d9 = 0.0;
    if (!syncChatListFromVC) goto label_0x094c74;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x093908;
    r2 = [self setChatListVC:syncChatListFromVC];
    r3 = hook_or_fn_0x0a43ec(r2, v30, syncChatListFromVC);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x093968;
    r5 = [self activeLoginUID];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x093964;
    r7 = [self activeLoginUID];
    r8 = [(id)r3 isEqualToString:r7];
    if ((r8 & 1)) goto label_0x093968;
    r9 = [self accumulatedChatsById];
    r10 = [(id)r9 removeAllObjects];
    r11 = [self accumulatedChatOrder];
    r12 = [(id)r11 removeAllObjects];
    r13 = [self setReadMarkersLoadedUID:0];
    r14 = [self changedUnreadModels];
    r15 = [(id)r14 removeAllObjects];
    r16 = [self resetDailyRecovery];
    r17 = [self dailySnapshotGeneration];
    r18 = [self setDailySnapshotGeneration:(r17 + 1)];
    r19 = [self setCachedDailyShortcutIcon:0];
    r20 = NSUserDefaults.standardUserDefaults;
    r21 = [(id)r20 removeObjectForKey:@"tkks.msg.cachedDaily.v1"];
    r22 = NSUserDefaults.standardUserDefaults;
    r23 = [(id)r22 removeObjectForKey:@"tkks.msg.cachedDaily.owner"];
    r24 = [self setLastOrbitSnapshotSignature:0];
    r25 = [self setLastDailyTapID:0];
    r26 = [self setLastDailyTapTime:0];
    r27 = [self storyExpiryTimer];
    r28 = [(id)r27 invalidate];
    r29 = [self setLastDailySnapshotSignature:0];
    r30 = [self overlayView];
    r31 = [(id)r30 store];
    r32 = [(id)r31 updateWithDailySkylightItems:NSArray0__struct];
    r33 = [self overlayView];
    r34 = [(id)r33 store];
    r35 = [(id)r34 updateWithSkylightItems:NSArray0__struct];
    r36 = [self overlayView];
    r37 = [(id)r36 store];
    r38 = [(id)r37 updateWithChatItems:NSArray0__struct];
    r39 = [self overlayView];
    r40 = [(id)r39 reloadAllData];
    r41 = [self scheduleSyncSkylight];
    r42 = [self setLastChatSnapshotSignature:0];
    r43 = [self setAutoLoadMoreSteps:0];
    r44 = [self setStagnantLoadMoreRounds:0];
    r45 = [self setAutoPrefetchCompletedOnce:0];
    goto label_0x093968;

label_0x093908: ;
    *&local_0x4d0 = /* weak */ syncChatListFromVC;
    r46 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x4a0);
    goto label_0x094c74;

label_0x093968: ;
    r47 = [(id)r3 length];
    if (!r47) goto label_0x09397c;
    r48 = [self setActiveLoginUID:r3];

label_0x09397c: ;
    r49 = [self ensureReadMarkersLoaded];
    r50 = [self attachOverlayIfPossible];
    r51 = [TKKSRuntime safeObjectFrom:syncChatListFromVC selectors:@[@"chatList"]];
    r52 = [TKKSRuntime safeObjectFrom:syncChatListFromVC selectors:@[@"chatListDataController", @"viewModel"]];
    r53 = [TKKSRuntime safeObjectFrom:r52 selectors:@[@"chatArray", @"chatList"]];
    r54 = [NSArray class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r54, r52, @[@"chatArray", @"chatList"]);
    if (!(r55 & 1)) goto label_0x093a34;
    r56 = [NSArray class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r56, r52, @[@"chatArray", @"chatList"]);
    if (!(r57 & 1)) goto label_0x093a28;
    r58 = [(id)r53 count];
    r59 = [(id)r51 count];
    if (r58 ls r59) goto label_0x093a34;
    r60 = [NSArray class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r60, r52, @[@"chatArray", @"chatList"]);
    if (!(r61 & 1)) goto label_0x093a60;
    r62 = [(id)r53 copy];
    r63 = [(id)r62 count];
    if (!r63) goto label_0x093bdc;
    r64 = [self pendingEmptySyncGeneration];
    r65 = [self setPendingEmptySyncGeneration:(r64 + 1)];
    r66 = [self setConfirmedEmptyChatList:0];

label_0x093a78: ;
    r67 = [(id)r62 count];
    r68 = [NSMutableArray arrayWithCapacity:(r67 + 0x80)];
    r69 = [(id)r62 count];
    r70 = [NSMutableSet setWithCapacity:(r69 + 0x80)];
    r71 = [NSMutableArray arrayWithCapacity:12];
    r72 = [(id)r62 count];
    r73 = [NSMutableString stringWithFormat:@"%lu:"];
    r74 = [(id)r62 count];
    if (0 >= r74) goto label_0x093b9c;
    r75 = [(id)r62 objectAtIndexedSubscript:0];
    (&local_0x420[0x10])(&local_0x420, r75, 0);
    return;
    goto label_0x093b60;

label_0x093b9c: ;
    r76 = [self nativeTableViewForVC:syncChatListFromVC];
    if (!r76) goto label_0x093c24;
    r77 = [(id)r76 dataSource];
    goto label_0x093c28;

label_0x093bdc: ;
    r78 = [self overlayView];
    r79 = [(id)r78 store];
    r80 = [(id)r79 allItems];
    r81 = [(id)r80 count];
    if (!r81) goto label_0x094104;
    goto label_0x094130;

label_0x093c24: ;
    r82 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"snapshot"]];
    r83 = DY_SDK_CALL(NSSelectorFromString, @"itemIdentifiersInSectionWithIdentifier:", 0, @[@"snapshot"]);
    if (!r82) goto label_0x093d6c;
    r84 = DY_SDK_CALL(objc_opt_respondsToSelector, r82, r83, 0, @[@"snapshot"]);
    if (!(r84 & 1)) goto label_0x093d6c;
    r85 = [TKKSRuntime safeObjectFrom:r82 selectors:@[@"sectionIdentifiers"]];
    r86 = [NSArray class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r86, r82, @[@"sectionIdentifiers"]);
    r88 = [((0 != r74) ? r85 : NSArray0__struct) countByEnumeratingWithState:&local_0x3e0 objects:(v29 - 0x100) count:16];
    if (!r88) goto label_0x093d64;

label_0x093cbc: ;

label_0x093cc0: ;
    if ((*v8) == (*r85)) goto label_0x093cd0;
    r89 = DY_SDK_CALL(objc_enumerationMutation, ((0 != r74) ? r85 : NSArray0__struct));

label_0x093cd0: ;
    r90 = objc_msgSend(r82, r83, v8[0]);
    r91 = [NSArray class];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, r90, r91, v8[0]);
    if (!(r92 & 1)) goto label_0x093d44;
    r93 = [(id)r90 count];
    if (0 >= r93) goto label_0x093d44;
    r94 = [(id)r90 objectAtIndexedSubscript:0];
    r95 = [(id)r68 count];
    r96 = (&local_0x420[0x10])(&local_0x420, r94, r95);
    goto label_0x093d04;
    if ((0 + 1) < r88) goto label_0x093cc0;
    r97 = [((0 != r74) ? r85 : NSArray0__struct) countByEnumeratingWithState:&local_0x3e0 objects:(v29 - 0x100) count:16];
    if (r97) goto label_0x093cbc;

label_0x093d74: ;
    r98 = [self collectPaginationHoldersForVC:syncChatListFromVC tableView:r76];
    r99 = [(id)r98 countByEnumeratingWithState:&local_0x3a0 objects:&local_0x9e0 count:16];
    if (!r99) goto label_0x094014;

label_0x093dbc: ;

label_0x093dc0: ;
    if ((*v8) == (*r99)) goto label_0x093dd4;
    r100 = DY_SDK_CALL(objc_enumerationMutation, r98);

label_0x093dd4: ;
    r101 = [@[@"cellViewModels", @"viewModels", @"chatList", @"chatArray", @"dataArray", @"dataSource", @"models", @"chats", @"sectionDataArray", @"allChats", @"conversations", @"recentChats", /* +4 more */] countByEnumeratingWithState:&local_0x360 objects:&local_0x960 count:16];
    if (!r101) goto label_0x093fe8;

label_0x093e18: ;
    if ((*v8) == (*r101)) goto label_0x093e40;
    r102 = DY_SDK_CALL(objc_enumerationMutation, @[@"cellViewModels", @"viewModels", @"chatList", @"chatArray", @"dataArray", @"dataSource", @"models", @"chats", @"sectionDataArray", @"allChats", @"conversations", @"recentChats", /* +4 more */]);

label_0x093e40: ;
    r103 = [NSArray arrayWithObjects:&local_0x958 count:1];
    r104 = [TKKSRuntime safeObjectFrom:v8[0] selectors:r103];
    r105 = [NSArray class];
    r106 = DY_SDK_CALL(objc_opt_isKindOfClass, r104, r105, v8[0], r103);
    if (!(r106 & 1)) goto label_0x093fb0;
    r107 = [(id)r104 count];
    if (!r107) goto label_0x093fb0;
    r108 = [(id)r104 countByEnumeratingWithState:&local_0x320 objects:&local_0x8d8 count:16];
    if (!r108) goto label_0x093fac;

label_0x093ed4: ;

label_0x093ed8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x093ee8;
    r109 = DY_SDK_CALL(objc_enumerationMutation, r104);

label_0x093ee8: ;
    r110 = [NSArray class];
    r111 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r110);
    if (!(r111 & 1)) goto label_0x093f7c;
    r112 = [v8[0] countByEnumeratingWithState:&local_0x2e0 objects:&local_0x858 count:16];
    if (!r112) goto label_0x093f74;

label_0x093f28: ;

label_0x093f2c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x093f3c;
    r113 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x093f3c: ;
    r114 = [(id)r68 count];
    r115 = (&local_0x420[0x10])(&local_0x420, v8[0], r114);
    if ((0 + 1) < r112) goto label_0x093f2c;
    r116 = [v8[0] countByEnumeratingWithState:&local_0x2e0 objects:&local_0x858 count:16];
    if (r116) goto label_0x093f28;
    goto label_0x093f90;
    r117 = [(id)r68 count];
    r118 = (&local_0x420[0x10])(&local_0x420, v8[0], r117, &local_0x858);
    if ((0 + 1) < r108) goto label_0x093ed8;
    r119 = [(id)r104 countByEnumeratingWithState:&local_0x320 objects:&local_0x8d8 count:16];
    if (r119) goto label_0x093ed4;
    if ((v10 + 1) < r101) goto label_0x093e1c;
    r120 = [@[@"cellViewModels", @"viewModels", @"chatList", @"chatArray", @"dataArray", @"dataSource", @"models", @"chats", @"sectionDataArray", @"allChats", @"conversations", @"recentChats", /* +4 more */] countByEnumeratingWithState:&local_0x360 objects:&local_0x960 count:16];
    if (r120) goto label_0x093e18;

label_0x093fe8: ;
    if ((v9 + 1) < v8) goto label_0x093dc0;
    r121 = [(id)r98 countByEnumeratingWithState:&local_0x3a0 objects:&local_0x9e0 count:16];
    if (r121) goto label_0x093dbc;
    r122 = [(id)r68 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x7d8 count:16];
    if (!r122) goto label_0x0941c8;

label_0x09404c: ;

label_0x094050: ;
    if ((*v8) == (*r121)) goto label_0x094060;
    r123 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x094060: ;
    r124 = [v8[0] nativeModel];
    if (((r124 == 0) & 1)) goto label_0x0940e4;
    r125 = [v8[0] nativeModel];
    r126 = [TKKSRuntime safeObjectFrom:r125 selectors:@[@"updateDate"]];
    r127 = [NSDate class];
    r128 = DY_SDK_CALL(objc_opt_isKindOfClass, r126, r127, r125, @[@"updateDate"]);
    if (!(r128 & 1)) goto label_0x0940e0;
    r129 = [(id)r126 timeIntervalSince1970];
    if ((0 + 1) < r122) goto label_0x094050;
    r130 = [(id)r68 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x7d8 count:16];
    if (r130) goto label_0x09404c;
    goto label_0x0941cc;

label_0x094104: ;
    r131 = [(id)r116 overlayView];
    r132 = [(id)r131 hasLoadedNativeChatList];
    if (!(r132 & 1)) goto label_0x094c5c;

label_0x094130: ;
    r133 = [(id)r116 confirmedEmptyChatList];
    if ((r133 & 1)) goto label_0x093a78;
    r134 = [(id)r116 pendingEmptySyncGeneration];
    r135 = [(id)r116 setPendingEmptySyncGeneration:(r134 + 1)];
    r136 = [(id)r116 pendingEmptySyncGeneration];
    *&local_0x4d0 = /* weak */ r116;
    *&local_0x498 = /* weak */ syncChatListFromVC;
    r137 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380, (r134 + 1));
    r138 = DY_SDK_CALL(dispatch_after, r137, dispatch_main_q, &local_0x460);
    goto label_0x094c5c;
    r139 = [self accumulatedChatsById];
    r140 = [(id)r139 count];
    r141 = [(id)r68 countByEnumeratingWithState:&local_0x260 objects:&local_0x758 count:16];
    if (!r141) goto label_0x094310;

label_0x094210: ;

label_0x094214: ;
    if ((*v8) == (*9218868437227405311)) goto label_0x094224;
    r142 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x094224: ;
    r143 = [v8[0] identifier];
    r144 = [(id)r143 length];
    if (((r144 == 0) & 1)) goto label_0x0942f4;
    r145 = [self accumulatedChatsById];
    r146 = [v8[0] identifier];
    r147 = [(id)r145 objectForKeyedSubscript:r146];
    if (!(r147 == 0)) goto label_0x0942c4;
    r148 = [self accumulatedChatOrder];
    r149 = [v8[0] identifier];
    r150 = [(id)r148 addObject:r149];

label_0x0942c4: ;
    r151 = [self accumulatedChatsById];
    r152 = [v8[0] identifier];
    r153 = [(id)r151 setObject:v8[0] forKeyedSubscript:r152];
    if ((0 + 1) < r141) goto label_0x094214;
    r154 = [(id)r68 countByEnumeratingWithState:&local_0x260 objects:&local_0x758 count:16];
    if (r154) goto label_0x094210;
    r155 = [NSMutableArray array];
    r156 = [self accumulatedChatOrder];
    r157 = [(id)r156 countByEnumeratingWithState:&local_0x220 objects:&local_0x6d8 count:16];
    if (!r157) goto label_0x0945ec;

label_0x09435c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x094370;
    r158 = DY_SDK_CALL(objc_enumerationMutation, r156);

label_0x094370: ;
    r159 = [(id)r70 containsObject:v8[0]];
    if ((r159 & 1)) goto label_0x094588;
    r160 = [self accumulatedChatsById];
    r161 = [(id)r160 objectForKeyedSubscript:v8[0]];
    if (!r161) goto label_0x09442c;
    r162 = [(id)r161 nativeModel];
    if (((r162 == 0) & 1)) goto label_0x094438;
    r163 = [(id)r161 nativeModel];
    r164 = [TKKSRuntime safeObjectFrom:r163 selectors:@[@"conversation"]];
    r165 = [(id)r161 nativeModel];
    r166 = [TKKSRuntime safeBoolFrom:r165 selectors:@[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved", @"shouldHide"] defaultValue:0];
    if (!(r166 & 1)) goto label_0x094444;
    goto label_0x094474;

label_0x09442c: ;
    r167 = [(id)r155 addObject:v8[0]];
    goto label_0x094584;
    r168 = [(id)r62 count];
    if (r168) goto label_0x094478;
    goto label_0x0944ec;
    r169 = [TKKSRuntime safeBoolFrom:r164 selectors:@[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved"] defaultValue:0];
    if ((r169 & 1)) goto label_0x094474;
    r170 = [(id)r62 count];
    if (!r170) goto label_0x0944e8;
    r171 = [(id)r161 isPinned];
    if (!(r171 & 1)) goto label_0x094484;

label_0x094478: ;
    r172 = [(id)r155 addObject:v8[0]];
    goto label_0x094584;

label_0x094484: ;
    if (d9 <= 1.79769e+308) goto label_0x0944e8;
    r173 = [(id)r161 nativeModel];
    r174 = [TKKSRuntime safeObjectFrom:r173 selectors:@[@"updateDate"]];
    r175 = [NSDate class];
    r176 = DY_SDK_CALL(objc_opt_isKindOfClass, r174, r175, r173, @[@"updateDate"]);
    if (!(r176 & 1)) goto label_0x0944e4;
    r177 = [(id)r174 timeIntervalSince1970];
    if (1.79769e+308 >= d9) goto label_0x094424;

label_0x0944ec: ;
    r178 = [(id)r70 addObject:v8[0]];
    r179 = [(id)r161 nativeModel];
    if (!r179) goto label_0x09457c;
    r180 = [(id)r161 unreadCount];
    if (r180 > 0) goto label_0x094550;
    r181 = [(id)r161 hasUnreadDot];
    if ((r181 & 1)) goto label_0x094550;
    r182 = [self readMarkers];
    r183 = [(id)r182 objectForKeyedSubscript:v8[0]];
    if (!r183) goto label_0x094594;

label_0x094554: ;
    r184 = [(id)r161 nativeModel];
    r185 = [self updateUnreadForItem:r161 fromModel:r184 debugLog:0];

label_0x09457c: ;
    r186 = [(id)r68 addObject:r161];
    if ((0 + 1) < r157) goto label_0x094360;
    goto label_0x0945d8;

label_0x094594: ;
    r187 = [self changedUnreadModels];
    r188 = [(id)r161 nativeModel];
    r189 = [(id)r187 containsObject:r188];
    if ((r189 & 1)) goto label_0x094554;
    goto label_0x09457c;

label_0x0945d8: ;
    r190 = [(id)r156 countByEnumeratingWithState:&local_0x220 objects:&local_0x6d8 count:16];
    if (r190) goto label_0x09435c;
    r191 = [(id)r155 count];
    if (!r191) goto label_0x0946b8;
    r192 = [(id)r155 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x658 count:16];
    if (!r192) goto label_0x094694;

label_0x094624: ;

label_0x094628: ;
    if ((*v8) == (*v8)) goto label_0x094638;
    r193 = DY_SDK_CALL(objc_enumerationMutation, r155);

label_0x094638: ;
    r194 = [self accumulatedChatsById];
    r195 = [(id)r194 removeObjectForKey:v8[0]];
    r196 = [self readMarkers];
    r197 = [(id)r196 removeObjectForKey:v8[0]];
    if ((0 + 1) < r192) goto label_0x094628;
    r198 = [(id)r155 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x658 count:16];
    if (r198) goto label_0x094624;
    r199 = [self accumulatedChatOrder];
    r200 = [(id)r199 removeObjectsInArray:r155];

label_0x0946b8: ;
    r201 = [self changedUnreadModels];
    r202 = [(id)r201 removeAllObjects];
    r203 = [self accumulatedChatsById];
    r204 = [(id)r203 count];
    if (!(r204 hi r140)) goto label_0x094738;
    r205 = [self setStagnantLoadMoreRounds:0];
    r206 = [self lastLoadMoreChatCount];
    r207 = [self accumulatedChatsById];
    r208 = [(id)r207 count];
    r209 = [self setLastLoadMoreChatCount:((r206 hi r208) ? r206 : r208)];
    r210 = [(id)r68 count];
    if (!r210) goto label_0x094a50;
    r211 = [(id)r68 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x5d8 count:16];
    if (!r211) goto label_0x0948b8;

label_0x094768: ;
    if ((*v8) == (*r211)) goto label_0x094788;
    r212 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x094788: ;
    r213 = [self readMarkers];
    r214 = [v8[v10] identifier];
    r215 = [(id)r213 objectForKeyedSubscript:r214];
    if (!r215) goto label_0x0947e0;
    r216 = [self reconcileDisplayedChat:v8[v10]];

label_0x0947e0: ;
    r217 = [v8[v10] identifier];
    r218 = [v8[v10] title];
    r219 = [v8[v10] subtitle];
    r220 = [v8[v10] unreadCount];
    r221 = [v8[v10] hasUnreadDot];
    r222 = [v8[v10] isPinned];
    r223 = [v8[v10] isMuted];
    r224 = [v8[v10] category];
    r225 = [v8[v10] streakDisplaySignature];
    r226 = [(id)r73 appendFormat:@"%@|%@|%@|%ld|%d|%d|%d|%ld|%@;"];
    if ((v10 + 1) < r211) goto label_0x09476c;
    r227 = [(id)r68 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x5d8 count:16];
    if (r227) goto label_0x094768;
    r228 = [(id)r68 countByEnumeratingWithState:&local_0x160 objects:&local_0x558 count:16];
    if (!r228) goto label_0x0949b0;

label_0x0948e0: ;
    if ((*v8) == (*r227)) goto label_0x0948f4;
    r229 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x0948f4: ;
    r230 = [v8[0] title];
    r231 = [(id)r230 isEqualToString:@"抖音会话"];
    if ((r231 & 1)) goto label_0x094938;
    r232 = [v8[0] title];
    r233 = [(id)r232 isEqualToString:@"群聊"];
    if (!r233) goto label_0x094980;

label_0x094938: ;
    r234 = [v8[0] avatarURL];
    r235 = [(id)r234 length];
    if (!r235) goto label_0x094958;
    goto label_0x094974;

label_0x094958: ;
    r236 = [0 placeholderAvatar];
    if (!(r231 & 1)) goto label_0x094984;
    goto label_0x094988;

label_0x094980: ;
    if ((0 + 1) < r228) goto label_0x0948e4;
    r237 = [(id)r68 countByEnumeratingWithState:&local_0x160 objects:&local_0x558 count:16];
    if (r237) goto label_0x0948e0;
    r238 = [(id)r68 count];
    if (!r238) goto label_0x0949f0;
    r239 = [(id)r68 count];
    if (r237 < ((r239 + (r239 << 1)) << 1)) goto label_0x0949f0;
    r240 = [self lastChatSnapshotSignature];
    r241 = [(id)r240 length];
    if ((r241 == 0)) goto label_0x094c8c;

label_0x0949f0: ;
    r242 = [self lastChatSnapshotSignature];
    r243 = [(id)r73 isEqualToString:r242];
    if (!(r243 & 1)) goto label_0x094a58;
    r244 = [self overlayView];
    if (((r244 == 0) & 1)) goto label_0x094a5c;
    r245 = [self autoPrefetchCompletedOnce];
    if (!r245) goto label_0x094a48;
    r246 = [self deepLoadAllManualMode];
    if (!r246) goto label_0x094c20;
    r247 = [self triggerNativeLoadMoreIfNeeded:syncChatListFromVC];
    goto label_0x094c20;
    r248 = [self triggerNativeLoadMoreIfNeeded:syncChatListFromVC];
    goto label_0x094c20;

label_0x094a5c: ;
    r249 = [self setLastChatSnapshotSignature:r73];
    r250 = [(id)r71 countByEnumeratingWithState:&local_0xf0 objects:&local_0x4d8 count:16];
    if (!r250) goto label_0x094adc;

label_0x094a90: ;

label_0x094a94: ;
    if ((*v8) == (*v8)) goto label_0x094aa4;
    r251 = DY_SDK_CALL(objc_enumerationMutation, r71);

label_0x094aa4: ;
    r252 = [TKKSRuntime log:@"%@"];
    if ((0 + 1) < r250) goto label_0x094a94;
    r253 = [(id)r71 countByEnumeratingWithState:&local_0xf0 objects:&local_0x4d8 count:16];
    if (r253) goto label_0x094a90;
    r254 = [(id)r68 count];
    r255 = [syncChatListFromVC class];
    r256 = DY_SDK_CALL(NSStringFromClass, r255, &local_0xf0, &local_0x4d8);
    r257 = [TKKSRuntime log:@"[SyncChat] Updated %lu chats from %@"];
    r258 = [self attachOverlayIfPossible];
    r259 = [self overlayView];
    r260 = [(id)r259 setHasLoadedNativeChatList:1];
    r261 = [self overlayView];
    r262 = [(id)r261 store];
    r263 = [(id)r262 updateWithChatItems:r68];
    r264 = [self overlayView];
    r265 = [(id)r264 store];
    r266 = [(id)r265 dailySkylightItems];
    r267 = [(id)r266 count];
    if (!r267) goto label_0x094bbc;
    r268 = [self scheduleSyncSkylight];

label_0x094bbc: ;
    r269 = [self overlayView];
    r270 = [(id)r269 store];
    r271 = [(id)r270 saveSnapshotCacheFromItems:r68];
    r272 = [self buildOrbitAvatarsFromChats:r68];
    r273 = [self refreshInteractEntryBadgeFromChats:r68];
    r274 = [self overlayView];
    r275 = [(id)r274 reloadAllData];
    r276 = [self triggerNativeLoadMoreIfNeeded:syncChatListFromVC];
    if ((*stack_chk_guard) != v8) goto label_0x094cec;
    return;
    r277 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, syncChatListFromVC);
    r278 = DY_SDK_CALL(dispatch_after, r277, dispatch_main_q, &local_0x130);
    goto label_0x094c20;

label_0x094cec: ;
    goto label_0x094d10;
    goto label_0x094d10;
    goto label_0x094d10;
    goto label_0x094d10;
    goto label_0x094d10;
    goto label_0x094d10;
    goto label_0x094d10;
    goto label_0x094d10;

label_0x094d10: ;
    if (w1 != 1) goto label_0x094d2c;
    r279 = DY_SDK_CALL(objc_begin_catch);
    r280 = DY_SDK_CALL(objc_end_catch, r279);
    goto label_0x093d74;

label_0x094d2c: ;
    r281 = __Unwind_Resume();

label_0x093964: ;
label_0x093a28: ;
label_0x093a34: ;
label_0x093a60: ;
label_0x093b60: ;
label_0x093c28: ;
label_0x093d04: ;
label_0x093d44: ;
label_0x093d64: ;
label_0x093d6c: ;
label_0x093e1c: ;
label_0x093f74: ;
label_0x093f7c: ;
label_0x093f90: ;
label_0x093fac: ;
label_0x093fb0: ;
label_0x094014: ;
label_0x0940e0: ;
label_0x0940e4: ;
label_0x0941c8: ;
label_0x0941cc: ;
label_0x0942f4: ;
label_0x094310: ;
label_0x094360: ;
label_0x094424: ;
label_0x094438: ;
label_0x094444: ;
label_0x094474: ;
label_0x0944e4: ;
label_0x0944e8: ;
label_0x094550: ;
label_0x094584: ;
label_0x094588: ;
label_0x0945ec: ;
label_0x094694: ;
label_0x094738: ;
label_0x09476c: ;
label_0x0948b8: ;
label_0x0948e4: ;
label_0x094974: ;
label_0x094984: ;
label_0x094988: ;
label_0x0949b0: ;
label_0x094a48: ;
label_0x094a50: ;
label_0x094a58: ;
label_0x094adc: ;
label_0x094c20: ;
label_0x094c5c: ;
label_0x094c74: ;
label_0x094c8c: ;
    return;
}

// [0x094d30..0x094e7c]
- (BOOL)isInteractNoticeChatItem:(id)isInteractNoticeChatItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!isInteractNoticeChatItem) goto label_0x094d78;
    r1 = [isInteractNoticeChatItem title];
    r2 = [(id)r1 isEqualToString:@"互动消息"];
    if (!(r2 & 1)) goto label_0x094d80;
    goto label_0x094e68;

label_0x094d78: ;
    goto label_0x094e6c;

label_0x094d80: ;
    r3 = [isInteractNoticeChatItem title];
    r4 = [(id)r3 containsString:@"互动消息"];
    if (!(r4 & 1)) goto label_0x094db4;
    goto label_0x094e6c;

label_0x094db4: ;
    r5 = [isInteractNoticeChatItem nativeModel];
    if (!r5) goto label_0x094e54;
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"interactNoticeTrackerParams"]];
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, r5, @[@"interactNoticeTrackerParams"]);
    if (!(r8 & 1)) goto label_0x094e08;
    r9 = [(id)r6 count];
    if (!r9) goto label_0x094e08;
    goto label_0x094e64;

label_0x094e08: ;
    r10 = [1[0xf60] safeStringFrom:r5 selectors:@[@"sessionId", @"sessionID"]];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x094e5c;
    r12 = [(id)r10 containsString:@"interact_notice"];
    if ((r12 & 1)) goto label_0x094e4c;
    r13 = [(id)r10 containsString:@"interaction_notice"];
    if (!r13) goto label_0x094e5c;

label_0x094e4c: ;
    goto label_0x094e60;

label_0x094e54: ;
    goto label_0x094e68;

label_0x094e5c: ;
    return 0;

label_0x094e60: ;
label_0x094e64: ;
label_0x094e68: ;
label_0x094e6c: ;
    return (BOOL)DYVal();
}

// [0x094e7c..0x09515c]
- (void)refreshInteractEntryBadgeFromChats:(id)refreshInteractEntryBadgeFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!refreshInteractEntryBadgeFromChats) goto label_0x094ea4;
    goto label_0x094edc;

label_0x094ea4: ;
    r1 = [self overlayView];
    r2 = [(id)r1 store];
    r3 = [(id)r2 allItems];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x094f24;

label_0x094ef0: ;
    if ((*v8) == (*v8)) goto label_0x094f00;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [self isInteractNoticeChatItem:(*v8)[0]];
    if ((r6 & 1)) goto label_0x094f34;
    if ((0 + 1) < r4) goto label_0x094ef4;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r7) goto label_0x094ef0;
    goto label_0x094f6c;
    if (!0) goto label_0x094f68;
    r8 = [self setCachedInteractChatItem:0];
    r9 = [0 unreadCount];
    r10 = [0 hasUnreadDot];
    if (r9 > 0) goto label_0x09511c;
    goto label_0x094f6c;

label_0x094f6c: ;
    r11 = [self interactComponent];
    if (!r11) goto label_0x09505c;
    r12 = [self interactComponent];
    r13 = [TKKSRuntime safeObjectFrom:r12 selectors:@[@"interactListVC", @"interactListViewController"]];
    if (!r13) goto label_0x095064;
    r14 = [TKKSRuntime safeIntegerFrom:r13 selectors:@[@"newFansCount"] defaultValue:0];
    r15 = [TKKSRuntime safeIntegerFrom:r13 selectors:@[@"likeMeCount"] defaultValue:0];
    r16 = [TKKSRuntime safeIntegerFrom:r13 selectors:@[@"atMeCount"] defaultValue:0];
    r17 = [TKKSRuntime safeIntegerFrom:r13 selectors:@[@"commentForwardAndVoteCount"] defaultValue:0];
    r18 = [TKKSRuntime safeIntegerFrom:r13 selectors:@[@"danmakuCount"] defaultValue:0];
    goto label_0x095068;

label_0x09505c: ;
    goto label_0x09506c;

label_0x095064: ;

label_0x09506c: ;
    if ((((0 == 0) ? 0 : (0 + 1)) & 1)) goto label_0x09511c;
    r19 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEInteractUnreadCountManager") selectors:@[@"sharedInstance", @"sharedManager"]];
    if (!r19) goto label_0x095114;
    r20 = [TKKSRuntime safeIntegerFrom:r19 selectors:@[@"getNewFansNoticeUnreadCount"] defaultValue:0];
    r21 = [TKKSRuntime safeIntegerFrom:r19 selectors:@[@"getDiggNoticeUnreadCount"] defaultValue:0];
    r22 = [TKKSRuntime safeIntegerFrom:r19 selectors:@[@"getCommentNoticeUnreadCount"] defaultValue:0];
    r23 = [TKKSRuntime safeIntegerFrom:r19 selectors:@[@"getAtNoticeUnreadCount"] defaultValue:0];
    goto label_0x095118;

label_0x095114: ;

label_0x09511c: ;
    r24 = [self overlayView];
    r25 = [(id)r24 updateInteractUnreadCount:0 hasDot:0];
    if ((*stack_chk_guard) != v8) goto label_0x095158;
    return;

label_0x095158: ;

label_0x094edc: ;
label_0x094ef4: ;
label_0x094f00: ;
label_0x094f24: ;
label_0x094f34: ;
label_0x094f68: ;
label_0x095068: ;
label_0x095118: ;
    return;
}

// [0x09515c..0x095948] // Keys: tkks.msg.cachedOrbit.v1
- (void)buildOrbitAvatarsFromChats:(id)buildOrbitAvatarsFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal local_0x138, local_0x170, local_0x1b0, local_0x1f0, local_0x270, local_0x2f0, local_0x370, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v1, v29, v8;
    r1 = buildOrbitAvatarsFromChats.count;
    if (!r1) goto label_0x09592c;
    r2 = [NSMutableArray array];
    r3 = [NSMutableArray array];
    r4 = [NSMutableArray array];
    r5 = [NSMutableArray array];
    r6 = [buildOrbitAvatarsFromChats countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x095270;

label_0x0951fc: ;

label_0x095200: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x095210;
    r7 = DY_SDK_CALL(objc_enumerationMutation, buildOrbitAvatarsFromChats);

label_0x095210: ;
    r8 = [v8[0] category];
    if (!r8) goto label_0x095244;
    r9 = [v8[0] category];
    if (r9 != 1) goto label_0x095258;
    r10 = [v8[0] isPinned];
    goto label_0x095254;

label_0x095244: ;
    r11 = [v8[0] isPinned];
    r12 = [((r11 != 0) ? r2 : r3) addObject:v8[0]];
    if ((0 + 1) < r6) goto label_0x095200;
    r13 = [buildOrbitAvatarsFromChats countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x0951fc;

label_0x095270: ;
    r14 = [(id)r2 count];
    r15 = [(id)r3 count];
    r16 = [NSMutableArray arrayWithCapacity:(r15 + r14)];
    r17 = [(id)r16 addObjectsFromArray:r2];
    r18 = [(id)r16 addObjectsFromArray:r3];
    r19 = [(id)r4 count];
    r20 = [(id)r5 count];
    r21 = [NSMutableArray arrayWithCapacity:(r20 + r19)];
    r22 = [(id)r21 addObjectsFromArray:r4];
    r23 = [(id)r21 addObjectsFromArray:r5];
    r24 = [(id)r16 countByEnumeratingWithState:&local_0x170 objects:&local_0x370 count:16];
    if (!r24) goto label_0x095404;

label_0x095338: ;

label_0x09533c: ;
    if ((*v8) == (*v8)) goto label_0x09534c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x09534c: ;
    r26 = [v8[0] title];
    r27 = [(id)r26 isEqualToString:@"抖音会话"];
    if (!r27) goto label_0x095374;
    goto label_0x0953e4;

label_0x095374: ;
    r28 = [v8[0] title];
    r29 = [(id)r28 isEqualToString:@"群聊"];
    if ((r29 & 1)) goto label_0x0953e4;
    r30 = [v8[0] avatarURL];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x0953c4;
    goto label_0x0953e4;

label_0x0953c4: ;
    r32 = [v8[0] placeholderAvatar];
    if ((0 + 1) < r24) goto label_0x09533c;
    r33 = [(id)r16 countByEnumeratingWithState:&local_0x170 objects:&local_0x370 count:16];
    if (r33) goto label_0x095338;
    goto label_0x095408;
    r34 = [self overlayView];
    r35 = [(id)r34 store];
    r36 = [(id)r35 skylightItems];
    r37 = [(id)r36 count];
    if (r37 < 4) goto label_0x09547c;
    if (!0) goto label_0x09547c;
    if (0 >= ((0 < 4) ? 0 : 4)) goto label_0x095494;
    goto label_0x095914;
    r38 = [NSMutableArray array];
    r39 = [NSMutableSet set];
    (&local_0x138[0x10])(&local_0x138, r16, 1, &local_0x370);
    return;
    r40 = [(id)r38 count];
    if (r40 hi 7) goto label_0x095528;
    (&local_0x138[0x10])(&local_0x138, r21, 1, &local_0x370);
    return;
    r41 = [(id)r38 count];
    if (r41) goto label_0x09558c;
    r42 = [self overlayView];
    r43 = [(id)r42 store];
    r44 = [(id)r43 skylightItems];
    r45 = [(id)r44 count];
    if (r45) goto label_0x095900;
    r46 = [(id)r38 count];
    if (r46 hi 7) goto label_0x095668;
    r47 = [NSMutableArray array];
    r48 = [(id)r16 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2f0 count:16];
    if (!r48) goto label_0x095648;

label_0x0955cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0955dc;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x0955dc: ;
    r50 = [v8[0] title];
    r51 = [(id)r50 isEqualToString:@"抖音会话"];
    if (!r51) goto label_0x095604;
    goto label_0x095630;

label_0x095604: ;
    r52 = [v8[0] title];
    r53 = [(id)r52 isEqualToString:@"群聊"];
    if ((r53 & 1)) goto label_0x095630;
    r54 = [(id)r47 addObject:v8[0]];
    if ((0 + 1) < r48) goto label_0x0955d0;
    r55 = [(id)r16 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2f0 count:16];
    if (r55) goto label_0x0955cc;
    (&local_0x138[0x10])(&local_0x138, r47, 0, &local_0x2f0);
    return;
    r56 = [(id)r38 count];
    if (r56 hi 7) goto label_0x095744;
    r57 = [NSMutableArray array];
    r58 = [(id)r21 countByEnumeratingWithState:&local_0xb0 objects:&local_0x270 count:16];
    if (!r58) goto label_0x095724;

label_0x0956a8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0956b8;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x0956b8: ;
    r60 = [v8[0] title];
    r61 = [(id)r60 isEqualToString:@"抖音会话"];
    if (!r61) goto label_0x0956e0;
    goto label_0x09570c;

label_0x0956e0: ;
    r62 = [v8[0] title];
    r63 = [(id)r62 isEqualToString:@"群聊"];
    if ((r63 & 1)) goto label_0x09570c;
    r64 = [(id)r57 addObject:v8[0]];
    if ((0 + 1) < r58) goto label_0x0956ac;
    r65 = [(id)r21 countByEnumeratingWithState:&local_0xb0 objects:&local_0x270 count:16];
    if (r65) goto label_0x0956a8;
    (&local_0x138[0x10])(&local_0x138, r57, 0, &local_0x270);
    return;
    r66 = [(id)r38 count];
    if (!r66) goto label_0x095900;
    r67 = [NSMutableString string];
    r68 = [(id)r38 countByEnumeratingWithState:&local_0x70 objects:&local_0x1f0 count:16];
    if (!r68) goto label_0x09582c;

label_0x095794: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0957a4;
    r69 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x0957a4: ;
    r70 = [v8[0] avatarURL];
    r71 = [(id)r70 length];
    r72 = [v8[0] identifier];
    r73 = [v8[0] avatarURL];
    r74 = [(id)r67 appendFormat:@"%@|%@;"];
    if ((0 + 1) < r68) goto label_0x095798;
    r75 = [(id)r38 countByEnumeratingWithState:&local_0x70 objects:&local_0x1f0 count:16];
    if (r75) goto label_0x095794;
    goto label_0x095830;

label_0x09582c: ;

label_0x095830: ;
    r76 = [self lastOrbitSnapshotSignature];
    r77 = [(id)r67 isEqualToString:r76];
    if ((r77 & 1)) goto label_0x095894;
    r78 = [self setLastOrbitSnapshotSignature:r67];
    r79 = [(id)r38 count];
    r80 = [(id)r16 count];
    r81 = [(id)r21 count];
    r82 = [TKKSRuntime log:@"[OrbitSource] Built %lu orbit avatars (friends=%lu, groups=%lu)"];

label_0x095894: ;
    r83 = [self overlayView];
    r84 = [(id)r83 store];
    r85 = [(id)r84 updateWithSkylightItems:r38];
    r86 = [(id)r38 count];
    if (0 < ((r86 < 4) ? r86 : 4)) goto label_0x0958f4;
    r87 = [self saveCachedAvatars:r38 forKey:@"tkks.msg.cachedOrbit.v1"];
    if ((*stack_chk_guard) != ((r86 < 4) ? r86 : 4)) goto label_0x095944;
    return;

label_0x095944: ;

label_0x095254: ;
label_0x095258: ;
label_0x0953e4: ;
label_0x095404: ;
label_0x095408: ;
label_0x09547c: ;
label_0x095494: ;
label_0x095528: ;
label_0x09558c: ;
label_0x0955d0: ;
label_0x095630: ;
label_0x095648: ;
label_0x095668: ;
label_0x0956ac: ;
label_0x09570c: ;
label_0x095724: ;
label_0x095744: ;
label_0x095798: ;
label_0x0958f4: ;
label_0x095900: ;
label_0x095914: ;
label_0x09592c: ;
    return;
}

// [0x095948..0x095af8]
- (id)latestMessageKeyForItem:(id)latestMessageKeyForItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x10;
    DYVal stack_chk_guard;
    r1 = [latestMessageKeyForItem nativeModel];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"conversation"]];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"lastMessage", @"latestMessage"]];
    if (!r3) goto label_0x0959d0;
    goto label_0x0959f0;

label_0x0959d0: ;
    r4 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"lastMessage", @"latestMessage"]];
    r5 = [TKKSRuntime safeStringFrom:r4 selectors:@[@"serverMessageID", @"serverMessageId", @"messageID", @"messageId", @"clientMessageID", @"clientMessageId"]];
    if (!r5) goto label_0x095a24;
    goto label_0x095a44;

label_0x095a24: ;
    r6 = [TKKSRuntime safeStringFrom:r2 selectors:@[@"lastMessageID", @"lastMessageId"]];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x095a60;
    r8 = [(id)r6 isEqualToString:@"0"];
    if (!(r8 & 1)) goto label_0x095ab0;

label_0x095a60: ;
    r9 = [latestMessageKeyForItem subtitle];
    r10 = [NSArray arrayWithObjects:&local_0x0 count:2];
    goto label_0x095acc;

label_0x095ab0: ;
    r11 = [NSArray arrayWithObjects:&local_0x10 count:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x095af4;
    return r11;

label_0x095af4: ;

label_0x0959f0: ;
label_0x095a44: ;
label_0x095acc: ;
    return (id)DYVal();
}

// [0x095af8..0x095b84] // Keys: tkks.readMarkers.v1.%@
- (id)readMarkersDefaultsKey {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1;
    r1 = [self activeLoginUID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x095b34;
    r3 = [self activeLoginUID];
    goto label_0x095b40;

label_0x095b34: ;
    r4 = hook_or_fn_0x0a43ec();
    r5 = [(id)r4 length];
    if (!r5) goto label_0x095b70;
    r6 = [NSString stringWithFormat:@"tkks.readMarkers.v1.%@"];
    goto label_0x095b74;

label_0x095b70: ;
    return 0;

label_0x095b40: ;
label_0x095b74: ;
    return (id)DYVal();
}

// [0x095b84..0x095da8]
- (void)ensureReadMarkersLoaded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self activeLoginUID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x095bc8;
    r3 = [self activeLoginUID];
    goto label_0x095bd4;

label_0x095bc8: ;
    r4 = hook_or_fn_0x0a43ec();
    r5 = [(id)r4 length];
    if (!r5) goto label_0x095d90;
    r6 = [self readMarkersLoadedUID];
    r7 = [(id)r4 isEqualToString:r6];
    if ((r7 & 1)) goto label_0x095d90;
    r8 = [self setReadMarkersLoadedUID:r4];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [self readMarkersDefaultsKey];
    r11 = [(id)r9 dictionaryForKey:r10];
    r12 = [NSMutableDictionary dictionary];
    r13 = [NSDate date];
    r14 = [(id)r13 timeIntervalSince1970];
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r15) goto label_0x095d54;

label_0x095c98: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x095ca8;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x095ca8: ;
    r17 = [(id)r11 objectForKeyedSubscript:v8[0]];
    r18 = [NSDictionary class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x095d3c;
    r20 = [(id)r17 objectForKeyedSubscript:@"message"];
    r21 = [NSArray class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"message");
    if (!(r22 & 1)) goto label_0x095d3c;
    r23 = [(id)r17 objectForKeyedSubscript:@"ts"];
    r24 = [(id)r23 doubleValue];
    if ((d8 - d0) > d9) goto label_0x095d3c;
    r25 = [(id)r12 setObject:r17 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r15) goto label_0x095c9c;
    r26 = [(id)r11 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r26) goto label_0x095c98;
    r27 = [self readMarkers];
    r28 = [(id)r12 addEntriesFromDictionary:r27];
    r29 = [self setReadMarkers:r12];
    if ((*stack_chk_guard) != v8) goto label_0x095da4;
    return;

label_0x095da4: ;

label_0x095bd4: ;
label_0x095c9c: ;
label_0x095d3c: ;
label_0x095d54: ;
label_0x095d90: ;
    return;
}

// [0x095da8..0x095edc]
- (void)saveReadMarkers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self readMarkersDefaultsKey];
    if (!r1) goto label_0x095ec4;
    r2 = [self readMarkers];
    r3 = [(id)r2 count];
    if (r3 < 0x1f5) goto label_0x095e94;
    r4 = [self readMarkers];
    r5 = [(id)r4 keysSortedByValueUsingComparator:__global_block_0x0a6a10];
    r6 = [(id)r5 count];
    r7 = [(id)r5 subarrayWithRange:500];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x095e8c;

label_0x095e4c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x095e5c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [self readMarkers];
    r11 = [(id)r10 removeObjectForKey:(*v8)[0]];
    if ((0 + 1) < r8) goto label_0x095e50;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x095e4c;
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = [self readMarkers];
    r15 = [(id)r13 setObject:r14 forKey:r1];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x095ed8;
    return;

label_0x095ed8: ;

label_0x095e50: ;
label_0x095e5c: ;
label_0x095e8c: ;
label_0x095e94: ;
label_0x095ec4: ;
    return;
}

// [0x095edc..0x096160]
- (void)recordReadMarkerForItem:(id)recordReadMarkerForItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = [recordReadMarkerForItem identifier];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x096148;
    r3 = [recordReadMarkerForItem hasUnreadDot];
    if ((r3 & 1)) goto label_0x095f24;
    r4 = [recordReadMarkerForItem unreadCount];
    if (r4 < 1) goto label_0x096148;

label_0x095f24: ;
    r5 = [self ensureReadMarkersLoaded];
    r6 = [self latestMessageKeyForItem:recordReadMarkerForItem];
    r7 = [recordReadMarkerForItem unreadCount];
    r8 = [NSNumber numberWithInteger:((r7 > 1) ? r7 : (0 + 1))];
    r9 = [NSDate date];
    r10 = [(id)r9 timeIntervalSince1970];
    r11 = [NSNumber numberWithDouble:d0];
    r12 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x90) count:3];
    r13 = [self readMarkers];
    r14 = [recordReadMarkerForItem identifier];
    r15 = [(id)r13 setObject:r12 forKeyedSubscript:r14];
    r16 = [self saveReadMarkers];
    r17 = [recordReadMarkerForItem setUnreadCount:0];
    r18 = [recordReadMarkerForItem setHasUnreadDot:0];
    r19 = [self overlayView];
    r20 = [(id)r19 store];
    r21 = [(id)r20 allItems];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r22) goto label_0x0960dc;

label_0x096074: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x096084;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = [(*v8)[0] identifier];
    r25 = [recordReadMarkerForItem identifier];
    r26 = [(id)r24 isEqualToString:r25];
    if (!r26) goto label_0x0960c8;
    r27 = [(*v8)[0] setUnreadCount:0];
    r28 = [(*v8)[0] setHasUnreadDot:0];
    if ((0 + 1) < r22) goto label_0x096078;
    r29 = [(id)r21 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r29) goto label_0x096074;
    r30 = [self accumulatedChatsById];
    r31 = [recordReadMarkerForItem identifier];
    r32 = [(id)r30 objectForKeyedSubscript:r31];
    if (!r32) goto label_0x09612c;
    r33 = [(id)r32 setUnreadCount:0];
    r34 = [(id)r32 setHasUnreadDot:0];

label_0x09612c: ;
    r35 = [self overlayView];
    r36 = [(id)r35 reloadAllData];
    if ((*stack_chk_guard) != v8) goto label_0x09615c;
    return;

label_0x09615c: ;

label_0x096078: ;
label_0x096084: ;
label_0x0960c8: ;
label_0x0960dc: ;
label_0x096148: ;
    return;
}

// [0x096160..0x096224]
- (void)recordDisplayedConversation:(id)recordDisplayedConversation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, recordDisplayedConversation, r1, recordDisplayedConversation);
    if (!(r2 & 1)) goto label_0x096190;
    goto label_0x0961b0;
    r3 = [TKKSRuntime safeStringFrom:recordDisplayedConversation selectors:@[@"identifier", @"conversationID", @"conversationId", @"sessionID", @"sessionId", @"trackSameChatIdentifier", @"groupID"]];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x096214;
    r5 = [self accumulatedChatsById];
    r6 = [(id)r5 objectForKeyedSubscript:r3];
    if (!r6) goto label_0x096210;
    r7 = [self recordReadMarkerForItem:r6];
    r8 = [self setLastChatSnapshotSignature:@""];
    r9 = [self chatListVC];
    r10 = [self scheduleSyncChatListFromVC:r9];
    return;

label_0x096190: ;
label_0x0961b0: ;
label_0x096210: ;
label_0x096214: ;
    return;
}

// [0x096224..0x0963c4]
- (void)reconcileDisplayedChat:(id)reconcileDisplayedChat {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = [self readMarkers];
    r2 = [reconcileDisplayedChat identifier];
    r3 = [(id)r1 objectForKeyedSubscript:r2];
    if (!r3) goto label_0x0963b4;
    r4 = [(id)r3 objectForKeyedSubscript:@"message"];
    r5 = [self latestMessageKeyForItem:reconcileDisplayedChat];
    r6 = [(id)r4 isEqualToArray:r5];
    r7 = [reconcileDisplayedChat unreadCount];
    if (r7 > 0) goto label_0x0962c8;
    r8 = [reconcileDisplayedChat hasUnreadDot];
    if (!(r8 & 1)) goto label_0x09634c;

label_0x0962c8: ;
    if (!r6) goto label_0x0962fc;
    r9 = [reconcileDisplayedChat unreadCount];
    r10 = [(id)r3 objectForKeyedSubscript:@"count"];
    r11 = [(id)r10 integerValue];
    if (r9 <= r11) goto label_0x096338;

label_0x0962fc: ;
    r12 = [self readMarkers];
    r13 = [reconcileDisplayedChat identifier];
    r14 = [(id)r12 removeObjectForKey:r13];
    r15 = [self saveReadMarkers];
    goto label_0x0963b4;
    r16 = [reconcileDisplayedChat setUnreadCount:0];
    r17 = [reconcileDisplayedChat setHasUnreadDot:0];
    goto label_0x0963b4;

label_0x09634c: ;
    if ((r12 & 1)) goto label_0x0963b4;
    r18 = [(id)r3 mutableCopy];
    r19 = [self latestMessageKeyForItem:reconcileDisplayedChat];
    r20 = [(id)r18 setObject:r19 forKeyedSubscript:@"message"];
    r21 = [self readMarkers];
    r22 = [reconcileDisplayedChat identifier];
    r23 = [(id)r21 setObject:r18 forKeyedSubscript:r22];
    r24 = [self saveReadMarkers];
    return;

label_0x096338: ;
label_0x0963b4: ;
    return;
}

// [0x0963c4..0x0965a0]
- (void)updateUnreadForItem:(id)updateUnreadForItem fromModel:(id)fromModel debugLog:(id *)debugLog {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal tmp9;
    DYVal v9;
    r1 = [TKKSRuntime safeObjectFrom:fromModel selectors:@[@"conversation"]];
    r2 = [TKKSRuntime safeIntegerFrom:fromModel selectors:@[@"chatCellDisplayUnreadCount"] defaultValue:-1];
    r3 = [TKKSRuntime safeIntegerFrom:fromModel selectors:@[@"chatCellDisplayDotUnreadCount"] defaultValue:-1];
    r4 = [TKKSRuntime safeIntegerFrom:fromModel selectors:@[@"unreadCount"] defaultValue:0];
    r5 = [TKKSRuntime safeIntegerFrom:fromModel selectors:@[@"realUnreadCount"] defaultValue:-1];
    r6 = [TKKSRuntime safeIntegerFrom:r1 selectors:@[@"processedUnreadCount", @"ss_processedUnreadCount"] defaultValue:-1];
    if (!((r6 >> 63) & 1)) goto label_0x096488;
    r7 = [TKKSRuntime safeIntegerFrom:fromModel selectors:@[@"processedUnreadCount", @"displayUnreadCount"] defaultValue:-1];

label_0x096488: ;
    if (r3 <= 0) goto label_0x096498;
    if (!r7) goto label_0x0964b4;
    goto label_0x0964bc;

label_0x096498: ;
    r8 = [TKKSRuntime safeIntegerFrom:fromModel selectors:@[@"dotUnreadCount"] defaultValue:0];
    if (r7) goto label_0x0964bc;

label_0x0964b4: ;
    if (r5 < 1) goto label_0x0964cc;

label_0x0964bc: ;
    if (r7 != 1) goto label_0x0964d0;

label_0x0964cc: ;

label_0x0964d0: ;
    tmp9 = ((r7 != 0) ? ((r2 == 0) ? r5 : ((r2 > 0) ? ((r4 == 0) ? 0 : r2) : v9)) : ((r7 == 0) ? v9 : r7));
    r10 = [updateUnreadForItem setUnreadCount:tmp9];
    r11 = [updateUnreadForItem isMuted];
    if (!r11) goto label_0x096528;
    r12 = [updateUnreadForItem unreadCount];
    if (0 < 1) goto label_0x096528;
    if (r12) goto label_0x096528;
    r13 = [updateUnreadForItem setUnreadCount:0];
    r14 = [updateUnreadForItem isMuted];
    r15 = [updateUnreadForItem unreadCount];
    r16 = [updateUnreadForItem setHasUnreadDot:((r14 == 0) ? (0 == 0) : (0 > 0))];
    if (!debugLog) goto label_0x09658c;
    r17 = [NSString stringWithFormat:@"d=%ld,dot=%ld,real=%ld,proc=%ld,r=%ld"];
    *debugLog = r17;
    return;

label_0x096528: ;
label_0x09658c: ;
    return;
}

// [0x0965a0..0x096fa4]
- (id)convertChatModel:(id)convertChatModel index:(NSUInteger)index debugLog:(id *)debugLog {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104;
    DYVal v0, v2, v29, v3, v8, v9;
    if (!convertChatModel) goto label_0x096618;
    r1 = [TKKSRuntime safeObjectFrom:convertChatModel selectors:@[@"conversation"]];
    r2 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved", @"shouldHide"] defaultValue:0];
    if ((r2 & 1)) goto label_0x096610;
    r3 = [TKKSRuntime safeBoolFrom:r1 selectors:@[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved"] defaultValue:0];
    if (!(r3 & 1)) goto label_0x096620;

label_0x096610: ;
    goto label_0x096da0;

label_0x096618: ;
    goto label_0x096da4;

label_0x096620: ;
    r4 = [[TKKSChatItem alloc] init];
    r5 = [(id)r4 setNativeModel:convertChatModel];
    r6 = [NSIndexPath indexPathForRow:index inSection:0];
    r7 = [(id)r4 setNativeIndexPath:r6];
    r8 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"sessionId", @"trackSameChatIdentifier", @"groupID"]];
    r9 = [(id)r8 length];
    if (r9) goto label_0x0966a8;
    r10 = [NSString stringWithFormat:@"chat_%lu"];
    r11 = [(id)r4 setIdentifier:r10];
    if (r9) goto label_0x0966b8;

label_0x0966b8: ;
    r12 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"name", @"groupName", @"nameForKVO", @"liveCustomServiceConName"]];
    r13 = [(id)r12 length];
    r14 = [(id)r4 setTitle:((r13 == 0) ? @"抖音会话" : r12)];
    r15 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"displayText", @"displayAttributedText", @"hintOptDisplayText", @"dsMessageHint"]];
    r16 = [(id)r4 setSubtitle:((r15 == 0) ? @"" : r15)];
    r17 = [TKKSRuntime safeObjectFrom:convertChatModel selectors:@[@"conversation"]];
    r18 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"stickOnTop"] defaultValue:0];
    r19 = [(id)r4 setIsPinned:r18];
    r20 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"isMute", @"mute", @"isMuted", @"shouldMute"] defaultValue:0];
    if (!(r20 & 1)) goto label_0x09677c;
    goto label_0x096794;

label_0x09677c: ;
    r21 = [TKKSRuntime safeBoolFrom:r17 selectors:@[@"mute", @"isMute", @"muted", @"shouldMute", @"isMuted"] defaultValue:0];

label_0x096794: ;
    r22 = [(id)r4 setIsMuted:v2];
    r23 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"isFromIMSDK"] defaultValue:1];
    r24 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"isOfficialAccount", @"shouldBeConsideredAsNoticeWhenSorting", @"isEcomBox", @"isEcomBoxSession", @"isHiHiBox", @"isHiHiBoxSession", @"isAuthorService", @"isFormatAssistant", @"isAIAssistantInIM"] defaultValue:0];
    r25 = [TKKSRuntime safeIntegerFrom:convertChatModel selectors:@[@"boxType"] defaultValue:0];
    r26 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"officialRoleTag"]];
    if ((r24 & 1)) goto label_0x096820;
    if (r25 > 0) goto label_0x096820;
    r27 = [(id)r26 length];

label_0x096820: ;
    r28 = [self updateUnreadForItem:r4 fromModel:convertChatModel debugLog:((debugLog != 0) ? (v29 - 0x60) : 0)];
    r29 = [self extractAvatarURLFromModel:convertChatModel];
    r30 = [(id)r4 setAvatarURL:r29];
    r31 = [TKKSRuntime safeObjectFrom:convertChatModel selectors:@[@"avatarImage", @"dsAvatarImage"]];
    r32 = [UIImage class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r32, convertChatModel, @[@"avatarImage", @"dsAvatarImage"]);
    if (!(r33 & 1)) goto label_0x0968a0;
    r34 = [(id)r4 setPlaceholderAvatar:convertChatModel];

label_0x0968a0: ;
    r35 = [TKKSRuntime safeObjectFrom:convertChatModel selectors:@[@"updateDate"]];
    r36 = [NSDate class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r36, convertChatModel, @[@"updateDate"]);
    if (!(r37 & 1)) goto label_0x096914;
    r38 = [NSCalendar currentCalendar];
    r39 = [(id)r38 isDateInToday:r35];
    if (!r39) goto label_0x096924;
    r40 = [(id)r38 todayFormatter];
    goto label_0x096934;
    r41 = [(id)r4 setTimeText:@""];
    goto label_0x096958;

label_0x096924: ;
    r42 = [(id)v0 dayFormatter];
    r43 = [(id)r42 stringFromDate:r35];
    r44 = [(id)r4 setTimeText:r43];

label_0x096958: ;
    r45 = [TKKSRuntime safeIntegerFrom:convertChatModel selectors:@[@"type"] defaultValue:0];
    r46 = [TKKSRuntime safeIntegerFrom:convertChatModel selectors:@[@"type", @"conversationType"] defaultValue:0];
    r47 = [TKKSRuntime safeIntegerFrom:convertChatModel selectors:@[@"participantsCount"] defaultValue:0];
    r48 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"isFansGroup", @"isLiveFansGroupOrContentCreatorFansGroup"] defaultValue:0];
    r49 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"groupName", @"groupID"]];
    r50 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"ownerUid", @"creatorUid"]];
    r51 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"peerID", @"secPeerID"]];
    r52 = [(id)r4 identifier];
    r53 = [(id)r52 hasPrefix:@"0:1:"];
    r54 = [TKKSRuntime safeObjectFrom:convertChatModel selectors:@[@"peerUser", @"user", @"chatUser", @"peerIMUser"]];
    r55 = [TKKSRuntime safeStringFrom:convertChatModel selectors:@[@"liveCustomServiceConName"]];
    r56 = [TKKSRuntime safeStringFrom:r54 selectors:@[@"enterpriseVerifyReason"]];
    r57 = [TKKSRuntime safeBoolFrom:convertChatModel selectors:@[@"isEcommerceKefuIM", @"isEcommerceKefuNotice", @"isBusinessAccount", @"isEnterpriseUser", @"isMerchantUser", @"isLiveCustomService", @"isCustomerService", @"isPigeonChat"] defaultValue:0];
    if (!(r57 & 1)) goto label_0x096aac;
    goto label_0x096aec;

label_0x096aac: ;
    r58 = [TKKSRuntime safeBoolFrom:r54 selectors:@[@"isEnterpriseUser", @"isBusinessAccount", @"isMerchantUser", @"isEcommerceKefuIM", @"isBlueVerify"] defaultValue:0];
    if ((r58 & 1)) goto label_0x096aec;
    r59 = [TKKSRuntime safeBoolFrom:r54 selectors:@[@"isEcommerceKefuIM", @"isBusinessAccount", @"isCustomerService"] defaultValue:0];
    if ((r59 & 1)) goto label_0x096aec;
    r60 = [(id)r59 length];
    if (!r60) goto label_0x096e10;

label_0x096aec: ;

label_0x096af0: ;
    if (((v8 == 0x64) & 1)) goto label_0x096b18;
    if (r46 == 2) goto label_0x096b18;
    r61 = [(id)v0 length];
    if (!r61) goto label_0x096c74;

label_0x096b18: ;

label_0x096b28: ;
    r62 = [(id)r4 setCategory:v2];
    r63 = [(id)r4 category];
    if (!r63) goto label_0x096b50;
    r64 = [(id)r4 category];
    if (r64 != 1) goto label_0x096b78;

label_0x096b50: ;
    r65 = [(id)v0 populateStreakForModel:convertChatModel conversation:v3 peerUser:r54 intoItem:r4 nativeState:(v29 - 0x68)];
    goto label_0x096b80;

label_0x096b78: ;
    r66 = [(id)r4 category];
    if (r66) goto label_0x096c18;
    r67 = [TKKSRuntime safeIntegerFrom:r54 selectors:@[@"followStatus", @"relationType", @"followState"] defaultValue:-1];
    r68 = [TKKSRuntime safeIntegerFrom:r54 selectors:@[@"followerStatus"] defaultValue:-1];
    if (!((r67 >> 63) & 1)) goto label_0x096bc8;
    r69 = [TKKSRuntime safeIntegerFrom:convertChatModel selectors:@[@"followStatus", @"relationType"] defaultValue:-1];

label_0x096bc8: ;
    if (r69 == 2) goto label_0x096c0c;
    if (r69 == 1) goto label_0x096c0c;
    r70 = [TKKSRuntime strictBoolFrom:r54 selectors:@[@"isMutualFollow", @"isFriend", @"isFamiliar"] defaultValue:0];
    if ((r70 & 1)) goto label_0x096c0c;
    r71 = [TKKSRuntime strictBoolFrom:convertChatModel selectors:@[@"isMutualFollow", @"isFriend", @"isFamiliar"] defaultValue:0];
    if (!(r71 & 1)) goto label_0x096e50;

label_0x096c0c: ;

label_0x096c10: ;
    r72 = [(id)r4 setIsMutualFriend:v2];

label_0x096c18: ;
    if (1 hi 11) goto label_0x096d60;
    if (!1) goto label_0x096d60;
    r73 = [(id)r4 streakDays];
    if (r73 < 1) goto label_0x096c98;
    r74 = [(id)r4 streakDimmed];
    r75 = [NSString stringWithFormat:@" gray=%d state=%ld via=%@"];
    goto label_0x096ca4;

label_0x096c74: ;
    r76 = [(id)v0 length];
    if (!(v9 & 1)) goto label_0x096db4;
    if (((r76 > 0) & 1)) goto label_0x096b18;
    goto label_0x096dcc;

label_0x096c98: ;

label_0x096ca4: ;
    r77 = [(id)r4 title];
    r78 = [(id)r4 isMuted];
    r79 = [(id)r4 unreadCount];
    r80 = [(id)r4 streakDays];
    r81 = [(id)r4 streakText];
    r82 = [(id)r4 category];
    r83 = [NSString stringWithFormat:@"[Chat#%lu] %@ | type=%ld imsdk=%d mute=%d merch=%d u=%ld(%@) spark=%ld(%@)%@ -> cat=%ld"];
    *r23 = r83;
    return r4;

label_0x096db4: ;
    r84 = [(id)v0 length];
    if (r84) goto label_0x096dcc;
    if ((v8 - 1) < 2) goto label_0x096b18;

label_0x096dcc: ;
    r85 = [(id)r4 title];
    r86 = [(id)r85 length];
    if (!r86) goto label_0x096e1c;
    r87 = [(id)r4 title];
    r88 = [(id)r87 hasSuffix:@"旗舰店"];
    if (!(r88 & 1)) goto label_0x096e24;
    goto label_0x096f80;
    r89 = [(id)r56 length];
    goto label_0x096af0;

label_0x096e1c: ;
    goto label_0x096f84;

label_0x096e24: ;
    r90 = [(id)r4 title];
    r91 = [(id)r90 hasSuffix:@"专卖店"];
    if (!(r91 & 1)) goto label_0x096e5c;
    goto label_0x096f7c;
    r92 = [(id)r4 streakDays];
    goto label_0x096c10;

label_0x096e5c: ;
    r93 = [(id)r4 title];
    r94 = [(id)r93 hasSuffix:@"专营店"];
    if (!(r94 & 1)) goto label_0x096e8c;
    goto label_0x096f74;

label_0x096e8c: ;
    r95 = [(id)r4 title];
    r96 = [(id)r95 hasSuffix:@"自营店"];
    if (!(r96 & 1)) goto label_0x096eb8;
    goto label_0x096f70;

label_0x096eb8: ;
    r97 = [(id)r4 title];
    r98 = [(id)r97 hasSuffix:@"官方店"];
    if (!(r98 & 1)) goto label_0x096ee4;
    goto label_0x096f6c;

label_0x096ee4: ;
    r99 = [(id)r4 title];
    r100 = [(id)r99 hasSuffix:@"官方客服"];
    if (!(r100 & 1)) goto label_0x096f10;
    goto label_0x096f68;

label_0x096f10: ;
    r101 = [(id)r4 title];
    r102 = [(id)r101 hasSuffix:@"客服"];
    if (!(r102 & 1)) goto label_0x096f3c;
    goto label_0x096f64;

label_0x096f3c: ;
    r103 = [(id)r4 title];
    r104 = [(id)r103 containsString:@"旗舰店"];
    goto label_0x096b28;

label_0x0966a8: ;
label_0x096914: ;
label_0x096934: ;
label_0x096b80: ;
label_0x096d60: ;
label_0x096da0: ;
label_0x096da4: ;
label_0x096e10: ;
label_0x096e50: ;
label_0x096f64: ;
label_0x096f68: ;
label_0x096f6c: ;
label_0x096f70: ;
label_0x096f74: ;
label_0x096f7c: ;
label_0x096f80: ;
label_0x096f84: ;
    return (id)DYVal();
}

// [0x096fa4..0x09762c]
- (void)recordStreakFromTagComponent:(id)recordStreakFromTagComponent viewConfig:(id)viewConfig manager:(id)manager {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x68;
    DYVal v0, v29, v8;
    double d0 = 0.0, d1 = 0.0;
    if (!recordStreakFromTagComponent) goto label_0x097610;
    r1 = [TKKSRuntime safeObjectFrom:manager selectors:@[@"conversation"]];
    r2 = [TKKSRuntime safeStringFrom:r1 selectors:@[@"identifier", @"conversationID", @"conversationId"]];
    r3 = [(id)r2 length];
    if (r3) goto label_0x097038;
    r4 = [TKKSRuntime safeStringFrom:recordStreakFromTagComponent selectors:@[@"conversationID"]];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x097608;
    if (!viewConfig) goto label_0x097168;
    r6 = [TKKSRuntime safeObjectFrom:manager selectors:@[@"currentStreakFlameInfo"]];
    r7 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"days"] defaultValue:0];
    if (r7 > 0) goto label_0x097094;
    r8 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"realDays"] defaultValue:0];

label_0x097094: ;
    r9 = [TKKSRuntime safeStringFrom:r6 selectors:@[@"level"]];
    r10 = [TKKSRuntime safeIntegerFrom:r6 selectors:@[@"state"] defaultValue:-1];
    r11 = [TKKSRuntime safeStringFrom:viewConfig selectors:@[@"streakDefaultIconImageName"]];
    r12 = [TKKSRuntime safeStringFrom:viewConfig selectors:@[@"streakText"]];
    r13 = [TKKSRuntime safeObjectFrom:viewConfig selectors:@[@"streakAttributedText"]];
    r14 = [NSAttributedString class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, viewConfig, @[@"streakAttributedText"]);
    if (!(r15 & 1)) goto label_0x097228;
    r16 = [(id)r12 length];
    if (!r16) goto label_0x097238;
    goto label_0x097250;

label_0x097168: ;
    r17 = [0 length];
    if (!r17) goto label_0x097230;
    r18 = [NSScanner scannerWithString:0];
    r19 = [NSCharacterSet decimalDigitCharacterSet];
    r20 = [(id)r19 invertedSet];
    r21 = [(id)r18 scanCharactersFromSet:r20 intoString:0];
    r22 = [(id)r18 scanInteger:(v29 - 0x60)];
    goto label_0x09753c;

label_0x097228: ;
    goto label_0x0972e0;

label_0x097230: ;
    goto label_0x09753c;

label_0x097238: ;
    r23 = [(id)r20 string];

label_0x097250: ;
    r24 = [(id)r20 string];
    r25 = [NSCharacterSet decimalDigitCharacterSet];
    r26 = [(id)r24 rangeOfCharacterFromSet:r25];
    if (r26 != 9223372036854775807) goto label_0x097294;
    goto label_0x0972d4;
    r27 = [(id)r20 attribute:(*NSForegroundColorAttributeName) atIndex:r26 effectiveRange:0];
    r28 = [UIColor class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, (*NSForegroundColorAttributeName), r26);
    if (!(r29 & 1)) goto label_0x0972cc;

label_0x0972cc: ;

label_0x0972d4: ;

label_0x0972e0: ;
    r30 = [r20[0xf60] safeStringFrom:viewConfig selectors:@[@"streakIconURL"]];
    r31 = [r20[0xf60] safeObjectFrom:viewConfig selectors:@[@"streakIconImage"]];
    if (r31) goto label_0x097354;
    r32 = [(id)r30 length];
    if (!r32) goto label_0x097334;
    goto label_0x097354;

label_0x097334: ;
    r33 = [r20[0xf60] safeObjectFrom:viewConfig selectors:@[@"streakDefaultIconImage"]];
    r34 = [UIImage class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r34, viewConfig, @[@"streakDefaultIconImage"]);
    if (!(r35 & 1)) goto label_0x097374;
    goto label_0x097378;

label_0x097374: ;

label_0x097378: ;
    r36 = [r20[0xf60] safeObjectFrom:viewConfig selectors:@[@"streakTextColor"]];
    if (v8) goto label_0x0973c0;
    r37 = [UIColor class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37, viewConfig, @[@"streakTextColor"]);
    if (!(r38 & 1)) goto label_0x0973bc;
    goto label_0x0973c0;

label_0x0973bc: ;

label_0x0973c0: ;
    r39 = hook_or_fn_0x0a6610(r10, r9);
    if ((r39 & 1)) goto label_0x0973e0;
    r40 = hook_or_fn_0x0a6610(-1, r11);
    if (!(r40 & 1)) goto label_0x0973e8;
    goto label_0x0974b8;

label_0x0973e8: ;
    r41 = [(id)r30 lowercaseString];
    r42 = [(id)r41 containsString:@"chat_days_disable"];
    if (!(r42 & 1)) goto label_0x097414;
    goto label_0x0974b4;
    if (r10 <= 0) goto label_0x097424;
    goto label_0x0974b4;

label_0x097424: ;
    r43 = [0 getRed:(v29 - 0x60) green:(v29 - 0x68) blue:(v29 - 0x70) alpha:(v29 - 0x78)];
    if (!r43) goto label_0x0974b0;
    if (d0 ls 0.0) goto label_0x0974b0;
    if (d0 <= 0.15) goto label_0x0974b0;
    if (d1 <= 0.9) goto label_0x0974b0;

label_0x0974b0: ;
    if (v0 <= 0) goto label_0x0974e0;
    goto label_0x09753c;

label_0x0974e0: ;
    r44 = [v0[0xf60] safeObjectFrom:recordStreakFromTagComponent selectors:@[@"consecutiveChatModel"]];
    r45 = [v0[0xf60] safeBoolFrom:r44 selectors:@[@"shouldRender"] defaultValue:1];
    r46 = [v0[0xf60] safeIntegerFrom:r44 selectors:@[@"chatDays"] defaultValue:0];
    if (!r45) goto label_0x097624;
    if (r46 <= 0) goto label_0x097184;
    r47 = [NSThread isMainThread];
    if (!r47) goto label_0x0975cc;
    (&local_0x68[0x10])(&local_0x68, r44, @[@"chatDays"]);
    return;
    goto label_0x0975d8;
    r48 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x68, r44, @[@"chatDays"]);
    return;

label_0x097624: ;
    goto label_0x097184;

label_0x097038: ;
label_0x097184: ;
label_0x097294: ;
label_0x097354: ;
label_0x0973e0: ;
label_0x097414: ;
label_0x0974b4: ;
label_0x0974b8: ;
label_0x09753c: ;
label_0x0975cc: ;
label_0x0975d8: ;
label_0x097608: ;
label_0x097610: ;
    return;
}

// [0x09762c..0x0976cc]
- (id)nativeStreakIconForLevel:(id)nativeStreakIconForLevel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w1;
    r1 = nativeStreakIconForLevel.length;
    if (!r1) goto label_0x0976a0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMConsecutiveChatIcon")) goto label_0x0976a4;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"iconImageWithLevel:flamePetElfIconName:", nativeStreakIconForLevel);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEIMConsecutiveChatIcon"), r2, nativeStreakIconForLevel);
    if (!(r3 & 1)) goto label_0x0976a0;
    r4 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEIMConsecutiveChatIcon"), r2, nativeStreakIconForLevel);
    r5 = [UIImage class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, nativeStreakIconForLevel, 0);
    if ((r6 & 1)) goto label_0x0976a4;

label_0x0976a0: ;
    return 0;
    if (w1 != 1) goto label_0x0976c8;
    r7 = DY_SDK_CALL(objc_begin_catch, 0);
    r8 = DY_SDK_CALL(objc_end_catch, r7);
    goto label_0x0976a0;

label_0x0976c8: ;
    r9 = __Unwind_Resume();

label_0x0976a4: ;
    return (id)DYVal();
}

// [0x0976cc..0x0977cc]
- (id)didRenewLegacyStreakForConversation:(id)didRenewLegacyStreakForConversation peerUser:(id)peerUser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    if (!didRenewLegacyStreakForConversation) goto label_0x0977b0;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"didConsecutiveChatTodayOnConversation:peerUser:", didRenewLegacyStreakForConversation, peerUser);
    r2 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEIMChatListConsecutiveChatDaysHintProvider") selectors:@[@"sharedInstance"]];
    r3 = [(id)r2 methodSignatureForSelector:r1];
    if (!r3) goto label_0x097788;
    r4 = [(id)r3 numberOfArguments];
    if (r4 != 4) goto label_0x097788;
    r5 = [(id)r3 methodReturnType];
    if ((*r5) != 0x42) goto label_0x097788;
    r6 = objc_msgSend(r2, r1, didRenewLegacyStreakForConversation);
    r7 = [NSNumber numberWithBool:r6];
    goto label_0x09778c;

label_0x097788: ;
    goto label_0x0977b4;
    goto label_0x0977a0;
    goto label_0x0977a0;

label_0x0977a0: ;
    if (w1 != 1) goto label_0x0977c8;
    r8 = DY_SDK_CALL(objc_begin_catch);
    r9 = DY_SDK_CALL(objc_end_catch, r8);

label_0x0977b0: ;
    return 0;

label_0x0977c8: ;
    r10 = __Unwind_Resume();

label_0x09778c: ;
label_0x0977b4: ;
    return (id)DYVal();
}

// [0x0977cc..0x0983e0]
- (id)populateStreakForModel:(id)populateStreakForModel conversation:(id)conversation peerUser:(id)peerUser intoItem:(id)intoItem nativeState:(NSInteger *)nativeState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126;
    DYVal v0, v2, v8, w1;
    r1 = [intoItem identifier];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x0978c0;
    r3 = [self streakCacheBySessionId];
    r4 = [intoItem identifier];
    r5 = [(id)r3 objectForKeyedSubscript:r4];
    if (!r5) goto label_0x0978cc;
    r6 = [(id)r5 days];
    if (r6 > 0) goto label_0x097888;
    r7 = [(id)r5 text];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x0979f4;
    r9 = [(id)r5 days];
    r10 = [intoItem setStreakDays:r9];
    r11 = [(id)r5 text];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x097920;
    r13 = [(id)r5 text];
    goto label_0x097944;

label_0x0978c0: ;
    goto label_0x098340;

label_0x0978cc: ;
    r14 = [v8[0xf60] safeStringFrom:conversation selectors:@[@"identifier", @"conversationID", @"conversationId"]];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x0979ec;
    r16 = [self streakCacheBySessionId];
    r17 = [(id)r16 objectForKeyedSubscript:r14];
    if (r17) goto label_0x097860;
    goto label_0x0979f4;

label_0x097920: ;
    r18 = [(id)r17 days];
    r19 = [(id)g_data_0x765790 stringWithFormat:@"%ld"];
    r20 = [intoItem setStreakText:r19];
    r21 = [(id)r17 iconURL];
    r22 = [intoItem setStreakIconURL:r21];
    r23 = [(id)r17 iconImage];
    r24 = [intoItem setStreakIconImage:r23];
    r25 = [(id)r17 textColor];
    r26 = [intoItem setStreakTextColor:r25];
    r27 = [(id)r17 level];
    r28 = [intoItem setStreakLevel:r27];
    r29 = [(id)r17 dimmed];
    r30 = [intoItem setStreakDimmed:r29];
    r31 = [(id)r17 nativeState];
    *nativeState = r31;
    goto label_0x0979fc;

label_0x0979f4: ;

label_0x0979fc: ;
    r32 = [TKKSRuntime safeObjectFrom:conversation selectors:@[@"sharedSyncedExt", @"syncedExt"]];
    r33 = [NSDictionary class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, conversation, @[@"sharedSyncedExt", @"syncedExt"]);
    if ((r34 & 1)) goto label_0x097a58;
    r35 = [TKKSRuntime safeObjectFrom:populateStreakForModel selectors:@[@"sharedSyncedExt", @"syncedExt"]];

label_0x097a58: ;
    r36 = [NSDictionary class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r36);
    if (!(r37 & 1)) goto label_0x098338;
    r38 = [(id)r35 objectForKeyedSubscript:@"a:consecutive_conv_switch_off"];
    r39 = [NSString class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r39, @"a:consecutive_conv_switch_off");
    if (!(r40 & 1)) goto label_0x097ae8;
    r41 = [(id)r38 isEqualToString:@"1"];
    if ((r41 & 1)) goto label_0x098330;
    r42 = [(id)r38 lowercaseString];
    r43 = [(id)r42 isEqualToString:@"true"];
    if (!(r43 & 1)) goto label_0x097ae8;
    goto label_0x098330;

label_0x097ae8: ;
    r44 = [intoItem streakDays];
    r45 = [intoItem streakLevel];
    r46 = [intoItem streakText];
    r47 = [intoItem streakDimmed];
    r48 = [(id)r35 objectForKeyedSubscript:@"a:consecutive_chat"];
    r49 = [r38[0xb88] class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r49, @"a:consecutive_chat");
    if (!(r50 & 1)) goto label_0x097b98;
    r51 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r52 = [(id)r48 stringByTrimmingCharactersInSet:r51];
    goto label_0x097b9c;

label_0x097b98: ;

label_0x097b9c: ;
    r53 = [0 hasPrefix:@"{"];
    if (!(r53 & 1)) goto label_0x097bbc;
    goto label_0x097bd8;

label_0x097bbc: ;
    r54 = [0 componentsSeparatedByString:@":"];

label_0x097bd8: ;
    r55 = DY_SDK_CALL(NSSelectorFromString, @"currentStreakInfoModelWithSharedSyncedExt:");
    r56 = [(id)r54 count];
    if (r56 hi 2) goto label_0x097d18;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMConsecutiveChatDaysUtils")) goto label_0x097d18;
    r57 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEIMConsecutiveChatDaysUtils"), r55);
    if (!(r57 & 1)) goto label_0x097d20;
    r58 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEIMConsecutiveChatDaysUtils"), r55, r35);
    if (!r58) goto label_0x097d28;
    r59 = [TKKSRuntime safeIntegerFrom:r58 selectors:@[@"days"] defaultValue:0];
    if (r59 > 0) goto label_0x097c6c;
    r60 = [TKKSRuntime safeIntegerFrom:r58 selectors:@[@"realDays"] defaultValue:0];

label_0x097c6c: ;
    r61 = [TKKSRuntime safeIntegerFrom:r58 selectors:@[@"state"] defaultValue:0];
    r62 = [TKKSRuntime safeStringFrom:r58 selectors:@[@"level"]];
    r63 = hook_or_fn_0x0a6610(r61, r62, r58, @[@"level"]);
    if (@selector(iconOnlyMode) != 1) goto label_0x097df8;
    if (r47 == r63) goto label_0x097d30;

label_0x097cf0: ;
    r64 = [intoItem setStreakIconImage:0];
    r65 = [intoItem setStreakIconURL:0];
    r66 = [intoItem setStreakTextColor:0];
    goto label_0x097d60;

label_0x097d18: ;
    goto label_0x097e08;

label_0x097d20: ;
    goto label_0x097e08;

label_0x097d28: ;
    goto label_0x097e00;

label_0x097d30: ;
    r67 = [(id)v0 length];
    if (!r67) goto label_0x097d60;
    r68 = [(id)r62 length];
    if (!r68) goto label_0x097d60;
    r69 = [(id)r68 isEqualToString:r62];
    if (!(r69 & 1)) goto label_0x097cf0;

label_0x097d60: ;
    if (r44 == v0) goto label_0x097d7c;

label_0x097d7c: ;
    *v8 = r61;
    r70 = [(id)r62 length];
    if (!r70) goto label_0x097db4;
    r71 = [TKKSRuntime safeStringFrom:r58 selectors:@[@"simplifyText", @"text"]];
    r72 = [(id)r71 length];
    if (!r72) goto label_0x097df0;
    r73 = [(id)r71 length];
    if (r73 hi 8) goto label_0x097df0;
    r74 = [NSDate date];
    r75 = [(id)r74 timeIntervalSince1970];
    if ((0 & 1)) goto label_0x097f00;
    r76 = [(id)r54 count];
    if (r76 < 3) goto label_0x097f00;
    r77 = [(id)r54 objectAtIndexedSubscript:0];
    r78 = [(id)r77 integerValue];
    r79 = [(id)r54 objectAtIndexedSubscript:1];
    r80 = [(id)r79 integerValue];
    r81 = [(id)r54 objectAtIndexedSubscript:2];
    r82 = [(id)r81 integerValue];
    if (r78 < 1) goto label_0x097fb4;
    if (r82 <= 1) goto label_0x097f60;
    if (r80 < 1) goto label_0x097ef8;
    if (!(((*r80) > 0) & 1)) goto label_0x0980f4;

label_0x097ef8: ;
    goto label_0x098188;

label_0x097f00: ;
    if ((v0 < 1) != 1) goto label_0x097f60;
    r83 = [0 dataUsingEncoding:4];
    if (!r83) goto label_0x097f6c;
    r84 = [NSJSONSerialization JSONObjectWithData:r83 options:0 error:0];
    goto label_0x097f70;

label_0x097f60: ;
    goto label_0x098180;

label_0x097f6c: ;
    r85 = [NSDictionary class];
    r86 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r85);
    if (!(r86 & 1)) goto label_0x097fac;
    r87 = [0 objectForKeyedSubscript:@"days"];
    if (!r87) goto label_0x097fbc;
    goto label_0x097fd8;

label_0x097fac: ;
    goto label_0x098170;

label_0x097fb4: ;
    goto label_0x098178;

label_0x097fbc: ;
    r88 = [0 objectForKeyedSubscript:@"chat_days"];
    r89 = [0 objectForKeyedSubscript:@"end"];
    if (!r89) goto label_0x098010;
    goto label_0x09802c;

label_0x098010: ;
    r90 = [0 objectForKeyedSubscript:@"expire_time"];
    r91 = DY_SDK_CALL(objc_opt_respondsToSelector, r90, @selector(integerValue), @"expire_time");
    if (!(r91 & 1)) goto label_0x098058;
    r92 = [(id)r90 integerValue];
    goto label_0x09805c;

label_0x098058: ;

label_0x09805c: ;
    r93 = DY_SDK_CALL(objc_opt_respondsToSelector, r88, @selector(integerValue));
    if (!(r93 & 1)) goto label_0x0980e0;
    r94 = [(id)r88 integerValue];
    if (r94 < 1) goto label_0x0980ec;
    if (0 <= 1) goto label_0x098160;
    r95 = [(id)r88 integerValue];
    r96 = [0 objectForKeyedSubscript:@"state"];
    r97 = DY_SDK_CALL(objc_opt_respondsToSelector, r96, @selector(integerValue), @"state");
    if (!(r97 & 1)) goto label_0x098140;
    r98 = [(id)r96 integerValue];
    *(r78 + -43200) = r98;
    goto label_0x098148;

label_0x0980e0: ;
    goto label_0x098160;

label_0x0980ec: ;
    goto label_0x098160;

label_0x0980f4: ;
    if (peerUser) goto label_0x098104;
    r99 = [intoItem category];
    if (r99 != 1) goto label_0x098388;

label_0x098104: ;
    r100 = [self didRenewLegacyStreakForConversation:conversation peerUser:peerUser];
    if (!r100) goto label_0x09837c;
    r101 = [(id)r100 boolValue];
    goto label_0x098380;

label_0x098140: ;

label_0x098148: ;
    r102 = hook_or_fn_0x0a6610(0);

label_0x098178: ;

label_0x098180: ;
    if (r95 < 1) goto label_0x09831c;
    r103 = [intoItem setStreakDays:r95];
    r104 = [(id)r100 length];
    if (r104) goto label_0x0981c4;
    r105 = [NSString stringWithFormat:@"%ld"];

label_0x0981c4: ;
    r106 = [intoItem setStreakText:r105];
    r107 = [(id)r106 length];
    if (r107) goto label_0x098278;
    r108 = [(id)r35 objectForKeyedSubscript:@"a:consecutive_chat_level_new"];
    if (!r108) goto label_0x09820c;
    goto label_0x098228;

label_0x09820c: ;
    r109 = [(id)r35 objectForKeyedSubscript:@"a:consecutive_chat_level"];
    r110 = [NSString class];
    r111 = DY_SDK_CALL(objc_opt_isKindOfClass, r109, r110, @"a:consecutive_chat_level");
    if (!(r111 & 1)) goto label_0x098244;
    goto label_0x098268;

label_0x098244: ;
    r112 = DY_SDK_CALL(objc_opt_respondsToSelector, r109, @selector(stringValue));
    if (!(r112 & 1)) goto label_0x098270;
    r113 = [(id)r109 stringValue];

label_0x098278: ;
    r114 = [intoItem setStreakLevel:v2];
    if (((r100 != 0) & 1)) goto label_0x0982a0;
    r115 = hook_or_fn_0x0a6610((*(r100 != 0)));
    r116 = [intoItem setStreakDimmed:r115];
    r117 = [intoItem streakDimmed];
    if ((r117 & 1)) goto label_0x098318;
    r118 = [intoItem streakIconImage];
    if (r118) goto label_0x098314;
    r119 = [intoItem streakIconURL];
    r120 = [(id)r119 length];
    if (r120) goto label_0x098314;
    r121 = [(id)r95 length];
    if (!r121) goto label_0x098374;
    r122 = [self nativeStreakIconForLevel:r95];
    r123 = [intoItem setStreakIconImage:r122];

label_0x098318: ;

label_0x09831c: ;
    return @"raw-json";

label_0x098374: ;
    goto label_0x098318;

label_0x09837c: ;
    goto label_0x098188;

label_0x098388: ;
    goto label_0x097ef8;
    goto label_0x0983ac;
    goto label_0x0983ac;
    goto label_0x0983c4;
    goto label_0x0983ac;

label_0x0983ac: ;
    goto label_0x0983b4;

label_0x0983b4: ;

label_0x0983c4: ;
    if (w1 != 1) goto label_0x0983dc;
    r124 = DY_SDK_CALL(objc_begin_catch);
    r125 = DY_SDK_CALL(objc_end_catch, r124);
    goto label_0x097e08;

label_0x0983dc: ;
    r126 = __Unwind_Resume();

label_0x097860: ;
label_0x097888: ;
label_0x097944: ;
label_0x0979ec: ;
label_0x097db4: ;
label_0x097df0: ;
label_0x097df8: ;
label_0x097e00: ;
label_0x097e08: ;
label_0x097f70: ;
label_0x097fd8: ;
label_0x09802c: ;
label_0x098160: ;
label_0x098170: ;
label_0x098188: ;
label_0x098228: ;
label_0x098268: ;
label_0x098270: ;
label_0x0982a0: ;
label_0x098314: ;
label_0x098330: ;
label_0x098338: ;
label_0x098340: ;
label_0x098380: ;
    return (id)DYVal();
}

// [0x0983e0..0x098504]
- (id)extractAvatarURLFromModel:(id)extractAvatarURLFromModel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [TKKSRuntime safeObjectFrom:extractAvatarURLFromModel selectors:@[@"avatarURLModel", @"avatarIconURLModel", @"secondaryAvatarURLModel"]];
    r2 = [self urlStringFromAWEURLModel:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x09843c;
    goto label_0x0984ec;

label_0x09843c: ;
    r4 = [TKKSRuntime safeStringFrom:extractAvatarURLFromModel selectors:@[@"avatar", @"avatarForKVO", @"liveCustomServiceConAvatar"]];
    r5 = [(id)r4 hasPrefix:@"http"];
    if (!r5) goto label_0x098478;
    goto label_0x0984e8;

label_0x098478: ;
    r6 = [TKKSRuntime safeObjectFrom:extractAvatarURLFromModel selectors:@[@"peerUser"]];
    if (!r6) goto label_0x0984e0;
    r7 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURL"]];
    r8 = [(id)r4 urlStringFromAWEURLModel:r7];
    r9 = [(id)r8 length];
    if (r9) goto label_0x0984d8;
    goto label_0x0984e4;

label_0x0984e0: ;
    return 0;

label_0x0984d8: ;
label_0x0984e4: ;
label_0x0984e8: ;
label_0x0984ec: ;
    return (id)DYVal();
}

// [0x098504..0x098658]
- (id)urlStringFromAWEURLModel:(id)urlStringFromAWEURLModel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal cond;
    if (!urlStringFromAWEURLModel) goto label_0x09853c;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r1, urlStringFromAWEURLModel);
    if (!(r2 & 1)) goto label_0x098544;
    goto label_0x098648;

label_0x09853c: ;
    goto label_0x098648;

label_0x098544: ;
    r3 = [NSURL class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r3);
    if (!(r4 & 1)) goto label_0x098570;
    r5 = [urlStringFromAWEURLModel absoluteString];
    goto label_0x098648;

label_0x098570: ;
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r6);
    if (!(r7 & 1)) goto label_0x0985ac;
    r8 = urlStringFromAWEURLModel.firstObject;
    r9 = [r5[0xb88] class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    goto label_0x098644;
    r11 = [TKKSRuntime safeObjectFrom:urlStringFromAWEURLModel selectors:@[@"originURLList", @"URLList", @"urlList"]];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r13 & 1)) goto label_0x09860c;
    r14 = [(id)r11 count];
    if (!r14) goto label_0x09860c;
    r15 = [(id)r11 firstObject];
    r16 = [((cond != 0) ? r8 : 0)[0xb88] class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r17 & 1)) goto label_0x098614;
    goto label_0x098640;

label_0x09860c: ;
    goto label_0x098644;

label_0x098614: ;
    r18 = [NSURL class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r18);
    if (!(r19 & 1)) goto label_0x09863c;
    r20 = [(id)r15 absoluteString];
    goto label_0x098640;

label_0x09863c: ;
    return 0;

label_0x0985ac: ;
label_0x098640: ;
label_0x098644: ;
label_0x098648: ;
    return (id)DYVal();
}

// [0x098658..0x0986f8]
- (void)scheduleSyncSkylight {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x0986cc;
    r2 = [self skylightSyncScheduled];
    if ((r2 & 1)) goto label_0x0986f0;
    r3 = [self overlayView];
    if (!r3) goto label_0x0986f0;
    r4 = [self setSkylightSyncScheduled:1];
    r5 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00, 1);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x0);
    goto label_0x0986f0;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x28, &local_0x0);

label_0x0986f0: ;
    return;

label_0x0986cc: ;
    return;
}

// [0x0986f8..0x098764]
- (id)defaultStatusShortcutIcon {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v2;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:v2];
    r2 = [(id)r1 imageWithActions:&local_0x0];
    return r2;
}

// [0x098764..0x098840]
- (BOOL)wantNativeSkylightHosted {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    if (!r2) goto label_0x0987e8;
    r3 = [(id)r1 headerMode];
    if (r3 != 2) goto label_0x0987e8;
    r4 = [(id)r1 showDailySkylightCard];
    if (!r4) goto label_0x0987e8;
    r5 = [self overlayView];
    if (!r5) goto label_0x0987fc;
    r6 = [self overlayView];
    r7 = [(id)r6 isHidden];
    if (!(r7 & 1)) goto label_0x098804;
    goto label_0x098834;

label_0x0987e8: ;
    return 0;

label_0x0987fc: ;
    goto label_0x098838;

label_0x098804: ;
    r8 = [0 overlayView];
    r9 = [(id)r8 dailyCard];
    r10 = [(id)r9 isHidden];
    goto label_0x0987ec;

label_0x0987ec: ;
label_0x098834: ;
label_0x098838: ;
    return (BOOL)DYVal();
}

// [0x098840..0x0988b8]
- (BOOL)isNativeSkylightScrolling {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self nativeSkylightCollectionView];
    if (!r1) goto label_0x098868;
    goto label_0x098880;

label_0x098868: ;
    r2 = [self resolveSkylightCollectionView];
    if (!r2) goto label_0x0988a4;
    r3 = [(id)r2 isTracking];
    if ((r3 & 1)) goto label_0x098890;
    r4 = [(id)r2 isDragging];
    if (!(r4 & 1)) goto label_0x098898;

label_0x098890: ;
    goto label_0x0988a8;
    r5 = [(id)r2 isDecelerating];
    goto label_0x0988a8;

label_0x0988a4: ;
    return 0;

label_0x098880: ;
label_0x098898: ;
label_0x0988a8: ;
    return (BOOL)DYVal();
}

// [0x0988b8..0x098a0c]
- (NSInteger)nativeSkylightItemCount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v23, w1;
    r1 = [self nativeSkylightCollectionView];
    if (!r1) goto label_0x0988e8;
    goto label_0x098900;

label_0x0988e8: ;
    r2 = [self resolveSkylightCollectionView];
    if (!r2) goto label_0x09892c;
    r3 = [(id)r2 numberOfSections];

label_0x09890c: ;
    if (v23 == 0) goto label_0x098928;
    r4 = [(id)r2 numberOfItemsInSection:0];
    goto label_0x09890c;

label_0x098928: ;
    if ((r4 + 0)) goto label_0x0989f8;
    r5 = [self resolveSkylightDataSourceForCollectionView:r2];
    if (!r5) goto label_0x0989f0;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"snapshot", r2);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r6, r2);
    if (!(r7 & 1)) goto label_0x0989f0;
    r8 = [(id)r5 valueForKey:@"snapshot"];
    if (!r8) goto label_0x0989c4;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"itemIdentifiers", r6, @"snapshot");
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r9, @"snapshot");
    if (!(r10 & 1)) goto label_0x0989c4;
    r11 = [(id)r8 valueForKey:@"itemIdentifiers"];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"itemIdentifiers");
    if (!(r13 & 1)) goto label_0x0989cc;
    r14 = [(id)r11 count];
    goto label_0x0989d0;

label_0x0989c4: ;
    goto label_0x0989d4;

label_0x0989cc: ;
    goto label_0x0989f4;
    goto label_0x0989e0;

label_0x0989e0: ;
    if (w1 != 1) goto label_0x098a08;
    r15 = DY_SDK_CALL(objc_begin_catch);
    r16 = DY_SDK_CALL(objc_end_catch, r15);

label_0x0989f0: ;
    return 0;

label_0x098a08: ;
    r17 = __Unwind_Resume();

label_0x098900: ;
label_0x09892c: ;
label_0x0989d0: ;
label_0x0989d4: ;
label_0x0989f4: ;
label_0x0989f8: ;
    return (NSInteger)DYVal();
}

// [0x098a0c..0x098cd8]
- (void)scanForNativeSkylightView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self nativeSkylightView];
    if (r1) goto label_0x098cc4;
    r2 = [NSMutableArray array];
    r3 = [self chatListVC];
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x098ac0;
    r5 = [self chatListVC];
    r6 = [(id)r5 view];
    if (!r6) goto label_0x098ac4;
    r7 = [self chatListVC];
    r8 = [(id)r7 view];
    r9 = [(id)r2 addObject:r8];

label_0x098ac4: ;
    r10 = [self messageTabVC];
    r11 = [(id)r10 isViewLoaded];
    if (!r11) goto label_0x098b68;
    r12 = [self messageTabVC];
    r13 = [(id)r12 view];
    if (!r13) goto label_0x098b64;
    r14 = [self messageTabVC];
    r15 = [(id)r14 view];
    r16 = [(id)r2 containsObject:r15];
    if ((r16 & 1)) goto label_0x098b6c;
    r17 = [self messageTabVC];
    r18 = [(id)r17 view];
    r19 = [(id)r2 addObject:r18];

label_0x098b6c: ;
    r20 = [self chatListVC];
    r21 = [TKKSRuntime safeObjectFrom:r20 selectors:@[@"tableView"]];
    r22 = [UITableView class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, r20, @[@"tableView"]);
    if (!(r23 & 1)) goto label_0x098bd8;
    r24 = [(id)r21 tableHeaderView];
    if (!r24) goto label_0x098bd4;
    r25 = [(id)r2 containsObject:r24];
    if ((r25 & 1)) goto label_0x098bd4;
    r26 = [(id)r2 addObject:r24];

label_0x098bd8: ;
    r27 = [(id)r2 count];
    if (!r27) goto label_0x098cbc;
    r28 = [(id)r2 firstObject];
    r29 = [(id)r2 removeObjectAtIndex:0];
    r30 = [self overlayView];
    if (r28 == r30) goto label_0x098ca8;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView")) goto label_0x098c2c;
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), 0);
    if ((r31 & 1)) goto label_0x098cb0;
    r32 = [(id)r28 class];
    r33 = DY_SDK_CALL(NSStringFromClass, r32, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), 0);
    r34 = [(id)r33 containsString:@"AWEIMSkylightListView"];
    if (r34) goto label_0x098cb0;
    r35 = [(id)r28 subviews];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r36) goto label_0x098ca4;

label_0x098c74: ;
    if ((*v8) == (*v8)) goto label_0x098c84;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);
    r38 = [(id)r2 addObject:(*v8)[0]];
    if ((0 + 1) < r36) goto label_0x098c78;
    r39 = [(id)r35 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r39) goto label_0x098c74;
    goto label_0x098be0;
    r40 = [self handleNativeSkylightView:r28];
    if ((*stack_chk_guard) != (*v8)) goto label_0x098cd4;
    return;

label_0x098cd4: ;

label_0x098ac0: ;
label_0x098b64: ;
label_0x098b68: ;
label_0x098bd4: ;
label_0x098be0: ;
label_0x098c2c: ;
label_0x098c78: ;
label_0x098c84: ;
label_0x098ca4: ;
label_0x098ca8: ;
label_0x098cb0: ;
label_0x098cbc: ;
label_0x098cc4: ;
    return;
}

// [0x098cd8..0x099490]
- (void)styleHostedSkylightCell:(id)styleHostedSkylightCell force:(BOOL)force {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98;
    DYVal local_0x170, local_0x60, local_0xa0, local_0xa8, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!styleHostedSkylightCell) goto label_0x099474;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x098d50;
    r2 = [self wantNativeSkylightHosted];
    if (!r2) goto label_0x098d50;
    r3 = [self nativeSkylightView];
    if (!r3) goto label_0x098d58;
    r4 = [self nativeSkylightView];
    r5 = [styleHostedSkylightCell isDescendantOfView:r4];
    goto label_0x098d5c;

label_0x098d50: ;
    goto label_0x098d60;

label_0x098d58: ;
    r6 = [TKKSConfig shared];
    r7 = [self overlayView];
    r8 = [(id)r7 traitCollection];
    r9 = [(id)r6 isDarkActiveForTraitCollection:r8];
    r10 = styleHostedSkylightCell.contentView;
    r11 = [(id)r10 bounds];
    r12 = [NSString stringWithFormat:@"%d_%d_%.0f_%.0f"];
    if ((force & 1)) goto label_0x098e14;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, styleHostedSkylightCell, 0x88bde1, @"%d_%d_%.0f_%.0f");
    r14 = [(id)r12 isEqualToString:r13];
    if ((r14 & 1)) goto label_0x099470;

label_0x098e14: ;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, styleHostedSkylightCell, 0x88bde1, r12, 3);
    if (!(0 & 1)) goto label_0x09936c;
    r16 = [UIColor clearColor];
    r17 = [styleHostedSkylightCell setBackgroundColor:r16];
    r18 = [styleHostedSkylightCell setOpaque:0];
    r19 = [UIColor clearColor];
    r20 = styleHostedSkylightCell.contentView;
    r21 = [(id)r20 setBackgroundColor:r19];
    r22 = styleHostedSkylightCell.contentView;
    r23 = [(id)r22 setOpaque:0];
    r24 = styleHostedSkylightCell.contentView;
    r25 = [(id)r24 bounds];
    r26 = styleHostedSkylightCell.contentView;
    r27 = [(id)r26 bounds];
    r28 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r29 = styleHostedSkylightCell.contentView;
    r30 = [NSMutableArray arrayWithObject:r29];
    r31 = [(id)r30 count];
    if (!r31) goto label_0x099464;
    r32 = [(id)r30 firstObject];
    r33 = [(id)r30 removeObjectAtIndex:0];
    r34 = styleHostedSkylightCell.contentView;
    if (r32 == r34) goto label_0x098fc0;
    r35 = [UIImageView class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r35, 0, 3);
    if ((r36 & 1)) goto label_0x098fc0;
    r37 = [UILabel class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r37, 0, 3);
    if (!(r38 & 1)) goto label_0x099188;
    r39 = [UILabel class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r39, 0, 3);
    if (!(r40 & 1)) goto label_0x099304;
    r41 = [(id)r32 isHidden];
    if ((r41 & 1)) goto label_0x099304;
    r42 = [(id)r32 alpha];
    if (0.15 <= 0.05) goto label_0x099304;
    r43 = [(id)r32 bounds];
    r44 = styleHostedSkylightCell.contentView;
    r45 = [(id)r32 convertRect:r44 toView:3];
    r46 = [(id)r32 backgroundColor];
    if (!r46) goto label_0x099058;
    r47 = [(id)r32 backgroundColor];
    r48 = [(id)r47 getWhite:0 alpha:&local_0xa8];

label_0x099058: ;
    r49 = [(id)r32 superview];
    if (!r49) goto label_0x099234;
    r50 = [(id)r32 superview];
    r51 = styleHostedSkylightCell.contentView;
    if (r50 == r51) goto label_0x099228;
    r52 = [(id)r32 superview];
    r53 = [(id)r52 bounds];
    if (d14 <= d0) goto label_0x09923c;
    r54 = [(id)r32 superview];
    r55 = [(id)r54 backgroundColor];
    if (!r55) goto label_0x09913c;
    r56 = [(id)r32 superview];
    r57 = [(id)r56 backgroundColor];
    r58 = [(id)r57 getWhite:0 alpha:&local_0xa0];

label_0x09913c: ;
    if (d0 > d1) goto label_0x09924c;
    r59 = [(id)r32 superview];
    r60 = [(id)r59 layer];
    r61 = [(id)r60 cornerRadius];
    goto label_0x099250;
    r62 = [UIControl class];
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r62);
    if ((r63 & 1)) goto label_0x098fc4;
    if (d8 <= 30) goto label_0x098fc4;
    r64 = [(id)r32 bounds];
    if (d2 < d14) goto label_0x098fc4;
    r65 = [(id)r32 bounds];
    if (d3 < 30) goto label_0x098fc4;
    r66 = [(id)r32 layer];
    r67 = [(id)r66 cornerRadius];
    if (30 <= 4) goto label_0x098fc0;
    r68 = [(id)r32 layer];
    r69 = [(id)r68 borderWidth];
    if (d10 <= 0.5) goto label_0x098fc4;
    r70 = [UIColor clearColor];
    r71 = [(id)r32 setBackgroundColor:r70];
    r72 = [(id)r32 setOpaque:0];
    goto label_0x098fc4;

label_0x099234: ;
    goto label_0x099258;

label_0x09923c: ;
    goto label_0x099250;

label_0x09924c: ;

label_0x099250: ;
    if (d9 <= 40) goto label_0x099300;
    r73 = DY_SDK_CALL(CGRectGetMidY);
    if ((((20 > d1) ? ((d10 >= 20) ? (40 <= d4) : (0 + 1)) : (0 + 1)) & 1)) goto label_0x099300;
    r74 = DY_SDK_CALL(objc_getAssociatedObject, r32, 0x88bde2);
    if (r74) goto label_0x0992f4;
    r75 = [(id)r32 textColor];
    if (!r75) goto label_0x0992f8;
    r76 = [(id)r32 textColor];
    r77 = DY_SDK_CALL(objc_setAssociatedObject, r32, 0x88bde2, r76, 1);

label_0x0992f8: ;
    r78 = [(id)r32 setTextColor:r28];
    r79 = [(id)r32 subviews];
    r80 = [(id)r79 countByEnumeratingWithState:&local_0x60 objects:&local_0xf0 count:16];
    if (!r80) goto label_0x099360;

label_0x09932c: ;
    if ((*v8) == (*v8)) goto label_0x09933c;
    r81 = DY_SDK_CALL(objc_enumerationMutation, r79);

label_0x09933c: ;
    r82 = [(id)r30 addObject:v8[0]];
    if ((0 + 1) < r80) goto label_0x099330;
    r83 = [(id)r79 countByEnumeratingWithState:&local_0x60 objects:&local_0xf0 count:16];
    if (r83) goto label_0x09932c;
    goto label_0x098f6c;

label_0x09936c: ;
    r84 = styleHostedSkylightCell.contentView;
    r85 = [NSMutableArray arrayWithObject:r84];
    r86 = [(id)r85 count];
    if (!r86) goto label_0x099468;
    r87 = [(id)r85 firstObject];
    r88 = [(id)r85 removeObjectAtIndex:0];
    r89 = [UILabel class];
    r90 = DY_SDK_CALL(objc_opt_isKindOfClass, r87, r89, 0);
    if (!(r90 & 1)) goto label_0x0993f4;
    r91 = DY_SDK_CALL(objc_getAssociatedObject, r87, 0x88bde2, 0);
    if (!r91) goto label_0x0993f0;
    r92 = [(id)r87 setTextColor:r91];
    r93 = DY_SDK_CALL(objc_setAssociatedObject, r87, 0x88bde2, 0, 1);
    r94 = [(id)r87 subviews];
    r95 = [(id)r94 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (!r95) goto label_0x099458;

label_0x099420: ;

label_0x099424: ;
    if ((*v8) == (*v8)) goto label_0x099434;
    r96 = DY_SDK_CALL(objc_enumerationMutation, r94);

label_0x099434: ;
    r97 = [(id)r85 addObject:v8[0]];
    if ((0 + 1) < r95) goto label_0x099424;
    r98 = [(id)r94 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (r98) goto label_0x099420;
    goto label_0x09939c;
    if ((*stack_chk_guard) != v8) goto label_0x09948c;
    return;

label_0x09948c: ;

label_0x098d5c: ;
label_0x098d60: ;
label_0x098f6c: ;
label_0x098fc0: ;
label_0x098fc4: ;
label_0x099188: ;
label_0x099228: ;
label_0x099258: ;
label_0x0992f4: ;
label_0x099300: ;
label_0x099304: ;
label_0x099330: ;
label_0x099360: ;
label_0x09939c: ;
label_0x0993f0: ;
label_0x0993f4: ;
label_0x099458: ;
label_0x099464: ;
label_0x099468: ;
label_0x099470: ;
label_0x099474: ;
    return;
}

// [0x099490..0x099930]
- (void)enforceMountedSkylightCollectionViewBounds:(id)enforceMountedSkylightCollectionViewBounds {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x2b0, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!enforceMountedSkylightCollectionViewBounds) goto label_0x099914;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x099914;
    r2 = enforceMountedSkylightCollectionViewBounds.bounds;
    if (d2 > 60) goto label_0x099914;
    r3 = [NSMutableArray arrayWithObject:enforceMountedSkylightCollectionViewBounds];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x099910;
    r5 = [(id)r3 firstObject];
    r6 = [(id)r3 removeObjectAtIndex:0];
    r7 = [UICollectionViewCell class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, 0);
    if ((r8 & 1)) goto label_0x09981c;
    r9 = [UICollectionView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r9, 0);
    if (!(r10 & 1)) goto label_0x099778;
    r11 = [self setNativeSkylightCollectionView:r5];
    r12 = [(id)r5 superview];
    if (!r12) goto label_0x09976c;
    r13 = [(id)r12 bounds];
    if (d2 <= 60) goto label_0x09976c;
    r14 = [(id)r12 bounds];
    if (d3 <= 60) goto label_0x09976c;
    r15 = [(id)r12 bounds];
    r16 = [(id)r5 frame];
    if (60 > 1) goto label_0x0995e0;
    r17 = [(id)r5 frame];
    if (60 > 1) goto label_0x0995e0;
    r18 = [(id)r5 frame];
    if (60 > 1) goto label_0x0995e0;
    r19 = [(id)r5 frame];
    if (60 <= 1) goto label_0x09976c;
    r20 = [(id)r5 constraints];
    r21 = [(id)r20 copy];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2b0 count:16];
    if (!r22) goto label_0x099674;

label_0x099610: ;

label_0x099614: ;
    if ((*v8) == (*0x404e000000000000)) goto label_0x099624;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x099624: ;
    r24 = [v8[0] isActive];
    if (!r24) goto label_0x09965c;
    r25 = [v8[0] firstAttribute];
    if (r25 == 7) goto label_0x099654;
    r26 = [v8[0] firstAttribute];
    if (r26 != 8) goto label_0x09965c;
    r27 = [v8[0] setActive:0];
    if ((0 + 1) < r22) goto label_0x099614;
    r28 = [(id)r21 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2b0 count:16];
    if (r28) goto label_0x099610;
    r29 = [(id)r12 constraints];
    r30 = [(id)r29 copy];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (!r31) goto label_0x09972c;

label_0x0996a8: ;
    if ((*v8) == (*v8)) goto label_0x0996b8;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x0996b8: ;
    r33 = [v8[0] isActive];
    if (!r33) goto label_0x099714;
    r34 = [v8[0] firstItem];
    if (r34 == r5) goto label_0x099708;
    r35 = [v8[0] secondItem];
    if (r35 == r5) goto label_0x09970c;
    goto label_0x099714;
    r36 = [v8[0] setActive:0];
    if ((0 + 1) < r31) goto label_0x0996ac;
    r37 = [(id)r30 countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (r37) goto label_0x0996a8;
    r38 = [(id)r5 setTranslatesAutoresizingMaskIntoConstraints:1];
    r39 = [(id)r5 setAutoresizingMask:18];
    r40 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r41 = [(id)r5 collectionViewLayout];
    r42 = [(id)r41 invalidateLayout];
    goto label_0x099818;

label_0x099778: ;
    if (r5 == v8[0]) goto label_0x0997b4;
    r43 = [(id)r5 superview];
    if (r43 != v8[0]) goto label_0x0997b0;
    r44 = [UIImageView class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r44);
    if ((r45 & 1)) goto label_0x0997b0;
    r46 = [UILabel class];
    r47 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r46);
    if (!(r47 & 1)) goto label_0x099824;
    r48 = [(id)r5 subviews];
    r49 = [(id)r48 countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (!r49) goto label_0x099818;

label_0x0997e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0997f0;
    r50 = DY_SDK_CALL(objc_enumerationMutation, r48);

label_0x0997f0: ;
    r51 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r49) goto label_0x0997e4;
    r52 = [(id)r48 countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (r52) goto label_0x0997e0;
    goto label_0x099518;
    r53 = [UIControl class];
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r53, &local_0x30, &local_0x130);
    if ((r54 & 1)) goto label_0x0997b4;
    r55 = [(id)r5 frame];
    if (d2 > d0) goto label_0x099854;
    r56 = [(id)r5 frame];
    if (d3 <= d0) goto label_0x0997b4;

label_0x099854: ;
    r57 = [(id)r5 constraints];
    r58 = [(id)r57 copy];
    r59 = [(id)r58 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (!r59) goto label_0x0998e8;

label_0x099888: ;
    if ((*v8) == (*v8)) goto label_0x099898;
    r60 = DY_SDK_CALL(objc_enumerationMutation, r58);

label_0x099898: ;
    r61 = [v8[0] isActive];
    if (!r61) goto label_0x0998d0;
    r62 = [v8[0] firstAttribute];
    if (r62 == 7) goto label_0x0998c8;
    r63 = [v8[0] firstAttribute];
    if (r63 != 8) goto label_0x0998d0;
    r64 = [v8[0] setActive:0];
    if ((0 + 1) < r59) goto label_0x09988c;
    r65 = [(id)r58 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (r65) goto label_0x099888;
    r66 = [(id)r5 setTranslatesAutoresizingMaskIntoConstraints:1];
    r67 = [(id)r5 setAutoresizingMask:18];
    r68 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x0997b4;
    if ((*stack_chk_guard) != v8) goto label_0x09992c;
    return;

label_0x09992c: ;

label_0x099518: ;
label_0x0995e0: ;
label_0x099654: ;
label_0x09965c: ;
label_0x099674: ;
label_0x0996ac: ;
label_0x099708: ;
label_0x09970c: ;
label_0x099714: ;
label_0x09972c: ;
label_0x09976c: ;
label_0x0997b0: ;
label_0x0997b4: ;
label_0x0997e4: ;
label_0x099818: ;
label_0x09981c: ;
label_0x099824: ;
label_0x09988c: ;
label_0x0998c8: ;
label_0x0998d0: ;
label_0x0998e8: ;
label_0x099910: ;
label_0x099914: ;
    return;
}

// [0x099930..0x099cd8]
- (void)styleMountedNativeSkylightView:(id)styleMountedNativeSkylightView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x0, local_0x140, local_0x40, local_0x88, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v8;
    double d1 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!styleMountedNativeSkylightView) goto label_0x099cbc;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x099cbc;
    r2 = [UIColor clearColor];
    r3 = [styleMountedNativeSkylightView setBackgroundColor:r2];
    r4 = [styleMountedNativeSkylightView setOpaque:0];
    r5 = [self enforceMountedSkylightCollectionViewBounds:styleMountedNativeSkylightView];
    r6 = [NSMutableArray arrayWithObject:styleMountedNativeSkylightView];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x099cb8;
    r8 = [(id)r6 firstObject];
    r9 = [(id)r6 removeObjectAtIndex:0];
    r10 = [UICollectionViewCell class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r10, 0);
    if ((r11 & 1)) goto label_0x099cb0;
    r12 = [UICollectionView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r12, 0);
    if (!(r13 & 1)) goto label_0x099b4c;
    r14 = [self setNativeSkylightCollectionView:r8];
    r15 = [UIColor clearColor];
    r16 = [(id)r8 setBackgroundColor:r15];
    r17 = [(id)r8 setOpaque:0];
    r18 = [(id)r8 setBackgroundView:0];
    r19 = [(id)r8 setShowsHorizontalScrollIndicator:0];
    r20 = [(id)r8 setUserInteractionEnabled:1];
    r21 = [(id)r8 setScrollEnabled:1];
    r22 = [(id)r8 setHidden:0];
    r23 = [(id)r8 setAlpha:1];
    r24 = [(id)r8 collectionViewLayout];
    r25 = [(id)r24 collectionViewContentSize];
    if (d8 hi 96) goto label_0x099ae0;
    r26 = [self nativeSkylightNaturalHeight];
    if (d8 <= (160 + 6)) goto label_0x099ae0;
    r27 = [self setNativeSkylightNaturalHeight:0];
    *&local_0xb8 = /* weak */ self;
    r28 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x88, 0);
    r29 = [(id)r8 visibleCells];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (!r30) goto label_0x099b40;

label_0x099b08: ;
    if ((*v8) == g_data_0x7516b0) goto label_0x099b18;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);
    r32 = [self styleHostedSkylightCell:(*v8)[0] force:1];
    if ((0 + 1) < r30) goto label_0x099b0c;
    r33 = [(id)r29 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (r33) goto label_0x099b08;
    goto label_0x099cac;

label_0x099b4c: ;
    if (r8 == styleMountedNativeSkylightView) goto label_0x099c4c;
    r34 = [(id)r8 bounds];
    if (d2 < 100) goto label_0x099b78;
    r35 = [(id)r8 bounds];
    if (d3 <= 0.0) goto label_0x099b78;
    r36 = [(id)r8 bounds];
    if (d3 ls d12) goto label_0x099c28;
    r37 = [UIImageView class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r37);
    if ((r38 & 1)) goto label_0x099c4c;
    r39 = [UILabel class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r39);
    if ((r40 & 1)) goto label_0x099c4c;
    r41 = [UIControl class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r41);
    if ((r42 & 1)) goto label_0x099c4c;
    r43 = [(id)r8 bounds];
    if (d2 < 100) goto label_0x099c4c;
    r44 = [(id)r8 bounds];
    if (d3 < 40) goto label_0x099c4c;
    r45 = [UIColor clearColor];
    r46 = [(id)r8 setBackgroundColor:r45];
    r47 = [(id)r8 setOpaque:0];
    r48 = [(id)r8 superview];
    if (r48 != styleMountedNativeSkylightView) goto label_0x099c48;
    r49 = styleMountedNativeSkylightView.bounds;
    if (d2 <= 60) goto label_0x099c48;
    r50 = [(id)r8 frame];
    r51 = styleMountedNativeSkylightView.bounds;
    if (d8 <= (d2 + d11)) goto label_0x099c4c;
    r52 = styleMountedNativeSkylightView.bounds;
    r53 = [(id)r8 setFrame:CGRectMake(60, d1, d2, d3)];
    goto label_0x099c4c;
    r54 = [(id)r8 isHidden];
    if ((r54 & 1)) goto label_0x099cb0;
    r55 = DY_SDK_CALL(objc_setAssociatedObject, r8, 0x88b972, kCFBooleanTrue, 1);
    r56 = [(id)r8 setHidden:1];
    goto label_0x099cb0;
    r57 = [(id)r8 subviews];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (!r58) goto label_0x099ca8;

label_0x099c78: ;
    if ((*v8) == (*0x404e000000000000)) goto label_0x099c88;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);
    r60 = [(id)r6 addObject:(*v8)[0]];
    if ((0 + 1) < r58) goto label_0x099c7c;
    r61 = [(id)r57 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (r61) goto label_0x099c78;

label_0x099ca8: ;

label_0x099cac: ;
    goto label_0x0999b4;
    if ((*stack_chk_guard) != v8) goto label_0x099cd4;
    return;

label_0x099cd4: ;

label_0x0999b4: ;
label_0x099ae0: ;
label_0x099b0c: ;
label_0x099b18: ;
label_0x099b40: ;
label_0x099b78: ;
label_0x099c28: ;
label_0x099c48: ;
label_0x099c4c: ;
label_0x099c7c: ;
label_0x099c88: ;
label_0x099cb0: ;
label_0x099cb8: ;
label_0x099cbc: ;
    return;
}

// [0x099cd8..0x09a1e0]
- (void)mountNativeSkylightViewIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v2, v8, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self nativeSkylightView];
    r2 = [self overlayView];
    r3 = [(id)r2 dailyCard];
    if (!r1) goto label_0x09a1ac;
    if (!r3) goto label_0x09a1ac;
    r4 = [self wantNativeSkylightHosted];
    if (!r4) goto label_0x09a1ac;
    r5 = [self nativeSkylightRestoring];
    if ((r5 & 1)) goto label_0x09a1ac;
    r6 = [(id)r3 nativeHostView];
    r7 = [self nativeSkylightMounted];
    if (!r7) goto label_0x099d98;
    r8 = [(id)r1 superview];
    if (r8 == r6) goto label_0x099d88;
    goto label_0x099d98;

label_0x099d88: ;
    r9 = [self isNativeSkylightScrolling];
    if ((r9 & 1)) goto label_0x09a1a8;
    r10 = [self nativeSkylightMounted];
    if (!r10) goto label_0x099dc0;
    r11 = [(id)r1 superview];
    if (r11 == r6) goto label_0x09a0f0;
    r12 = [self nativeSkylightMounted];
    if ((r12 & 1)) goto label_0x09a07c;
    r13 = [(id)r1 bounds];
    if (d3 < 88) goto label_0x099df4;
    if (d3 hi 164) goto label_0x099df4;
    r14 = [self setNativeSkylightNaturalHeight:v2];
    r15 = [(id)r1 frame];
    r16 = [self setNativeSkylightOrigFrame:v2];
    r17 = [(id)r1 translatesAutoresizingMaskIntoConstraints];
    r18 = [self setNativeSkylightOrigTranslatesMask:r17];
    r19 = [(id)r1 autoresizingMask];
    r20 = [self setNativeSkylightOrigAutoresizing:r19];
    r21 = [(id)r1 backgroundColor];
    r22 = [self setNativeSkylightOrigBgColor:r21];
    r23 = [self chatListVC];
    r24 = [TKKSRuntime safeObjectFrom:r23 selectors:@[@"tableView"]];
    r25 = [UITableView class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, r23, @[@"tableView"]);
    if (!((d3 != 164) ? r24 : 0)) goto label_0x099ea8;
    r27 = [(id)r24 tableHeaderView];
    goto label_0x099eac;

label_0x099ea8: ;

label_0x099eac: ;
    r28 = [self setNativeSkylightWasTableHeader:v2];
    if (!((d3 != 164) ? r24 : 0)) goto label_0x099ec0;

label_0x099ec0: ;
    r29 = [self nativeSkylightWasTableHeader];
    if (!r29) goto label_0x099f38;
    r30 = [self setNativeSkylightOrigTable:((d3 != 164) ? r24 : 0)];
    r31 = [self setNativeSkylightOrigSuperview:0];
    r32 = [(id)r1 bounds];
    r33 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r34 = [UIColor clearColor];
    r35 = [(id)r33 setBackgroundColor:r34];
    r36 = [(id)r33 setUserInteractionEnabled:0];
    r37 = [self setNativeSkylightHeaderPlaceholder:r33];
    r38 = [((d3 != 164) ? r24 : 0) setTableHeaderView:r33];
    goto label_0x099f64;

label_0x099f38: ;
    r39 = [(id)r1 superview];
    r40 = [self setNativeSkylightOrigSuperview:r39];
    r41 = [self setNativeSkylightOrigTable:0];
    r42 = [self setNativeSkylightHeaderPlaceholder:0];

label_0x099f64: ;
    r43 = [self nativeSkylightPausedConstraints];
    r44 = [(id)r43 removeAllObjects];
    r45 = [(id)r1 constraints];
    r46 = [(id)r45 copy];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r47) goto label_0x09a070;

label_0x099fb0: ;
    if ((*v8) == (*v8)) goto label_0x099fc0;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x099fc0: ;
    r49 = [v8[0] isActive];
    if (!r49) goto label_0x09a058;
    r50 = [v8[0] firstItem];
    if (r50 != r1) goto label_0x09a054;
    r51 = [v8[0] secondItem];
    if (!r51) goto label_0x09a00c;
    goto label_0x09a054;
    r52 = [v8[0] firstAttribute];
    if (r52 != 7) goto label_0x09a020;
    goto label_0x09a034;
    r53 = [v8[0] firstAttribute];
    if (!((r53 == 8) & 1)) goto label_0x09a058;
    r54 = [v8[0] setActive:0];
    r55 = [self nativeSkylightPausedConstraints];
    r56 = [(id)r55 addObject:v8[0]];
    if ((0 + 1) < r47) goto label_0x099fb4;
    r57 = [(id)r46 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r57) goto label_0x099fb0;
    r58 = [(id)r1 setTranslatesAutoresizingMaskIntoConstraints:1];
    r59 = [(id)r1 setAutoresizingMask:18];
    r60 = [(id)r1 superview];
    if (((r60 == r6) & 1)) goto label_0x09a0b4;
    r61 = [(id)r6 addSubview:r1];
    r62 = [(id)r3 setHostedNativeView:r1];
    r63 = [self nativeSkylightNaturalHeight];
    r64 = [(id)r3 setNativeContentHeight:r1];
    r65 = [self setNativeSkylightMounted:1];
    r66 = [self overlayView];
    r67 = [(id)r66 relayoutHeaderAnimated:0];
    r68 = [(id)r1 setHidden:0];
    r69 = [(id)r1 setAlpha:1];
    r70 = [(id)r1 setUserInteractionEnabled:1];
    r71 = [(id)r6 bounds];
    if (d2 <= 40) goto label_0x09a13c;
    r72 = [(id)r6 bounds];
    if (d3 <= 40) goto label_0x09a13c;
    r73 = [(id)r1 frame];
    r74 = [(id)r6 bounds];
    r75 = DY_SDK_CALL(CGRectEqualToRect, r74, 1, &local_0x60);
    if ((r75 & 1)) goto label_0x09a13c;
    r76 = [(id)r6 bounds];
    r77 = [(id)r1 setFrame:CGRectMake(40, d1, d2, d3)];
    r78 = [(id)r1 setNeedsLayout];
    r79 = [(id)r1 layoutIfNeeded];
    r80 = [self styleMountedNativeSkylightView:r1];
    r81 = [self nativeSkylightItemCount];
    r82 = [(id)r3 updateHostedStateWithItemCount:r81 hasNativeView:1];
    if (r81 > 8) goto label_0x09a1a8;
    r83 = DY_SDK_CALL(CACurrentMediaTime, r82, r81, 1);
    r84 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithIgnoreFrequency:", r81, 1);
    r85 = [self lastNativeSkylightRefreshReq];
    if ((d8 - 40) <= 5) goto label_0x09a1a8;
    r86 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r84, r81, 1);
    if (!(r86 & 1)) goto label_0x09a1a8;
    r87 = [self setLastNativeSkylightRefreshReq:r81];
    r88 = [self setNativeSkylightAllowRefresh:1];
    r89 = objc_msgSend(r1, r84, 1);
    r90 = [self setNativeSkylightAllowRefresh:0];
    if ((*stack_chk_guard) != 0x4044000000000000) goto label_0x09a1c4;
    return;

label_0x09a1c4: ;
    if (w1 != 1) goto label_0x09a1dc;
    r91 = DY_SDK_CALL(objc_begin_catch);
    r92 = DY_SDK_CALL(objc_end_catch, r91);
    goto label_0x09a1a0;

label_0x09a1dc: ;
    r93 = __Unwind_Resume();

label_0x099d98: ;
label_0x099dc0: ;
label_0x099df4: ;
label_0x099fb4: ;
label_0x09a00c: ;
label_0x09a020: ;
label_0x09a034: ;
label_0x09a054: ;
label_0x09a058: ;
label_0x09a070: ;
label_0x09a07c: ;
label_0x09a0b4: ;
label_0x09a0f0: ;
label_0x09a13c: ;
label_0x09a1a0: ;
label_0x09a1a8: ;
label_0x09a1ac: ;
    return;
}

// [0x09a1e0..0x09a520]
- (void)unmountNativeSkylightViewAndRestore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x09a50c;
    r2 = [self nativeSkylightRestoring];
    if ((r2 & 1)) goto label_0x09a50c;
    r3 = [self setNativeSkylightRestoring:1];
    r4 = [self nativeSkylightView];
    r5 = [self overlayView];
    r6 = [(id)r5 dailyCard];
    if (!r6) goto label_0x09a2b4;
    r7 = [self overlayView];
    r8 = [(id)r7 dailyCard];
    r9 = [(id)r8 setHostedNativeView:0];
    r10 = [self overlayView];
    r11 = [(id)r10 dailyCard];
    r12 = [(id)r11 updateHostedStateWithItemCount:0 hasNativeView:0];
    r13 = [self setNativeSkylightMounted:0];
    if (!r4) goto label_0x09a4f0;
    r14 = [NSMutableArray arrayWithObject:r4];
    r15 = [(id)r14 count];
    if (!r15) goto label_0x09a3b0;
    r16 = [(id)r14 firstObject];
    r17 = [(id)r14 removeObjectAtIndex:0];
    r18 = DY_SDK_CALL(objc_getAssociatedObject, r16, 0x88b972, 0, 0);
    r19 = [(id)r18 boolValue];
    if (!r19) goto label_0x09a32c;
    r20 = [(id)r16 setHidden:0];
    r21 = DY_SDK_CALL(objc_setAssociatedObject, r16, 0x88b972, 0, 1);

label_0x09a32c: ;
    r22 = [UICollectionViewCell class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r22);
    if (!(r23 & 1)) goto label_0x09a34c;
    r24 = [self styleHostedSkylightCell:r16 force:1];
    goto label_0x09a3a8;
    r25 = [(id)r16 subviews];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r26) goto label_0x09a3a4;

label_0x09a374: ;
    if ((*v8) == (*v8)) goto label_0x09a384;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = [(id)r14 addObject:(*v8)[0]];
    if ((0 + 1) < r26) goto label_0x09a378;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r29) goto label_0x09a374;
    goto label_0x09a2e4;

label_0x09a3b0: ;
    r30 = [self nativeSkylightOrigBgColor];
    r31 = [(id)r4 setBackgroundColor:r30];
    r32 = [self nativeSkylightOrigTranslatesMask];
    r33 = [(id)r4 setTranslatesAutoresizingMaskIntoConstraints:r32];
    r34 = [self nativeSkylightOrigAutoresizing];
    r35 = [(id)r4 setAutoresizingMask:r34];
    r36 = [self nativeSkylightPausedConstraints];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r37) goto label_0x09a434;

label_0x09a408: ;
    if ((*v8) == (*v8)) goto label_0x09a418;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);
    r39 = [(*v8)[0] setActive:1];
    if ((0 + 1) < r37) goto label_0x09a40c;
    r40 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r40) goto label_0x09a408;
    r41 = [self nativeSkylightPausedConstraints];
    r42 = [(id)r41 removeAllObjects];
    r43 = [self nativeSkylightWasTableHeader];
    if (!r43) goto label_0x09a4a0;
    r44 = [self nativeSkylightOrigTable];
    if (!r44) goto label_0x09a4a0;
    r45 = [self nativeSkylightOrigFrame];
    r46 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];
    r47 = [self nativeSkylightOrigTable];
    r48 = [(id)r47 setTableHeaderView:r4];
    goto label_0x09a4e8;

label_0x09a4a0: ;
    r49 = [self nativeSkylightOrigSuperview];
    if (!r49) goto label_0x09a4e4;
    r50 = [self nativeSkylightOrigSuperview];
    r51 = [(id)r50 addSubview:r4];
    r52 = [self nativeSkylightOrigFrame];
    r53 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x09a4e8;
    r54 = [(id)r4 removeFromSuperview];
    r55 = [(id)r4 setNeedsLayout];
    r56 = [self setNativeSkylightWasTableHeader:0];
    r57 = [self setNativeSkylightHeaderPlaceholder:0];
    r58 = [self setNativeSkylightRestoring:0];
    if ((*stack_chk_guard) != v8) goto label_0x09a51c;
    return;

label_0x09a51c: ;

label_0x09a2b4: ;
label_0x09a2e4: ;
label_0x09a34c: ;
label_0x09a378: ;
label_0x09a384: ;
label_0x09a3a4: ;
label_0x09a3a8: ;
label_0x09a40c: ;
label_0x09a418: ;
label_0x09a434: ;
label_0x09a4e4: ;
label_0x09a4e8: ;
label_0x09a4f0: ;
label_0x09a50c: ;
    return;
}

// [0x09a520..0x09a578]
- (void)syncNativeSkylightMountState {
    DYVal r1, r2, r3;
    r1 = [self wantNativeSkylightHosted];
    if (!r1) goto label_0x09a568;
    r2 = [self nativeSkylightView];
    if (r2) goto label_0x09a558;
    r3 = [self scanForNativeSkylightView];

label_0x09a558: ;
    [self mountNativeSkylightViewIfNeeded];
    return;

label_0x09a568: ;
    [self unmountNativeSkylightViewAndRestore];
    return;
}

// [0x09a578..0x09a674]
- (void)handleNativeSkylightView:(id)handleNativeSkylightView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!handleNativeSkylightView) goto label_0x09a668;
    r1 = [self nativeSkylightView];
    if (!r1) goto label_0x09a5e4;
    r2 = [self nativeSkylightView];
    if (r2 == handleNativeSkylightView) goto label_0x09a5dc;
    r3 = [self nativeSkylightMounted];
    if (!r3) goto label_0x09a5e4;
    r4 = [self unmountNativeSkylightViewAndRestore];
    goto label_0x09a5e4;

label_0x09a5e4: ;
    r5 = [self nativeSkylightView];
    if (r5 == handleNativeSkylightView) goto label_0x09a620;
    r6 = [self dailySnapshotGeneration];
    r7 = [self setDailySnapshotGeneration:(r6 + 1)];
    r8 = [self setNativeSkylightCollectionView:0];
    r9 = [self resetDailyRecovery];
    r10 = [self setNativeSkylightView:handleNativeSkylightView];
    r11 = [TKKSRuntime safeObjectFrom:handleNativeSkylightView selectors:@[@"skylightInterface"]];
    if (!r11) goto label_0x09a654;
    r12 = [self setSkylightViewComponent:r11];

label_0x09a654: ;
    r13 = [self scheduleSyncSkylight];
    r14 = [self syncNativeSkylightMountState];

label_0x09a668: ;
    return;

label_0x09a5dc: ;
label_0x09a620: ;
    return;
}

// [0x09a674..0x09a788]
- (void)nativeSkylightViewDidMoveToSuperview:(id)nativeSkylightViewDidMoveToSuperview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    if (!nativeSkylightViewDidMoveToSuperview) goto label_0x09a77c;
    r1 = [self nativeSkylightView];
    if (nativeSkylightViewDidMoveToSuperview == r1) goto label_0x09a6b0;
    goto label_0x09a77c;
    r2 = [self nativeSkylightRestoring];
    if ((r2 & 1)) goto label_0x09a77c;
    r3 = [self wantNativeSkylightHosted];
    if (!r3) goto label_0x09a77c;
    r4 = [self overlayView];
    r5 = [(id)r4 dailyCard];
    if (!r5) goto label_0x09a6a8;
    r6 = nativeSkylightViewDidMoveToSuperview.superview;
    r7 = [self overlayView];
    r8 = [(id)r7 dailyCard];
    r9 = [(id)r8 nativeHostView];
    if (r6 == r9) goto label_0x09a77c;
    r10 = [self setNativeSkylightMounted:0];
    *&local_0x28 = /* weak */ self;
    r11 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 0);
    return;

label_0x09a6a8: ;
label_0x09a6b0: ;
label_0x09a77c: ;
    return;
}

// [0x09a788..0x09a874]
- (CGRect)adjustedFrameForNativeSkylightView:(id)adjustedFrameForNativeSkylightView proposed:(CGRect)proposed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x09a7c8;
    r2 = [self nativeSkylightView];
    if (adjustedFrameForNativeSkylightView == r2) goto label_0x09a7d8;
    return CGRectMake(adjustedFrameForNativeSkylightView, proposed, d2, d3);
    r3 = [self nativeSkylightRestoring];
    if ((r3 & 1)) goto label_0x09a7c8;
    r4 = [self overlayView];
    r5 = [(id)r4 dailyCard];
    r6 = [(id)r5 nativeHostView];
    if (!r6) goto label_0x09a7c4;
    r7 = adjustedFrameForNativeSkylightView.superview;
    if (r7 != r6) goto label_0x09a86c;
    r8 = [(id)r6 bounds];
    if (d2 <= 40) goto label_0x09a86c;
    r9 = [(id)r6 bounds];
    if (d12 <= 40) goto label_0x09a7c4;
    r10 = [(id)r6 bounds];
    goto label_0x09a7c4;
    goto label_0x09a7c4;

label_0x09a7c4: ;
label_0x09a7c8: ;
label_0x09a7d8: ;
label_0x09a86c: ;
    return (CGRect)DYVal();
}

// [0x09a874..0x09a8e0]
- (BOOL)shouldKeepNativeSkylightVisible:(id)shouldKeepNativeSkylightVisible {
    DYVal r1, r2, r3, r4;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x09a8bc;
    r2 = [self nativeSkylightView];
    if (shouldKeepNativeSkylightVisible != r2) goto label_0x09a8b0;
    r3 = [self nativeSkylightRestoring];
    if (!(r3 & 1)) goto label_0x09a8d0;

label_0x09a8b0: ;
    goto label_0x09a8c0;

label_0x09a8bc: ;
    return 0;

label_0x09a8d0: ;
    r4 = [0 wantNativeSkylightHosted];
    goto label_0x09a8b4;

label_0x09a8b4: ;
label_0x09a8c0: ;
    return (BOOL)DYVal();
}

// [0x09a8e0..0x09aa28]
- (void)layoutMountedNativeSkylightView:(id)layoutMountedNativeSkylightView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = [self nativeSkylightMounted];
    if (!r1) goto label_0x09a940;
    r2 = [self nativeSkylightView];
    if (layoutMountedNativeSkylightView == r2) goto label_0x09a920;
    goto label_0x09a940;
    r3 = [self nativeSkylightRestoring];
    if ((r3 & 1)) goto label_0x09a940;
    r4 = [self enforceMountedSkylightCollectionViewBounds:layoutMountedNativeSkylightView];
    r5 = [self isNativeSkylightScrolling];
    if (!(r5 & 1)) goto label_0x09a94c;

label_0x09a940: ;
    return;
    r6 = [TKKSConfig shared];
    r7 = [self overlayView];
    r8 = [(id)r7 traitCollection];
    r9 = [(id)r6 isDarkActiveForTraitCollection:r8];
    r10 = layoutMountedNativeSkylightView.bounds;
    r11 = [NSString stringWithFormat:@"%d_%.0f_%.0f"];
    r12 = [self lastSkylightStyleStamp];
    r13 = [(id)r11 isEqualToString:r12];
    if ((r13 & 1)) goto label_0x09a9e8;
    r14 = [self setLastSkylightStyleStamp:r11];
    r15 = [self styleMountedNativeSkylightView:layoutMountedNativeSkylightView];

label_0x09a9e8: ;
    r16 = [self nativeSkylightItemCount];
    r17 = [self overlayView];
    r18 = [(id)r17 dailyCard];
    r19 = [(id)r18 updateHostedStateWithItemCount:r16 hasNativeView:1];
    goto label_0x09a918;

label_0x09a918: ;
label_0x09a920: ;
label_0x09a94c: ;
    return;
}

// [0x09aa28..0x09aa2c]
- (void)overlayDidUpdateDailyCardVisibility {
    [self syncNativeSkylightMountState];
    return;
}

// [0x09aa2c..0x09af18]
- (id)resolveSkylightCollectionView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self nativeSkylightView];
    r2 = [self nativeSkylightCollectionView];
    if (!r2) goto label_0x09aa90;
    if (!r1) goto label_0x09aa90;
    r3 = [(id)r2 isDescendantOfView:r1];
    if (!r3) goto label_0x09aa94;
    goto label_0x09aef8;

label_0x09aa90: ;
    if (!r1) goto label_0x09ab0c;

label_0x09aa94: ;
    r4 = [NSMutableArray arrayWithObject:r1];
    r5 = [(id)r4 count];
    if (0 >= r5) goto label_0x09ab04;
    r6 = [(id)r4 objectAtIndexedSubscript:0];
    r7 = [UICollectionView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, 0);
    if ((r8 & 1)) goto label_0x09ac3c;
    r9 = [(id)r6 subviews];
    r10 = [(id)r4 addObjectsFromArray:r9];
    goto label_0x09aab0;

label_0x09ab0c: ;
    r11 = [self skylightViewComponent];
    if (!r11) goto label_0x09ac64;
    r12 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"collectionView"]];
    r13 = [UICollectionView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, r11, @[@"collectionView"]);
    if ((r14 & 1)) goto label_0x09aef0;
    r15 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"view", @"skylightView", @"containerView"]];
    r16 = [UIView class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, r11, @[@"view", @"skylightView", @"containerView"]);
    if (!(r17 & 1)) goto label_0x09ac68;
    r18 = [NSMutableArray arrayWithObject:r15];
    r19 = [(id)r18 count];
    if (!r19) goto label_0x09ac70;
    r20 = [(id)r18 firstObject];
    r21 = [(id)r18 removeObjectAtIndex:0];
    r22 = [UICollectionView class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r22, 0, @[@"view", @"skylightView", @"containerView"]);
    if ((r23 & 1)) goto label_0x09ac70;
    r24 = [(id)r20 subviews];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r25) goto label_0x09ac30;

label_0x09abfc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09ac0c;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x09ac0c: ;
    r27 = [(id)r18 addObject:v8[0]];
    if ((0 + 1) < r25) goto label_0x09ac00;
    r28 = [(id)r24 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r28) goto label_0x09abfc;
    goto label_0x09aba4;
    r29 = [self setNativeSkylightCollectionView:(0 + 1)];
    r30 = [self nativeSkylightCollectionView];
    goto label_0x09aef8;

label_0x09ac64: ;
    goto label_0x09ac88;

label_0x09ac68: ;
    goto label_0x09ac78;
    if (!1) goto label_0x09aef0;

label_0x09ac88: ;
    r31 = [self chatListVC];
    r32 = [(id)r31 view];
    if (!r32) goto label_0x09acbc;
    goto label_0x09ace0;

label_0x09acbc: ;
    r33 = [self messageTabVC];
    r34 = [(id)r33 view];
    if (!r34) goto label_0x09aed4;
    r35 = [NSMutableArray arrayWithObject:r34];
    r36 = [(id)r35 count];
    if (!r36) goto label_0x09aecc;
    r37 = [(id)r35 firstObject];
    r38 = [(id)r35 removeObjectAtIndex:0];
    r39 = [self overlayView];
    if (r37 == r39) goto label_0x09aebc;
    r40 = [UICollectionView class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r40, 0);
    if (!(r41 & 1)) goto label_0x09ae58;
    r42 = [(id)r37 dataSource];
    if (!r42) goto label_0x09ad9c;
    r43 = [(id)r37 dataSource];
    r44 = [(id)r43 class];
    r45 = DY_SDK_CALL(NSStringFromClass, r44, r40, 0);
    goto label_0x09ada4;

label_0x09ad9c: ;
    r46 = [(id)r37 delegate];
    if (!r46) goto label_0x09adf8;
    r47 = [(id)r37 delegate];
    r48 = [(id)r47 class];
    r49 = DY_SDK_CALL(NSStringFromClass, r48);
    goto label_0x09ae00;

label_0x09adf8: ;
    r50 = [(id)r37 class];
    r51 = DY_SDK_CALL(NSStringFromClass, r50);
    r52 = [@"" containsString:@"Skylight"];
    if ((r52 & 1)) goto label_0x09ae38;
    r53 = [@"" containsString:@"Skylight"];
    if ((r53 & 1)) goto label_0x09ae38;
    r54 = [(id)r51 containsString:@"Skylight"];
    if (!r54) goto label_0x09aec4;
    if (!0) goto label_0x09aedc;
    r55 = [(id)r37 subviews];
    r56 = [(id)r55 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r56) goto label_0x09aeb0;

label_0x09ae80: ;
    if ((*v8) == (*v8)) goto label_0x09ae90;
    r57 = DY_SDK_CALL(objc_enumerationMutation, r55);

label_0x09ae90: ;
    r58 = [(id)r35 addObject:v8[0]];
    if ((0 + 1) < r56) goto label_0x09ae84;
    r59 = [(id)r55 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r59) goto label_0x09ae80;
    goto label_0x09ad10;

label_0x09aec4: ;
    goto label_0x09ae44;

label_0x09aecc: ;
    goto label_0x09aee0;

label_0x09aed4: ;
    goto label_0x09aee8;
    if ((*stack_chk_guard) != v8) goto label_0x09af14;
    return 0;

label_0x09af14: ;

label_0x09aab0: ;
label_0x09ab04: ;
label_0x09aba4: ;
label_0x09ac00: ;
label_0x09ac30: ;
label_0x09ac3c: ;
label_0x09ac70: ;
label_0x09ac78: ;
label_0x09ace0: ;
label_0x09ad10: ;
label_0x09ada4: ;
label_0x09ae00: ;
label_0x09ae38: ;
label_0x09ae44: ;
label_0x09ae58: ;
label_0x09ae84: ;
label_0x09aeb0: ;
label_0x09aebc: ;
label_0x09aedc: ;
label_0x09aee0: ;
label_0x09aee8: ;
label_0x09aef0: ;
label_0x09aef8: ;
    return (id)DYVal();
}

// [0x09af18..0x09b078]
- (id)resolveSkylightDataSourceForCollectionView:(id)resolveSkylightDataSourceForCollectionView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [resolveSkylightDataSourceForCollectionView dataSource];
    r2 = DY_SDK_CALL(NSSelectorFromString, @"snapshot", resolveSkylightDataSourceForCollectionView);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r2, resolveSkylightDataSourceForCollectionView);
    if (!(r3 & 1)) goto label_0x09af6c;
    r4 = [resolveSkylightDataSourceForCollectionView dataSource];
    goto label_0x09b04c;

label_0x09af6c: ;
    r5 = [self nativeSkylightView];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"skylightInterface"]];
    if (!r6) goto label_0x09afb4;
    goto label_0x09afc8;

label_0x09afb4: ;
    r7 = [self skylightViewComponent];
    r8 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"collectionView"]];
    if (!resolveSkylightDataSourceForCollectionView) goto label_0x09b020;
    if (!r8) goto label_0x09b020;
    if (resolveSkylightDataSourceForCollectionView == r8) goto label_0x09b020;

label_0x09b008: ;
    r9 = [resolveSkylightDataSourceForCollectionView dataSource];
    goto label_0x09b044;

label_0x09b020: ;
    r10 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"dataSource"]];
    if (!r10) goto label_0x09b05c;
    return r10;

label_0x09b05c: ;
    if (resolveSkylightDataSourceForCollectionView) goto label_0x09b000;
    r11 = [resolveSkylightDataSourceForCollectionView resolveSkylightCollectionView];
    goto label_0x09b008;

label_0x09afc8: ;
label_0x09b000: ;
label_0x09b044: ;
label_0x09b04c: ;
    return (id)DYVal();
}

// [0x09b078..0x09b13c]
- (id)dailyMomentController {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self skylightViewComponent];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"momentInterface"]];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"momentController"]];
    if (!r3) goto label_0x09b0f4;
    goto label_0x09b128;

label_0x09b0f4: ;
    r4 = [(id)r3 skylightMomentComponent];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"momentController"]];
    return r5;

label_0x09b128: ;
    return (id)DYVal();
}

// [0x09b13c..0x09b7e8]
- (void)readStoryStateForItem:(id)readStoryStateForItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x50, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v2, v8;
    double d0 = 0.0, d9 = 0.0;
    r1 = [readStoryStateForItem setHasStory:0];
    r2 = [readStoryStateForItem setStoryUnread:0];
    r3 = [readStoryStateForItem setStoryExpiresAt:0];
    r4 = [readStoryStateForItem setStoryID:0];
    r5 = [readStoryStateForItem nativeModel];
    r6 = [readStoryStateForItem isSystemShortcut];
    if ((r6 & 1)) goto label_0x09b7a0;
    if (!r5) goto label_0x09b7a0;
    r7 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"momentColorRingInfo"]];
    r8 = hook_or_fn_0x0a48b4(r7, readStoryStateForItem, r5, @[@"momentColorRingInfo"]);
    if ((r8 & 1)) goto label_0x09b1d8;

label_0x09b1d8: ;
    r9 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"friendInfoModel"]];
    r10 = [NSDate date];
    r11 = [(id)r10 timeIntervalSince1970];
    r12 = hook_or_fn_0x0a4ce4(r5, @[@"storyExpireTime", @"momentExpireTime"], r5, @[@"friendInfoModel"]);
    r13 = hook_or_fn_0x0a4bb0(r5, @[@"isStoryExpired", @"isMomentExpired"], r5, @[@"friendInfoModel"]);
    r14 = [(id)r13 boolValue];
    if (!(r14 & 1)) goto label_0x09b250;
    goto label_0x09b794;
    if (d9 ls 0.0) goto label_0x09b798;
    r15 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"storyCoverInfos"]];
    r16 = [NSArray class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, r5, @[@"storyCoverInfos"]);
    if (!(r17 & 1)) goto label_0x09b4c0;
    r18 = [(id)r15 count];
    if (!r18) goto label_0x09b4c0;
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (!r19) goto label_0x09b56c;

label_0x09b2dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09b2ec;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x09b2ec: ;
    r21 = [NSNull null];
    if (v8[0] == r21) goto label_0x09b47c;
    r22 = hook_or_fn_0x0a4bb0(v8[0], @[@"isExpired", @"expired"]);
    r23 = [(id)r22 boolValue];
    if ((r23 & 1)) goto label_0x09b480;
    r24 = hook_or_fn_0x0a4708(v8[0], @[@"authorUID", @"authorUid", @"author_id", @"uid"]);
    r25 = [(id)r24 length];
    if (!r25) goto label_0x09b3a0;
    r26 = [(id)r23 uid];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x09b39c;
    r28 = [(id)r23 uid];
    r29 = [(id)r24 isEqualToString:r28];
    if (r29) goto label_0x09b3a0;
    goto label_0x09b450;

label_0x09b3a0: ;
    r30 = hook_or_fn_0x0a4ce4(v8[0], @[@"expireTime", @"expireAt", @"expirationTime", @"expireTimestamp"]);
    if (d0 ls 0.0) goto label_0x09b450;
    r31 = hook_or_fn_0x0a4bb0(v8[0], @[@"isRead", @"hasRead", @"isViewed"]);
    r32 = hook_or_fn_0x0a4814(v8[0], @[@"isRead", @"hasRead", @"isViewed"]);
    if (v8) goto label_0x09b408;

label_0x09b408: ;
    r33 = [(id)r31 isEqual:kCFBooleanFalse];
    if ((r33 & 1)) goto label_0x09b440;
    r34 = hook_or_fn_0x0a4bb0(v8[0], @[@"isUnread"], kCFBooleanFalse);
    r35 = [(id)r34 boolValue];
    if (!r35) goto label_0x09b464;

label_0x09b440: ;
    if (!v8) goto label_0x09b458;
    goto label_0x09b464;

label_0x09b450: ;
    goto label_0x09b474;

label_0x09b464: ;

label_0x09b474: ;
    if ((0 + 1) < r19) goto label_0x09b2e0;
    r36 = [(id)r15 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (r36) goto label_0x09b2dc;
    if (!(1 & 1)) goto label_0x09b580;
    goto label_0x09b4d0;

label_0x09b4c0: ;

label_0x09b4d0: ;
    if (!0) goto label_0x09b504;
    r37 = hook_or_fn_0x0a4654(0, &local_0x98);
    if (((r37 == 0) & 1)) goto label_0x09b534;

label_0x09b504: ;
    r38 = hook_or_fn_0x0a4bb0(r5, @[@"hasStory", @"hasMoment"]);
    if (!r38) goto label_0x09b53c;
    goto label_0x09b5c4;

label_0x09b534: ;
    goto label_0x09b788;

label_0x09b53c: ;
    r39 = hook_or_fn_0x0a4bb0(r9, @[@"hasStory", @"hasMoment"]);
    if (!r39) goto label_0x09b590;
    goto label_0x09b5bc;

label_0x09b56c: ;
    goto label_0x09b784;

label_0x09b580: ;
    goto label_0x09b788;

label_0x09b590: ;
    r40 = [@[@"isExpired", @"expired"] nativeCellVM];
    r41 = hook_or_fn_0x0a4bb0(r40, @[@"hasStory", @"hasMoment"]);
    r42 = hook_or_fn_0x0a4bb0(r5, @[@"hasUnreadStory", @"hasNewMoment"]);
    if (!r42) goto label_0x09b5f8;
    goto label_0x09b644;

label_0x09b5f8: ;
    r43 = hook_or_fn_0x0a4bb0(0, @[@"hasUnreadStory", @"isNewPost", @"isUnread"]);
    if (!r43) goto label_0x09b624;
    goto label_0x09b640;

label_0x09b624: ;
    r44 = hook_or_fn_0x0a4bb0(r9, @[@"hasUnreadStory", @"hasNewMoment"]);
    r45 = hook_or_fn_0x0a4bb0(0, @[@"isRead", @"hasRead", @"isViewed"]);
    r46 = [self dailyMomentController];
    r47 = hook_or_fn_0x0a4a1c(r46, 0);
    r48 = hook_or_fn_0x0a4bb0(0, @[@"hasColorRing", @"canShowColorRing", @"canEnterOthersMomentFeed"]);
    r49 = [(id)r48 boolValue];
    if (!(r49 & 1)) goto label_0x09b6b0;
    goto label_0x09b6e0;

label_0x09b6b0: ;
    r50 = hook_or_fn_0x0a4bb0(r5, @[@"showStoryRing", @"hasRing"]);
    r51 = [(id)r50 boolValue];
    if ((0 & 1)) goto label_0x09b710;
    if (!r41) goto label_0x09b704;
    r52 = [(id)r41 boolValue];
    if ((r52 & 1)) goto label_0x09b710;
    goto label_0x09b778;

label_0x09b704: ;
    if ((r51 & 1)) goto label_0x09b710;
    r53 = [(id)r44 boolValue];
    if (!r53) goto label_0x09b778;
    r54 = [@[@"isExpired", @"expired"] setHasStory:1];
    if (0) goto label_0x09b728;
    if (!0) goto label_0x09b7c8;

label_0x09b728: ;
    r55 = [@[@"isExpired", @"expired"] setStoryID:0];
    if (!0) goto label_0x09b73c;

label_0x09b73c: ;
    if (!r44) goto label_0x09b748;
    r56 = [(id)r44 boolValue];
    goto label_0x09b760;

label_0x09b748: ;
    if (!(0 & 1)) goto label_0x09b758;
    goto label_0x09b764;
    r57 = [(id)r45 isEqual:kCFBooleanFalse];

label_0x09b760: ;

label_0x09b764: ;
    r58 = [@[@"isExpired", @"expired"] setStoryUnread:v2];
    r59 = [@[@"isExpired", @"expired"] setStoryExpiresAt:v2];

label_0x09b794: ;
    if ((*stack_chk_guard) != v8) goto label_0x09b7e4;
    return;

label_0x09b7c8: ;
    r60 = hook_or_fn_0x0a4814(0);
    goto label_0x09b72c;

label_0x09b7e4: ;

label_0x09b250: ;
label_0x09b2e0: ;
label_0x09b39c: ;
label_0x09b458: ;
label_0x09b47c: ;
label_0x09b480: ;
label_0x09b5bc: ;
label_0x09b5c4: ;
label_0x09b640: ;
label_0x09b644: ;
label_0x09b6e0: ;
label_0x09b710: ;
label_0x09b72c: ;
label_0x09b758: ;
label_0x09b778: ;
label_0x09b784: ;
label_0x09b788: ;
label_0x09b798: ;
label_0x09b7a0: ;
    return;
}

// [0x09b7e8..0x09b8a8]
- (void)scheduleDailyRecovery {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4;
    r1 = [self dailyRecoveryTimer];
    if (r1) goto label_0x09b894;
    r2 = [self dailyRecoveryAttempt];
    if (r2 ls 3) goto label_0x09b824;
    goto label_0x09b894;

label_0x09b824: ;
    r3 = [self overlayView];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x09b8a0;
    r5 = [self dailyRecoveryAttempt];
    r6 = [self setDailyRecoveryAttempt:(r5 + 1)];
    r7 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:__global_block_0x0a62ac block:v4];
    r8 = [self setDailyRecoveryTimer:r7];

label_0x09b894: ;
    return;

label_0x09b8a0: ;
    return;
}

// [0x09b8a8..0x09b8ec]
- (void)resetDailyRecovery {
    DYVal r1, r2, r3, r4;
    r1 = [self dailyRecoveryTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setDailyRecoveryTimer:0];
    r4 = [self setDailyRecoveryAttempt:0];
    [self setPendingDailyOwners:0];
    return;
}

// [0x09b8ec..0x09b8f4]
- (BOOL)syncSkylightFromComponent:(id)syncSkylightFromComponent {
    return [self syncSkylightFromComponent:syncSkylightFromComponent currentItems:0];
}

// [0x09b8f4..0x09eda4] // Keys: tkks.msg.cachedDaily.v1
- (BOOL)syncSkylightFromComponent:(id)syncSkylightFromComponent currentItems:(id *)currentItems {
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
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464;
    DYVal r465, r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480;
    DYVal r481, r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495, r496;
    DYVal r497, r498, r499, r500, r501, r502, r503, r504, r505, r506, r507, r508, r509, r510, r511, r512;
    DYVal r513, r514, r515, r516, r517, r518, r519, r520, r521, r522, r523, r524, r525, r526, r527, r528;
    DYVal r529, r530, r531, r532, r533, r534, r535, r536, r537;
    DYVal local_0x190, local_0x1d0, local_0x210, local_0x250, local_0x290, local_0x2d0, local_0x310, local_0x350, local_0x390, local_0x3d0, local_0x410, local_0x450;
    DYVal local_0x490, local_0x4d0, local_0x510, local_0x550, local_0x590, local_0x610, local_0x690, local_0x710, local_0x738, local_0x740, local_0x7c0, local_0x840;
    DYVal local_0x8c0, local_0x940, local_0x9c0, local_0x9d0, local_0x9e0, local_0xa60, local_0xa78, local_0xa90, local_0xb10, local_0xb90, local_0xb98, local_0xc18;
    DYVal local_0xc30, local_0xcb0, local_0xd30, local_0xdb0;
    DYVal stack_chk_guard, v0, v1, v10, v2, v30, v4, v8, v9, w1;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self overlayView];
    if (!r1) goto label_0x09ed80;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 enabled];
    if (!r3) goto label_0x09b9f0;
    r4 = hook_or_fn_0x0a43ec(r1, v30, syncSkylightFromComponent, currentItems);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x09ba00;
    r6 = [self activeLoginUID];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x09b9f8;
    r8 = [self activeLoginUID];
    r9 = [(id)r4 isEqualToString:r8];
    if ((r9 & 1)) goto label_0x09ba00;
    r10 = [self chatListVC];
    if (!r10) goto label_0x09ed78;
    r11 = [self chatListVC];
    r12 = [self scheduleSyncChatListFromVC:r11];
    goto label_0x09ed78;

label_0x09b9f0: ;
    goto label_0x09ed80;
    r13 = [(id)r4 length];
    if (!r13) goto label_0x09ba10;
    r14 = [self setActiveLoginUID:r4];

label_0x09ba10: ;
    r15 = [self nativeSkylightView];
    if (!r15) goto label_0x09ba2c;
    goto label_0x09ba4c;

label_0x09ba2c: ;
    r16 = [self skylightViewComponent];
    if (r16) goto label_0x09ba4c;
    r17 = [self scanForNativeSkylightView];

label_0x09ba4c: ;
    r18 = [self resolveSkylightCollectionView];
    r19 = [self resolveSkylightDataSourceForCollectionView:r18];
    r20 = [NSMutableDictionary dictionary];
    r21 = [TKKSRuntime safeObjectFrom:r19 selectors:@[@"snapshot"]];
    r22 = hook_or_fn_0x0a5ec0(r21, @"sectionIdentifiers", r19, @[@"snapshot"]);
    r23 = hook_or_fn_0x0a5ec0(r21, @"itemIdentifiers", r19, @[@"snapshot"]);
    r24 = DY_SDK_CALL(NSSelectorFromString, @"itemIdentifiersInSectionWithIdentifier:", @"itemIdentifiers", r19, @[@"snapshot"]);
    r25 = DY_SDK_CALL(NSSelectorFromString, @"indexPathForItemIdentifier:", @"itemIdentifiers", r19, @[@"snapshot"]);
    r26 = DY_SDK_CALL(NSSelectorFromString, @"itemIdentifierForIndexPath:", @"itemIdentifiers", r19, @[@"snapshot"]);
    if (!r22) goto label_0x09bb38;
    r27 = [(id)r22 count];
    if (!r27) goto label_0x09bb40;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r21, r24, r19, @[@"snapshot"]);
    goto label_0x09bb48;

label_0x09bb38: ;
    goto label_0x09bb48;

label_0x09bb40: ;

label_0x09bb48: ;
    r29 = [NSMutableIndexSet indexSet];
    r30 = [NSMutableDictionary dictionary];
    r31 = [NSHashTable hashTableWithOptions:512];
    r32 = [NSMutableArray array];
    r33 = [(id)r22 count];
    if (0 >= r33) goto label_0x09bcd4;
    r34 = [(id)r22 objectAtIndexedSubscript:0];
    r35 = [(id)r34 description];
    r36 = [(id)r35 containsString:@"Setting"];
    if (!r36) goto label_0x09bc00;
    r37 = [(id)r29 addIndex:0];

label_0x09bc00: ;
    if (!(1 & 1)) goto label_0x09bcb0;
    r38 = hook_or_fn_0x0a5f6c(r21, r24, r34);
    r39 = [NSArray class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r39, r34);
    if (!(r40 & 1)) goto label_0x09bcb8;
    r41 = [(id)r38 count];
    if (0 >= r41) goto label_0x09bcc0;
    r42 = [(id)r38 objectAtIndexedSubscript:0];
    r43 = [NSNull null];
    if (r42 == r43) goto label_0x09bc9c;
    r44 = [NSIndexPath indexPathForItem:0 inSection:0];
    r45 = [(id)r30 setObject:r42 forKeyedSubscript:r44];
    r46 = [(id)r31 addObject:r42];
    goto label_0x09bca4;

label_0x09bc9c: ;
    goto label_0x09bc34;

label_0x09bcb0: ;
    goto label_0x09bcc8;

label_0x09bcb8: ;

label_0x09bcc0: ;
    goto label_0x09bbb8;

label_0x09bcd4: ;
    r47 = [(id)r18 visibleCells];
    r48 = [(id)r47 countByEnumeratingWithState:&local_0x550 objects:&local_0xdb0 count:16];
    if (!r48) goto label_0x09bd6c;

label_0x09bd0c: ;

label_0x09bd10: ;
    if ((*v8) == (*v8)) goto label_0x09bd20;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x09bd20: ;
    r50 = [(id)r18 indexPathForCell:v8[0]];
    if (!r50) goto label_0x09bd4c;
    r51 = [(id)r20 setObject:v8[0] forKeyedSubscript:r50];
    if ((0 + 1) < r48) goto label_0x09bd10;
    r52 = [(id)r47 countByEnumeratingWithState:&local_0x550 objects:&local_0xdb0 count:16];
    if (r52) goto label_0x09bd0c;
    r53 = [NSMutableArray array];
    r54 = [(id)r18 numberOfSections];

label_0x09bd9c: ;
    if (0 == r44) goto label_0x09be68;
    r55 = [(id)r18 numberOfItemsInSection:0];
    r56 = [NSNumber numberWithInteger:r55];
    r57 = [(id)r53 addObject:r56];

label_0x09bde0: ;
    if ((*v8) == 0) goto label_0x09be58;
    r58 = [NSIndexPath indexPathForItem:0 inSection:0];
    r59 = [(id)r30 objectForKeyedSubscript:r58];
    if (r59) goto label_0x09be4c;
    r60 = hook_or_fn_0x0a5f6c(r19, r26, r58, 0);
    if (!r60) goto label_0x09be48;
    r61 = [(id)r30 setObject:r60 forKeyedSubscript:r58];
    r62 = [(id)r31 addObject:r60];
    goto label_0x09bde0;

label_0x09be58: ;
    goto label_0x09bd9c;

label_0x09be68: ;
    r63 = [NSHashTable hashTableWithOptions:512];
    r64 = [(id)r30 count];
    r65 = [(id)r23 count];
    if (r64 >= r65) goto label_0x09bf14;
    r66 = [(id)r23 countByEnumeratingWithState:&local_0x510 objects:&local_0xd30 count:16];
    if (!r66) goto label_0x09bf10;

label_0x09bed0: ;

label_0x09bed4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09bee4;
    r67 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x09bee4: ;
    r68 = [(id)r63 addObject:v8[0]];
    if ((0 + 1) < r66) goto label_0x09bed4;
    r69 = [(id)r23 countByEnumeratingWithState:&local_0x510 objects:&local_0xd30 count:16];
    if (r69) goto label_0x09bed0;

label_0x09bf14: ;
    r70 = [(id)r20 countByEnumeratingWithState:&local_0x4d0 objects:&local_0xcb0 count:16];
    if (!r70) goto label_0x09c070;

label_0x09bf58: ;

label_0x09bf5c: ;
    if ((*v8) == (*1)) goto label_0x09bf70;
    r71 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x09bf70: ;
    r72 = [(id)r30 objectForKeyedSubscript:v8[0]];
    if (r72) goto label_0x09c050;
    r73 = [(id)r20 objectForKeyedSubscript:v8[0]];
    r74 = hook_or_fn_0x0a56dc(r73, v8[0]);
    if (!r74) goto label_0x09c050;
    r75 = [TKKSRuntime safeObjectFrom:r74 selectors:@[@"model"]];
    if (!r75) goto label_0x09bff4;
    r76 = [(id)r63 containsObject:r75];
    if (!r76) goto label_0x09bff4;

label_0x09bff4: ;
    r77 = [(id)r31 containsObject:r75];
    if ((r77 & 1)) goto label_0x09c048;
    if (!(1 & 1)) goto label_0x09c038;
    r78 = [(id)r63 containsObject:r75];
    if ((r78 & 1)) goto label_0x09c038;
    r79 = hook_or_fn_0x0a5f6c(r78, r75);
    r80 = [v8[0] isEqual:r79];
    if (!r80) goto label_0x09c048;

label_0x09c038: ;
    r81 = [(id)r30 setObject:r75 forKeyedSubscript:v8[0]];
    r82 = [(id)r31 addObject:r75];
    if ((0 + 1) < r70) goto label_0x09bf5c;
    r83 = [(id)r20 countByEnumeratingWithState:&local_0x4d0 objects:&local_0xcb0 count:16];
    if (r83) goto label_0x09bf58;
    r84 = hook_or_fn_0x0a5ec0(syncSkylightFromComponent, @"allCellViewModel", &local_0x4d0, &local_0xcb0);
    r85 = [TKKSRuntime safeObjectFrom:syncSkylightFromComponent selectors:@[@"cellVMDict"]];
    r86 = [NSDictionary class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r86, syncSkylightFromComponent, @[@"cellVMDict"]);
    if (!(r87 & 1)) goto label_0x09c0e4;
    r88 = [(id)r85 allValues];
    goto label_0x09c0e8;

label_0x09c0e4: ;

label_0x09c0e8: ;
    r89 = [NSMapTable mapTableWithKeyOptions:512 valueOptions:0];
    if (!(1 & 1)) goto label_0x09c118;
    goto label_0x09c12c;

label_0x09c118: ;
    r90 = [(id)r84 count];

label_0x09c12c: ;
    r91 = [NSArray arrayWithObjects:&local_0xc18 count:3];
    r92 = [(id)r91 countByEnumeratingWithState:&local_0x490 objects:&local_0xc30 count:16];
    if (!r92) goto label_0x09c5dc;

label_0x09c1b8: ;

label_0x09c1bc: ;
    if ((*v8) == (*r92)) goto label_0x09c1d4;
    r93 = DY_SDK_CALL(objc_enumerationMutation, r91);

label_0x09c1d4: ;
    r94 = [v8[0] countByEnumeratingWithState:&local_0x450 objects:&local_0xb98 count:16];
    if (!r94) goto label_0x09c5a4;

label_0x09c260: ;

label_0x09c264: ;
    if ((*v8) == (*r18)) goto label_0x09c284;
    r95 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x09c284: ;
    r96 = [NSArray class];
    r97 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[v10], r96);
    if (!(r97 & 1)) goto label_0x09c2ac;
    goto label_0x09c2d0;

label_0x09c2ac: ;
    r98 = [NSArray arrayWithObjects:&local_0xb90 count:1];

label_0x09c2d0: ;
    r99 = [(id)r98 countByEnumeratingWithState:&local_0x410 objects:&local_0xb10 count:16];
    if (!r99) goto label_0x09c56c;

label_0x09c2fc: ;

label_0x09c300: ;
    if ((*v8) == (*v8)) goto label_0x09c310;
    r100 = DY_SDK_CALL(objc_enumerationMutation, r98);

label_0x09c310: ;
    r101 = [NSNull null];
    if (v8[0] == r101) goto label_0x09c480;
    r102 = [(id)r31 containsObject:v8[0]];
    if ((r102 & 1)) goto label_0x09c484;
    r103 = [TKKSRuntime safeObjectFrom:v8[0] selectors:@[@"model"]];
    if (r103 == 0) goto label_0x09c3ac;
    r104 = [(id)r31 containsObject:r103];
    if (!r104) goto label_0x09c3ac;
    r105 = [(id)r89 objectForKey:r103];
    if (!(r105 == 0)) goto label_0x09c480;
    r106 = [(id)r89 setObject:v8[0] forKey:r103];
    goto label_0x09c480;

label_0x09c3ac: ;
    r107 = hook_or_fn_0x0a5f6c(v8[0]);
    r108 = [NSIndexPath class];
    r109 = DY_SDK_CALL(objc_opt_isKindOfClass, r107, r108, v8[0]);
    if (!(r109 & 1)) goto label_0x09c45c;
    r110 = [(id)r107 length];
    if (r110 != 2) goto label_0x09c45c;
    r111 = [(id)r107 section];
    if (((r111 >> 63) & 1)) goto label_0x09c45c;
    r112 = [(id)r107 item];
    if (((r112 >> 63) & 1)) goto label_0x09c45c;
    if (!r107) goto label_0x09c460;
    r113 = [(id)r30 objectForKeyedSubscript:r107];
    if (((r113 == 0) & 1)) goto label_0x09c4f4;
    if (!(r23 == 0)) goto label_0x09c47c;
    r114 = [(id)r30 objectForKeyedSubscript:r107];
    r115 = hook_or_fn_0x0a58d0(r114, v8[0], (((r103 == 0) != 0) ? v8[0] : r103));
    goto label_0x09c4e4;

label_0x09c460: ;
    if (!((r23 == 0) & 1)) goto label_0x09c490;

label_0x09c468: ;
    r116 = [(id)r32 addObject:v8[0]];

label_0x09c474: ;
    r117 = [(id)r31 addObject:v8[0]];
    if ((0 + 1) < r99) goto label_0x09c300;
    goto label_0x09c558;

label_0x09c490: ;
    if (!(1 & 1)) goto label_0x09c4a4;
    if ((r90 == 0)) goto label_0x09c468;
    goto label_0x09c4ac;

label_0x09c4a4: ;
    if (((r23 == ((r18 != 0) ? (r23 == 0) : (0 + 1))) & 1)) goto label_0x09c468;

label_0x09c4ac: ;
    if (v8 == v0) goto label_0x09c4c0;
    goto label_0x09c47c;

label_0x09c4c0: ;
    r118 = [(id)v0 count];
    r119 = [(id)r30 count];
    r120 = [(id)r32 count];

label_0x09c4e4: ;
    goto label_0x09c47c;

label_0x09c4f4: ;
    if (!(((r18 != 0) ? (r23 == 0) : (0 + 1)) & 1)) goto label_0x09c508;

label_0x09c4fc: ;
    r121 = [(id)r30 setObject:r118 forKeyedSubscript:0];
    goto label_0x09c474;
    r122 = [0 section];
    r123 = [(id)r53 count];
    if (r122 >= r123) goto label_0x09c47c;
    r124 = [0 item];
    r125 = [0 section];
    r126 = [(id)r53 objectAtIndexedSubscript:r125];
    r127 = [(id)r126 integerValue];
    if (!(r124 < r127)) goto label_0x09c47c;
    goto label_0x09c4fc;

label_0x09c558: ;
    r128 = [(id)r98 countByEnumeratingWithState:&local_0x410 objects:&local_0xb10 count:16];
    if (r128) goto label_0x09c2fc;
    if ((v10 + 1) < r94) goto label_0x09c264;
    r129 = [v8[0] countByEnumeratingWithState:&local_0x450 objects:&local_0xb98 count:16];
    if (r129) goto label_0x09c260;
    if ((0 + 1) < r92) goto label_0x09c1bc;
    r130 = [(id)r91 countByEnumeratingWithState:&local_0x490 objects:&local_0xc30 count:16];
    if (r130) goto label_0x09c1b8;
    goto label_0x09c5e0;

label_0x09c5dc: ;
    if ((1 & 1)) goto label_0x09c61c;
    r131 = [(id)r30 count];
    if (r131) goto label_0x09c61c;
    r132 = [(id)r32 count];
    if (!((r132 != 0) & 1)) goto label_0x09eb10;
    r133 = [(id)r30 count];
    r134 = [(id)r32 count];
    if ((0 & 1)) goto label_0x09c664;
    if (!r23) goto label_0x09c648;
    r135 = [(id)r23 count];
    if (r135 != (r134 + r133)) goto label_0x09c664;

label_0x09c648: ;
    goto label_0x09c66c;

label_0x09c66c: ;
    if ((r134 + r133) < v9) goto label_0x09c680;
    r136 = [(id)r23 count];
    if ((r134 + r133) >= r136) goto label_0x09e7d8;

label_0x09c680: ;

label_0x09c684: ;
    r137 = [NSMutableArray arrayWithCapacity:(r134 + r133)];
    r138 = [(id)r30 allKeys];
    r139 = [(id)r138 sortedArrayUsingSelector:@selector(compare:)];
    r140 = [(id)r139 countByEnumeratingWithState:&local_0x3d0 objects:&local_0xa90 count:16];
    if (!r140) goto label_0x09c8a4;

label_0x09c6fc: ;

label_0x09c700: ;
    if ((*v8) == @selector(cardActionDisabled)) goto label_0x09c714;
    r141 = DY_SDK_CALL(objc_enumerationMutation, r139);

label_0x09c714: ;
    r142 = [(id)r30 objectForKeyedSubscript:v8[0]];
    r143 = [v8[0] section];
    r144 = [(id)r29 containsIndex:r143];
    if (!r144) goto label_0x09c790;
    r145 = [TKKSRuntime safeObjectFrom:r142 selectors:@[@"model"]];
    r146 = [TKKSRuntime safeIntegerFrom:((r145 == 0) ? r142 : r145) selectors:@[@"vmType"] defaultValue:-1];
    if (!(r146 == 1)) goto label_0x09c880;

label_0x09c790: ;
    r147 = [(id)r89 objectForKey:r142];
    if (!r147) goto label_0x09c7b8;
    goto label_0x09c7e8;

label_0x09c7b8: ;
    r148 = [(id)r20 objectForKeyedSubscript:v8[0]];
    r149 = hook_or_fn_0x0a56dc(r148, v8[0]);
    r150 = [TKKSRuntime safeObjectFrom:r149 selectors:@[@"model"]];
    if (((r150 == r142) & 1)) goto label_0x09c820;

label_0x09c820: ;
    r151 = [NSDictionary dictionaryWithObjects:&local_0xa78 forKeys:&local_0xa60 count:3];
    r152 = [(id)r137 addObject:r151];
    if ((0 + 1) < r140) goto label_0x09c700;
    r153 = [(id)r139 countByEnumeratingWithState:&local_0x3d0 objects:&local_0xa90 count:16];
    if (r153) goto label_0x09c6fc;
    r154 = [(id)r32 countByEnumeratingWithState:&local_0x390 objects:&local_0x9e0 count:16];
    if (!r154) goto label_0x09c974;

label_0x09c8d0: ;

label_0x09c8d4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09c8e8;
    r155 = DY_SDK_CALL(objc_enumerationMutation, r32);

label_0x09c8e8: ;
    r156 = [(id)r89 objectForKey:v8[0]];
    r157 = [NSDictionary dictionaryWithObjects:&local_0x9d0 forKeys:&local_0x9c0 count:2];
    r158 = [(id)r137 addObject:r157];
    if ((0 + 1) < r154) goto label_0x09c8d4;
    r159 = [(id)r32 countByEnumeratingWithState:&local_0x390 objects:&local_0x9e0 count:16];
    if (r159) goto label_0x09c8d0;
    if (!r137) goto label_0x09e6c4;
    r160 = [NSMutableDictionary dictionary];
    r161 = [self overlayView];
    r162 = [(id)r161 store];
    r163 = [(id)r162 dailySkylightItems];
    r164 = [(id)r163 countByEnumeratingWithState:&local_0x350 objects:&local_0x940 count:16];
    if (!r164) goto label_0x09cb00;

label_0x09ca3c: ;

label_0x09ca40: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09ca50;
    r165 = DY_SDK_CALL(objc_enumerationMutation, r163);

label_0x09ca50: ;
    r166 = [v8[0] identifier];
    r167 = [(id)r166 length];
    if (!r167) goto label_0x09ca94;
    r168 = [v8[0] identifier];
    r169 = [(id)r160 setObject:v8[0] forKeyedSubscript:r168];

label_0x09ca94: ;
    r170 = [v8[0] isSystemShortcut];
    if ((r170 & 1)) goto label_0x09cae4;
    r171 = [v8[0] uid];
    r172 = [(id)r171 length];
    if (((r172 == 0) & 1)) goto label_0x09cae4;
    r173 = [v8[0] uid];
    r174 = [(id)r160 setObject:v8[0] forKeyedSubscript:r173];
    if ((0 + 1) < r164) goto label_0x09ca40;
    r175 = [(id)r163 countByEnumeratingWithState:&local_0x350 objects:&local_0x940 count:16];
    if (r175) goto label_0x09ca3c;
    r176 = [NSMutableDictionary dictionary];
    if (r4) goto label_0x09cb38;
    r177 = [self activeLoginUID];

label_0x09cb38: ;
    if (!(r4 == 0)) goto label_0x09cb54;
    r178 = [self overlayView];
    r179 = [(id)r178 store];
    r180 = [(id)r179 allItems];
    r181 = [(id)r180 countByEnumeratingWithState:&local_0x310 objects:&local_0x8c0 count:16];
    if (!r181) goto label_0x09cc70;

label_0x09cbb0: ;

label_0x09cbb4: ;
    if ((*v8) == (*v8)) goto label_0x09cbc4;
    r182 = DY_SDK_CALL(objc_enumerationMutation, r180);

label_0x09cbc4: ;
    r183 = [v8[0] category];
    if (r183) goto label_0x09cc54;
    r184 = [v8[0] identifier];
    r185 = [(id)r184 length];
    if (((r185 == 0) & 1)) goto label_0x09cc54;
    r186 = [v8[0] identifier];
    r187 = [(id)r176 setObject:v8[0] forKeyedSubscript:r186];
    r188 = [v8[0] identifier];
    r189 = hook_or_fn_0x0a4490(r188, v0, v8[0], r186);
    r190 = [(id)r189 length];
    if (!r190) goto label_0x09cc50;
    r191 = [(id)r176 setObject:v8[0] forKeyedSubscript:r189];
    if ((0 + 1) < r181) goto label_0x09cbb4;
    r192 = [(id)r180 countByEnumeratingWithState:&local_0x310 objects:&local_0x8c0 count:16];
    if (r192) goto label_0x09cbb0;
    r193 = [NSMutableArray array];
    r194 = [NSMutableSet set];
    r195 = [(id)r137 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x840 count:16];
    if (!r195) goto label_0x09e6d0;

label_0x09cce8: ;

label_0x09ccec: ;
    if ((*v8) == (*r195)) goto label_0x09cd00;
    r196 = DY_SDK_CALL(objc_enumerationMutation, r137);

label_0x09cd00: ;
    r197 = [v8[0] objectForKeyedSubscript:@"vm"];
    r198 = [v8[0] objectForKeyedSubscript:@"ip"];
    r199 = [NSIndexPath class];
    r200 = DY_SDK_CALL(objc_opt_isKindOfClass, r198, r199, @"ip");
    if (!(r200 & 1)) goto label_0x09cd80;
    r201 = [v8[0] objectForKeyedSubscript:@"ip"];
    goto label_0x09cd84;

label_0x09cd80: ;
    r202 = [TKKSRuntime safeObjectFrom:r197 selectors:@[@"model"]];
    r203 = [0 length];
    if (r203 != 2) goto label_0x09cdd8;
    r204 = [0 section];
    if (((r204 >> 63) & 1)) goto label_0x09cdd8;
    r205 = [0 item];
    if (!((r205 >> 63) & 1)) goto label_0x09cde0;

label_0x09cde0: ;
    r206 = hook_or_fn_0x0a5a24(((r202 == 0) ? r197 : r202));
    r207 = [v8[0] objectForKeyedSubscript:@"profile"];
    if (((r207 == 0) ? r197 : r207) == ((r202 == 0) ? r197 : r202)) goto label_0x09ceec;
    r208 = hook_or_fn_0x0a5a24(((r207 == 0) ? r197 : r207), @"profile");
    r209 = hook_or_fn_0x0a5b90(r206, @"profile");
    r210 = hook_or_fn_0x0a5b90(r208, @"profile");
    r211 = hook_or_fn_0x0a5b9c(r206, @"profile");
    r212 = hook_or_fn_0x0a5b9c(r208, @"profile");
    r213 = [(id)r209 length];
    if (!r213) goto label_0x09cea0;
    r214 = [(id)r210 length];
    if (!r214) goto label_0x09cea0;
    r215 = [(id)r209 isEqualToString:r210];
    if (!r215) goto label_0x09ced8;
    r216 = [(id)r211 length];
    if (!r216) goto label_0x09ceb8;
    r217 = [(id)r212 length];
    if (!r217) goto label_0x09ceb8;
    r218 = [(id)r211 isEqualToString:r212];
    if (!r218) goto label_0x09ced8;

label_0x09ceb8: ;
    r219 = [(id)r206 arrayByAddingObjectsFromArray:r208];

label_0x09ceec: ;
    r220 = [(id)r219 objectAtIndexedSubscript:0];
    r221 = [NSNull null];
    if (r220 == r221) goto label_0x09cf40;
    r222 = [(id)r219 objectAtIndexedSubscript:0];
    goto label_0x09cf44;

label_0x09cf40: ;
    if (0) goto label_0x09cfbc;
    r223 = [(id)r219 count];
    if (r223 < 5) goto label_0x09cfb8;
    r224 = [(id)r219 objectAtIndexedSubscript:4];
    r225 = [NSNull null];
    if (((r224 == r225) & 1)) goto label_0x09cfb8;
    r226 = [(id)r219 objectAtIndexedSubscript:4];
    goto label_0x09cfbc;

label_0x09cfb8: ;

label_0x09cfbc: ;
    r227 = [(id)r219 objectAtIndexedSubscript:1];
    r228 = [NSNull null];
    if (r227 == r228) goto label_0x09d010;
    r229 = [(id)r219 objectAtIndexedSubscript:1];
    goto label_0x09d014;

label_0x09d010: ;
    r230 = [(id)r219 objectAtIndexedSubscript:2];
    r231 = [NSNull null];
    if (r230 == r231) goto label_0x09d070;
    r232 = [(id)r219 objectAtIndexedSubscript:2];
    goto label_0x09d074;

label_0x09d070: ;
    r233 = [TKKSRuntime safeObjectFrom:((r202 == 0) ? r197 : r202) selectors:@[@"businessModel"]];
    r234 = [TKKSRuntime safeObjectFrom:((r202 == 0) ? r197 : r202) selectors:@[@"customModel"]];
    r235 = hook_or_fn_0x0a5ba8(r219, @[@"alias", @"remarkName", @"nickname", @"displayName", @"name", @"userName", @"contactName"], ((r202 == 0) ? r197 : r202), @[@"customModel"]);
    if (!r235) goto label_0x09d0f0;
    goto label_0x09d118;
    r236 = [TKKSRuntime safeStringFrom:((r202 == 0) ? r197 : r202) selectors:@[@"title", @"titleText", @"nameText"]];
    r237 = [(id)r236 length];
    if (r237) goto label_0x09d158;
    if (!((r202 == 0) ? r197 : r202)) goto label_0x09d158;
    r238 = [TKKSRuntime safeStringFrom:((r202 == 0) ? r197 : r202) selectors:@[@"title"]];
    r239 = [(id)r238 length];
    if (r239) goto label_0x09d18c;
    if (!r84) goto label_0x09d18c;
    r240 = [TKKSRuntime safeStringFrom:r84 selectors:@[@"title"]];

label_0x09d18c: ;
    if (!0) goto label_0x09d1b4;
    r241 = [(id)r20 objectForKeyedSubscript:0];

label_0x09d1b4: ;
    r242 = hook_or_fn_0x0a575c(r241, r197, ((r202 == 0) ? r197 : r202));
    if ((r242 & 1)) goto label_0x09d1d0;
    r243 = [(id)r240 length];
    if (r243) goto label_0x09d210;
    r244 = [(id)r219 count];
    if (r244 < 5) goto label_0x09d210;
    r245 = [TKKSRuntime safeStringFrom:((r207 == 0) ? r197 : r207) selectors:@[@"title"]];
    r246 = [(id)r245 length];
    if (!0) goto label_0x09d268;
    if (r246) goto label_0x09d268;
    r247 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"titleLabel", @"nameLabel", @"nicknameLabel"]];
    r248 = [TKKSRuntime safeStringFrom:r247 selectors:@[@"text"]];
    r249 = [(id)r219 countByEnumeratingWithState:&local_0x290 objects:&local_0x7c0 count:16];
    if (!r249) goto label_0x09d3ec;

label_0x09d298: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09d2b4;
    r250 = DY_SDK_CALL(objc_enumerationMutation, r219);

label_0x09d2b4: ;
    r251 = [NSNull null];
    if (((v8[0] == r251) & 1)) goto label_0x09d3cc;
    r252 = [@[@"avatarThumb", @"avatarMedium", @"avatarLarger", @"avatar168", @"avatarURLModel", @"skylightAvatarURLList", @"avatarURLList", @"avatarUrlList", @"avatarURL", @"avatarUrl", @"avatar", @"avatarStr", /* +1 more */] countByEnumeratingWithState:&local_0x250 objects:&local_0x740 count:16];
    if (!r252) goto label_0x09d3c4;

label_0x09d304: ;

label_0x09d30c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09d324;
    r253 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium", @"avatarLarger", @"avatar168", @"avatarURLModel", @"skylightAvatarURLList", @"avatarURLList", @"avatarUrlList", @"avatarURL", @"avatarUrl", @"avatar", @"avatarStr", /* +1 more */]);

label_0x09d324: ;
    r254 = [NSArray arrayWithObjects:&local_0x738 count:1];
    r255 = [TKKSRuntime safeObjectFrom:v8[0] selectors:r254];
    r256 = [self urlStringFromAWEURLModel:r255];
    r257 = [(id)r256 length];
    if (!((r257 == 0) & 1)) goto label_0x09d3c4;
    if ((0 + 1) < r252) goto label_0x09d30c;
    r258 = [@[@"avatarThumb", @"avatarMedium", @"avatarLarger", @"avatar168", @"avatarURLModel", @"skylightAvatarURLList", @"avatarURLList", @"avatarUrlList", @"avatarURL", @"avatarUrl", @"avatar", @"avatarStr", /* +1 more */] countByEnumeratingWithState:&local_0x250 objects:&local_0x740 count:16];
    if (r258) goto label_0x09d304;
    r259 = [(id)r256 length];
    if (r259) goto label_0x09d3ec;
    if ((0 + 1) < r249) goto label_0x09d29c;
    r260 = [(id)r219 countByEnumeratingWithState:&local_0x290 objects:&local_0x7c0 count:16];
    if (r260) goto label_0x09d298;
    r261 = [(id)r256 length];
    if (r261) goto label_0x09d438;
    if (!(r90 == 0)) goto label_0x09d438;
    r262 = [TKKSRuntime safeObjectFrom:(r90 == 0) selectors:@[@"selfAvatar", @"avatarUrl", @"iconUrl"]];
    r263 = [self urlStringFromAWEURLModel:r262];
    r264 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"avatarImage"]];
    if (!r264) goto label_0x09d468;
    goto label_0x09d494;
    r265 = [TKKSRuntime safeObjectFrom:((r202 == 0) ? r197 : r202) selectors:@[@"avatarImage", @"image", @"icon"]];
    r266 = [UIImage class];
    r267 = DY_SDK_CALL(objc_opt_isKindOfClass, r265, r266, ((r202 == 0) ? r197 : r202), @[@"avatarImage", @"image", @"icon"]);
    if ((r267 & 1)) goto label_0x09d4d8;
    if (!r84) goto label_0x09d4d8;
    r268 = [TKKSRuntime safeObjectFrom:r84 selectors:@[@"icon", @"image"]];
    r269 = [UIImage class];
    r270 = DY_SDK_CALL(objc_opt_isKindOfClass, r268, r269, r84, @[@"icon", @"image"]);
    if (!(r270 & 1)) goto label_0x09d4f4;
    r271 = [(id)r263 length];
    if (!r271) goto label_0x09da5c;

label_0x09d4f4: ;
    r272 = [TKKSRuntime safeObjectFrom:((r202 == 0) ? r197 : r202) selectors:@[@"momentColorRingInfo"]];
    r273 = hook_or_fn_0x0a5ba8(r219, @[@"conversationID", @"conversationId", @"sessionID", @"sessionId"], ((r202 == 0) ? r197 : r202), @[@"momentColorRingInfo"]);
    r274 = hook_or_fn_0x0a4490(r273, v0, ((r202 == 0) ? r197 : r202), @[@"momentColorRingInfo"]);
    r275 = hook_or_fn_0x0a5b90(r219, v0, ((r202 == 0) ? r197 : r202), @[@"momentColorRingInfo"]);
    r276 = hook_or_fn_0x0a5b9c(r219, v0, ((r202 == 0) ? r197 : r202), @[@"momentColorRingInfo"]);
    r277 = [TKKSRuntime safeIntegerFrom:((r202 == 0) ? r197 : r202) selectors:@[@"vmType"] defaultValue:-1];
    r278 = [(id)r274 length];
    if (!r278) goto label_0x09d5c0;
    r279 = [((r275 == 0) ? r274 : r275) length];
    if (!r279) goto label_0x09d5c0;
    r280 = [(id)r274 isEqualToString:((r275 == 0) ? r274 : r275)];
    if (!(r280 & 1)) goto label_0x09da54;
    r281 = [((r275 == 0) ? r274 : r275) length];
    if (r281) goto label_0x09d5d0;
    r282 = [(id)r276 length];
    if (!r282) goto label_0x09da6c;

label_0x09d5d0: ;

label_0x09d5d4: ;
    r283 = [((((r277 != 1) ? (0 != 0) : (0 + 1)) != 0) ? 0 : (0 != 0)) isEqualToString:@"限时日常"];
    if ((r283 & 1)) goto label_0x09d624;
    r284 = [((((r277 != 1) ? (0 != 0) : (0 + 1)) != 0) ? 0 : (0 != 0)) isEqualToString:@"状态设置"];
    if (!(r284 & 1)) goto label_0x09da40;
    r285 = [TKKSRuntime safeStringFrom:((r202 == 0) ? r197 : r202) selectors:@[@"identifier", @"customIdentifier"]];
    r286 = [(id)r176 objectForKeyedSubscript:((r273 == 0) ? @"" : r273)];
    if (!r286) goto label_0x09d68c;
    goto label_0x09d6c0;

label_0x09d68c: ;
    r287 = [(id)r176 objectForKeyedSubscript:((((r275 == 0) ? r274 : r275) == 0) ? @"" : ((r275 == 0) ? r274 : r275))];
    r288 = [((r275 == 0) ? r274 : r275) length];
    if (!r288) goto label_0x09d734;
    if (!r287) goto label_0x09d734;
    r289 = [(id)r287 identifier];
    r290 = hook_or_fn_0x0a4490(r289, v0, ((((r275 == 0) ? r274 : r275) == 0) ? @"" : ((r275 == 0) ? r274 : r275)));
    r291 = [(id)r290 length];
    if (!r291) goto label_0x09d730;
    r292 = [(id)r290 isEqualToString:((r275 == 0) ? r274 : r275)];
    if ((r292 & 1)) goto label_0x09d730;
    r293 = [(id)r176 objectForKeyedSubscript:((r275 == 0) ? r274 : r275)];
    r294 = [(id)r248 length];
    if (r294) goto label_0x09d758;
    r295 = [(id)r293 title];
    r296 = [(id)r263 length];
    if (r296) goto label_0x09d7a4;
    r297 = [(id)r293 avatarURL];
    r298 = [(id)r297 length];
    if (((r298 == 0) & 1)) goto label_0x09d7a4;
    r299 = [(id)r293 avatarURL];
    r300 = [(id)r295 length];
    if (!r300) goto label_0x09d7c8;
    r301 = [(id)r299 length];
    if (!0) goto label_0x09d97c;
    if (r301) goto label_0x09d97c;
    if (!0) goto label_0x09d7d0;
    goto label_0x09d97c;

label_0x09d7c8: ;
    if (!0) goto label_0x09d97c;

label_0x09d7d0: ;
    r302 = [0 contentView];
    r303 = [NSMutableArray arrayWithObject:r302];
    r304 = [(id)r303 count];
    if (0 >= r304) goto label_0x09d978;
    if (0 >= 0x60) goto label_0x09d978;
    r305 = [(id)r303 objectAtIndexedSubscript:0];
    r306 = [(id)r305 isHidden];
    if ((r306 & 1)) goto label_0x09d950;
    r307 = [(id)r305 alpha];
    if (d0 > d10) goto label_0x09d950;
    r308 = [(id)r305 subviews];
    r309 = [(id)r303 addObjectsFromArray:r308];
    r310 = [(id)r295 length];
    if (r310) goto label_0x09d8f0;
    r311 = [UILabel class];
    r312 = DY_SDK_CALL(objc_opt_isKindOfClass, r305, r311, r308);
    if (!(r312 & 1)) goto label_0x09d8f0;
    r313 = [(id)r305 text];
    r314 = [(id)r313 length];
    if (!r314) goto label_0x09d8ec;
    r315 = [(id)r313 containsString:@"直播"];
    if ((r315 & 1)) goto label_0x09d8ec;
    r316 = [(id)r313 isEqualToString:@"往年今日"];
    if ((r316 & 1)) goto label_0x09d8ec;
    r317 = [(id)r313 isEqualToString:@"在线"];
    if ((r317 & 1)) goto label_0x09d8ec;
    r318 = [(id)r313 isEqualToString:@"离线"];
    if ((r318 & 1)) goto label_0x09d8ec;
    r319 = [(id)r299 length];
    if (r319) goto label_0x09d950;
    r320 = [UIImageView class];
    r321 = DY_SDK_CALL(objc_opt_isKindOfClass, r305, r320, @"离线");
    if (!(r321 & 1)) goto label_0x09d950;
    r322 = [(id)r305 bounds];
    r323 = [(id)r305 image];
    if (!r323) goto label_0x09d948;
    if ((d8 * d9) > d11) goto label_0x09d964;

label_0x09d948: ;
    goto label_0x09d970;

label_0x09d950: ;
    goto label_0x09d804;
    goto label_0x09d954;
    r324 = [(id)r299 length];
    if (r324) goto label_0x09d9a0;
    if (r323) goto label_0x09d9a0;
    r325 = [(id)r293 placeholderAvatar];

label_0x09d9a0: ;
    if ((((r277 != 1) ? (0 != 0) : (0 + 1)) & 1)) goto label_0x09d9b0;
    r326 = hook_or_fn_0x0a5ff4(r313);
    if ((r326 & 1)) goto label_0x09e270;

label_0x09d9b0: ;
    if (r277 == 8) goto label_0x09d9ec;
    if ((r90 == 0)) goto label_0x09d9ec;
    r327 = [((r202 == 0) ? r197 : r202) class];
    r328 = DY_SDK_CALL(NSStringFromClass, r327);
    r329 = [(id)r328 containsString:@"BizViewModel"];

label_0x09d9ec: ;
    r330 = hook_or_fn_0x0a4bb0(((r202 == 0) ? r197 : r202), @[@"isSelf", @"isMyself"]);
    r331 = [(id)r330 boolValue];
    if (!(r331 & 1)) goto label_0x09da14;
    goto label_0x09da9c;
    r332 = [((r275 == 0) ? r274 : r275) length];
    if (!r332) goto label_0x09da98;
    r333 = [self activeLoginUID];
    r334 = [((r275 == 0) ? r274 : r275) isEqualToString:r333];
    goto label_0x09da9c;

label_0x09da40: ;
    r335 = hook_or_fn_0x0a5ff4(((((r277 != 1) ? (0 != 0) : (0 + 1)) != 0) ? 0 : (0 != 0)));
    if (!(r335 & 1)) goto label_0x09da7c;
    goto label_0x09e268;
    goto label_0x09e278;

label_0x09da5c: ;
    goto label_0x09d4f8;
    r336 = [(id)r273 length];
    goto label_0x09d5d4;

label_0x09da7c: ;
    if (!((r202 == 0) ? r197 : r202)) goto label_0x09dc54;
    r337 = [((r202 == 0) ? r197 : r202) class];
    r338 = DY_SDK_CALL(NSStringFromClass, r337);
    goto label_0x09dc5c;

label_0x09da98: ;
    r339 = [TKKSRuntime safeStringFrom:((r202 == 0) ? r197 : r202) selectors:@[@"title", @"titleText"]];
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x09daf4;
    r340 = [(id)r339 isEqualToString:@"限时日常"];
    if ((r340 & 1)) goto label_0x09dae0;
    r341 = [(id)r339 isEqualToString:@"发日常"];
    if (!r341) goto label_0x09daf4;

label_0x09dae0: ;

label_0x09daf4: ;
    if (((0 + 1) & 1)) goto label_0x09db60;
    if (0) goto label_0x09db60;
    r342 = [(id)r339 length];
    if (!r342) goto label_0x09db30;
    r343 = [(id)r339 isEqualToString:@"日常"];
    if ((((0 == 0) ? 0 : r343) & 1)) goto label_0x09db38;
    goto label_0x09db60;

label_0x09db30: ;
    if (!0) goto label_0x09db60;

label_0x09db38: ;
    r344 = [(id)v9 section];
    if (r344) goto label_0x09db60;
    r345 = [0 item];
    if (r345) goto label_0x09db60;

label_0x09db60: ;
    r346 = [@"限时日常" isEqualToString:@"限时日常"];
    if (!(r346 & 1)) goto label_0x09db74;
    goto label_0x09db80;

label_0x09db74: ;
    r347 = [@"限时日常" isEqualToString:@"发日常"];

label_0x09db80: ;
    if (r277 != 4) goto label_0x09dbac;

label_0x09db98: ;
    if (!r268) goto label_0x09dc44;
    r348 = [self setCachedStatusShortcutIcon:r268];
    goto label_0x09dce0;

label_0x09dbac: ;
    r349 = [@"状态设置" isEqualToString:@"状态设置"];
    if (!(v9 & 1)) goto label_0x09dbd0;
    goto label_0x09dbd8;

label_0x09dbd0: ;

label_0x09dbd8: ;
    if ((v9 & 1)) goto label_0x09dc20;
    if ((v8 & 1)) goto label_0x09dc20;
    if (0) goto label_0x09dc20;
    if (!(r336 != 0)) goto label_0x09e26c;
    if (r272) goto label_0x09e358;
    r350 = hook_or_fn_0x0a4bb0(((r202 == 0) ? r197 : r202), @[@"isLiving", @"isLive", @"hasLive"]);
    r351 = [(id)r350 boolValue];
    if (!(r351 & 1)) goto label_0x09e330;
    goto label_0x09e358;

label_0x09dc20: ;
    if (!(v8 & 1)) goto label_0x09e358;
    if (r349) goto label_0x09db98;
    if (!r347) goto label_0x09dc3c;
    if (!r268) goto label_0x09e48c;
    r352 = [self setCachedDailyShortcutIcon:r268];

label_0x09dc3c: ;
    goto label_0x09dce4;
    r353 = [(id)r299 length];
    if (!r353) goto label_0x09dc8c;
    goto label_0x09dce0;

label_0x09dc54: ;

label_0x09dc5c: ;
    r354 = [(id)v0 containsString:@"Notice"];
    if ((r354 & 1)) goto label_0x09dc84;
    r355 = [(id)v0 containsString:@"Interact"];
    if (!(r355 & 1)) goto label_0x09e2e4;
    goto label_0x09e264;

label_0x09dc8c: ;
    r356 = [self cachedStatusShortcutIcon];
    if (!(r356 == 0)) goto label_0x09dccc;
    r357 = [self defaultStatusShortcutIcon];
    r358 = [self setCachedStatusShortcutIcon:r357];

label_0x09dccc: ;
    r359 = [self cachedStatusShortcutIcon];

label_0x09dce0: ;
    r360 = [((r275 == 0) ? r274 : r275) length];
    if (r360) goto label_0x09dd34;
    r361 = [(id)r276 length];
    if (r361) goto label_0x09dd34;
    r362 = [(id)r273 length];
    if (r362) goto label_0x09dd34;
    r363 = [(id)r285 length];
    if (r363) goto label_0x09dd34;
    if (0) goto label_0x09dd34;
    r364 = hook_or_fn_0x0a4708(r272, @[@"uid", @"userID"]);

label_0x09dd34: ;
    r365 = [((r364 == 0) ? ((r276 == 0) ? r273 : r276) : r364) length];
    if (r365) goto label_0x09dd84;
    r366 = [(id)r285 length];
    if (!r366) goto label_0x09dd84;
    r367 = [@"model:" stringByAppendingString:r285];

label_0x09dd84: ;
    if (!1) goto label_0x09ddb0;
    r368 = [((1 != 0) ? @"daily:status" : @"daily:create") length];
    if (r368) goto label_0x09dde0;
    r369 = [NSString stringWithFormat:@"vm:%p"];

label_0x09dde0: ;
    r370 = [(id)r194 containsObject:r369];
    if ((r370 & 1)) goto label_0x09e268;
    if ((1 & 1)) goto label_0x09de0c;
    r371 = [@"状态设置" length];

label_0x09de0c: ;
    r372 = [(id)r160 objectForKeyedSubscript:r369];
    r373 = [(id)r299 length];
    if (r373) goto label_0x09ded0;
    if (r359) goto label_0x09ded0;
    r374 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"avatarImageView", @"avatarView"]];
    r375 = [TKKSRuntime safeObjectFrom:r374 selectors:@[@"image"]];
    r376 = [UIImage class];
    r377 = DY_SDK_CALL(objc_opt_isKindOfClass, r375, r376, r374, @[@"image"]);
    if (!(r377 & 1)) goto label_0x09de9c;
    if (!r375) goto label_0x09de9c;
    goto label_0x09dec8;

label_0x09de9c: ;
    r378 = [(id)r372 avatarURL];
    r379 = [(id)r372 fallbackImage];

label_0x09ded0: ;
    if (!(1 & 1)) goto label_0x09dee4;
    goto label_0x09e130;

label_0x09dee4: ;
    if (0) goto label_0x09df00;
    r380 = [NSNull null];

label_0x09df00: ;
    if (0) goto label_0x09df20;
    r381 = [NSNull null];

label_0x09df20: ;
    if (0) goto label_0x09df48;
    r382 = [NSNull null];

label_0x09df48: ;
    r383 = [NSArray arrayWithObjects:&local_0x710 count:5];
    r384 = [(id)r383 countByEnumeratingWithState:&local_0xd30 objects:&local_0xdb0 count:16];
    if (!r384) goto label_0x09e06c;

label_0x09dfb0: ;

label_0x09dfb4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09dfc4;
    r385 = DY_SDK_CALL(objc_enumerationMutation, r383);

label_0x09dfc4: ;
    r386 = hook_or_fn_0x0a4bb0(v8[0], @[@"isOnlineStatusHidden", @"hideOnlineStatus"]);
    r387 = [(id)r386 boolValue];
    if (r387) goto label_0x09e094;
    r388 = hook_or_fn_0x0a4bb0(v8[0], @[@"canShowOnlineStatus", @"isOnlineStatusVisible"]);
    r389 = [(id)r388 isEqual:kCFBooleanFalse];
    if ((r389 & 1)) goto label_0x09e098;
    if (0) goto label_0x09e040;
    r390 = hook_or_fn_0x0a4bb0(v8[0], @[@"isOnline", @"online"], kCFBooleanFalse);
    if ((0 + 1) < r384) goto label_0x09dfb4;
    r391 = [(id)r383 countByEnumeratingWithState:&local_0xd30 objects:&local_0xdb0 count:16];
    if (r391) goto label_0x09dfb0;
    if (!r390) goto label_0x09e070;
    goto label_0x09e0a4;

label_0x09e070: ;
    r392 = hook_or_fn_0x0a6098(0);
    goto label_0x09e0a4;

label_0x09e0a4: ;
    if (!(0 == 0)) goto label_0x09e0c0;

label_0x09e0c0: ;
    if (0) goto label_0x09e0cc;

label_0x09e0cc: ;
    if (0) goto label_0x09e0d8;

label_0x09e0d8: ;
    r393 = [0 contentView];
    r394 = hook_or_fn_0x0a57a8(r393, 6);
    if ((r394 & 1)) goto label_0x09e128;
    r395 = [TKKSRuntime safeBoolFrom:((r202 == 0) ? r197 : r202) selectors:@[@"isLiving", @"isLive", @"living", @"isInLive", @"hasLive"] defaultValue:0];
    if ((r395 & 1)) goto label_0x09e128;
    r396 = [TKKSRuntime safeBoolFrom:r197 selectors:@[@"isLiving", @"isLive", @"living", @"isInLive", @"hasLive"] defaultValue:0];
    if (!(r396 & 1)) goto label_0x09e314;

label_0x09e128: ;
    r397 = [[TKKSSkylightAvatarItem alloc] init];
    r398 = [(id)r397 setNativeModel:((r202 == 0) ? r197 : r202)];
    r399 = [(id)r397 setNativeCellVM:r197];
    r400 = [(id)r397 setNativeIndexPath:0];
    r401 = [(id)r397 setIdentifier:r369];
    r402 = [@"状态设置" length];
    if (!r402) goto label_0x09e178;
    goto label_0x09e19c;

label_0x09e178: ;
    r403 = [(id)r372 displayName];

label_0x09e19c: ;
    r404 = [(id)r397 setDisplayName:v2];
    if (r402) goto label_0x09e1ac;
    r405 = [(id)r397 setAvatarURL:r378];
    r406 = [(id)r397 setUid:r364];
    r407 = [(id)r397 setSecUid:r276];
    r408 = [(id)r397 setConversationID:r273];
    r409 = [(id)r397 setFallbackImage:r379];
    r410 = [(id)r397 setIsLive:1];
    r411 = [(id)r397 setOnlineKnown:(0 != 0)];
    r412 = [0 boolValue];
    r413 = [(id)r397 setIsOnline:r412];
    r414 = [(id)r397 setIsSystemShortcut:1];
    r415 = [self readStoryStateForItem:r397];
    if ((1 & 1)) goto label_0x09e24c;
    r416 = [(id)r378 length];

label_0x09e24c: ;
    r417 = [(id)r194 addObject:r369];
    r418 = [(id)r193 addObject:r397];

label_0x09e2c8: ;
    if ((0 + 1) < r195) goto label_0x09ccec;
    goto label_0x09e6a4;
    r419 = [TKKSRuntime safeStringFrom:(r90 == 0) selectors:@[@"schema"]];
    if (!r419) goto label_0x09e3a4;
    goto label_0x09e3c4;
    r420 = [TKKSRuntime safeBoolFrom:0 selectors:@[@"isLiving", @"isLive", @"living", @"isInLive", @"hasLive"] defaultValue:0];
    goto label_0x09e12c;

label_0x09e330: ;
    r421 = hook_or_fn_0x0a4bb0(((r202 == 0) ? r197 : r202), @[@"hasStory", @"hasMoment"]);
    r422 = [(id)r421 boolValue];
    if (!(r422 & 1)) goto label_0x09e26c;
    r423 = [@"状态设置" length];
    if (((r423 != 0) & 1)) goto label_0x09dce8;
    if (0) goto label_0x09dce8;
    if (r272) goto label_0x09dce8;
    r424 = [(id)r378 length];
    if (!r424) goto label_0x09e38c;

label_0x09e384: ;
    goto label_0x09dce8;

label_0x09e38c: ;
    if ((0 + 1) != 1) goto label_0x09e39c;
    r425 = [(id)r285 length];
    if (r425) goto label_0x09e384;
    goto label_0x09e26c;
    r426 = [TKKSRuntime safeStringFrom:((r202 == 0) ? r197 : r202) selectors:@[@"schema", @"schemaURL"]];
    r427 = [(id)r426 length];
    if (!r427) goto label_0x09e45c;
    r428 = [(id)r426 lowercaseString];
    r429 = [(id)r428 containsString:@"/comment"];
    if ((r429 & 1)) goto label_0x09e540;
    r430 = [(id)r428 containsString:@"/digg"];
    if ((r430 & 1)) goto label_0x09e540;
    r431 = [(id)r428 containsString:@"/fans"];
    if ((r431 & 1)) goto label_0x09e540;
    r432 = [(id)r428 containsString:@"/at"];
    if ((r432 & 1)) goto label_0x09e540;
    r433 = [(id)r428 containsString:@"notice"];
    if ((r433 & 1)) goto label_0x09e540;
    r434 = [(id)r428 containsString:@"interact"];
    if ((r434 & 1)) goto label_0x09e540;
    r435 = [(id)r428 containsString:@"danmaku"];
    if ((r435 & 1)) goto label_0x09e540;
    r436 = [TKKSRuntime safeStringFrom:((r202 == 0) ? r197 : r202) selectors:@[@"customIdentifier", @"identifier"]];
    if (!r436) goto label_0x09e4a0;
    goto label_0x09e4c0;
    r437 = [(id)r378 length];
    if (!r437) goto label_0x09e548;

label_0x09e494: ;
    goto label_0x09dce4;
    r438 = [TKKSRuntime safeStringFrom:r84 selectors:@[@"identifier"]];
    r439 = [(id)r438 length];
    if (!r439) goto label_0x09e584;
    r440 = [(id)r438 lowercaseString];
    r441 = [(id)r440 containsString:@"notice"];
    if ((r441 & 1)) goto label_0x09e53c;
    r442 = [(id)r440 containsString:@"interact"];
    if ((r442 & 1)) goto label_0x09e53c;
    r443 = [(id)r440 containsString:@"danmaku"];
    if ((r443 & 1)) goto label_0x09e53c;
    r444 = [(id)r440 containsString:@"digg"];
    if ((r444 & 1)) goto label_0x09e53c;
    r445 = [(id)r440 containsString:@"fans_"];
    if ((r445 & 1)) goto label_0x09e53c;
    r446 = [(id)r440 containsString:@"comment_"];
    if (!r446) goto label_0x09e580;
    goto label_0x09e25c;

label_0x09e548: ;
    r447 = [self cachedDailyShortcutIcon];
    if (((r447 == 0) & 1)) goto label_0x09e494;
    r448 = [self cachedDailyShortcutIcon];
    goto label_0x09dc3c;
    goto label_0x09d624;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;
    goto label_0x09e684;

label_0x09e684: ;
    if (w1 != 1) goto label_0x09eda0;
    r449 = DY_SDK_CALL(objc_begin_catch);
    r450 = DY_SDK_CALL(objc_end_catch, r449);
    goto label_0x09e2c8;

label_0x09e6a4: ;
    r451 = [(id)r137 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x840 count:16];
    if (r451) goto label_0x09cce8;
    goto label_0x09e6d4;
    r452 = [self scheduleDailyRecovery];
    goto label_0x09ed68;

label_0x09e6d0: ;
    r453 = [NSMutableArray array];
    r454 = [NSMutableArray array];
    r455 = [(id)r193 countByEnumeratingWithState:&local_0x210 objects:&local_0x690 count:16];
    if (!r455) goto label_0x09e818;

label_0x09e738: ;

label_0x09e73c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09e74c;
    r456 = DY_SDK_CALL(objc_enumerationMutation, r193);

label_0x09e74c: ;
    r457 = [v8[0] isSystemShortcut];
    if (!r457) goto label_0x09e78c;
    r458 = [v8[0] displayName];
    r459 = [(id)r458 isEqualToString:@"状态设置"];
    if (!r459) goto label_0x09e7a0;
    goto label_0x09e7a8;
    r460 = [v8[0] hasStory];
    r461 = [(id)r453 addObject:v8[0]];
    goto label_0x09e7a8;

label_0x09e7a0: ;
    r462 = [(id)r454 addObject:v8[0]];
    if ((0 + 1) < r455) goto label_0x09e73c;
    r463 = [(id)r193 countByEnumeratingWithState:&local_0x210 objects:&local_0x690 count:16];
    if (r463) goto label_0x09e738;
    if (!v8[0]) goto label_0x09e824;
    r464 = [(id)r454 addObject:v8[0]];
    goto label_0x09e824;

label_0x09e7d8: ;
    if (!(r160 & 1)) goto label_0x09c688;
    if ((0 + 1)) goto label_0x09c688;
    if (!r18) goto label_0x09c688;
    if (!0) goto label_0x09c688;
    r465 = [0 count];
    r466 = [(id)r274 count];
    goto label_0x09c684;

label_0x09e824: ;
    r467 = [(id)r193 count];
    r468 = [NSMutableArray arrayWithCapacity:r467];
    r469 = [(id)r468 addObjectsFromArray:r453];
    r470 = [(id)r468 addObjectsFromArray:r454];
    if (!currentItems) goto label_0x09e86c;
    *currentItems = r468;
    r471 = [self overlayView];
    r472 = [(id)r471 store];
    r473 = [(id)r472 dailySkylightItems];
    r474 = [(id)r473 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x610 count:16];
    if (!r474) goto label_0x09e90c;

label_0x09e8c8: ;

label_0x09e8cc: ;
    if ((*v8) == (*currentItems)) goto label_0x09e8dc;
    r475 = DY_SDK_CALL(objc_enumerationMutation, r473);

label_0x09e8dc: ;
    r476 = [v8[0] isSystemShortcut];
    if ((0 + 1) < r474) goto label_0x09e8cc;
    r477 = [(id)r473 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x610 count:16];
    if (r477) goto label_0x09e8c8;
    r478 = [(id)r453 valueForKey:@"identifier"];
    r479 = DY_SDK_CALL(CACurrentMediaTime, r478, @"identifier", &local_0x610);
    r480 = [(id)r453 count];
    if (!r480) goto label_0x09e968;
    r481 = [(id)r453 count];
    goto label_0x09e96c;

label_0x09e968: ;

label_0x09e96c: ;
    r482 = [self pendingDailyOwners];
    r483 = [(id)r482 isEqualToArray:r478];
    if (!r483) goto label_0x09e99c;
    r484 = [self dailyReductionTime];
    goto label_0x09e9a0;

label_0x09e99c: ;
    r485 = [(id)r453 count];
    if ((r485 < (0 + v8)) != 1) goto label_0x09ea1c;
    r486 = [self pendingDailyOwners];
    r487 = [(id)r486 isEqualToArray:r478];
    if ((r487 & 1)) goto label_0x09ea14;
    r488 = [(id)r486 setPendingDailyOwners:r478];
    r489 = [self setDailyReductionTime:r478];
    r490 = [self dailyRecoveryAttempt];
    if (r490 < 4) goto label_0x09ea14;
    r491 = [self setDailyRecoveryAttempt:0];
    r492 = [self scheduleDailyRecovery];
    goto label_0x09ed34;

label_0x09ea1c: ;
    r493 = [self setPendingDailyOwners:0];
    if ((1 & 1)) goto label_0x09ea50;
    r494 = [(id)r453 count];
    if (!r494) goto label_0x09ea50;
    r495 = [self resetDailyRecovery];
    goto label_0x09ea54;
    r496 = [self scheduleDailyRecovery];

label_0x09ea54: ;
    r497 = [NSMutableString string];
    r498 = [(id)r468 countByEnumeratingWithState:&local_0x190 objects:&local_0x590 count:16];
    if (!r498) goto label_0x09eb20;

label_0x09ea90: ;

label_0x09ea94: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09eaa4;
    r499 = DY_SDK_CALL(objc_enumerationMutation, r468);

label_0x09eaa4: ;
    r500 = [v8[0] dailyDisplaySignature];
    r501 = [(id)r497 appendString:r500];
    r502 = [v8[0] storyExpiresAt];
    if (d0 <= 0.0) goto label_0x09eaf0;
    if (d8 == 0.0) goto label_0x09eae8;
    r503 = [v8[0] storyExpiresAt];
    if (d0 <= d8) goto label_0x09eaf0;
    r504 = [v8[0] storyExpiresAt];
    if ((0 + 1) < r498) goto label_0x09ea94;
    r505 = [(id)r468 countByEnumeratingWithState:&local_0x190 objects:&local_0x590 count:16];
    if (r505) goto label_0x09ea90;
    goto label_0x09eb24;

label_0x09eb10: ;
    goto label_0x09c984;

label_0x09eb20: ;
    r506 = [self storyExpiryTimer];
    r507 = [(id)r506 invalidate];
    r508 = [self setStoryExpiryTimer:0];
    if (0.0 <= 0.0) goto label_0x09ebb0;
    r509 = [NSDate date];
    r510 = [(id)r509 timeIntervalSince1970];
    r511 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:__global_block_0x0a6244 block:v4];
    r512 = [self setStoryExpiryTimer:r511];

label_0x09ebb0: ;
    r513 = [self overlayView];
    r514 = [(id)r513 store];
    r515 = [(id)r514 updateWithDailySkylightItems:r468];
    if (!(0 & 1)) goto label_0x09ebf8;
    r516 = [(id)r497 appendString:@"|partial"];

label_0x09ebf8: ;
    r517 = [self lastDailySnapshotSignature];
    r518 = [(id)r517 isEqualToString:r497];
    if ((r518 & 1)) goto label_0x09ed30;
    r519 = [self setLastDailySnapshotSignature:r497];
    r520 = [(id)r453 count];
    r521 = [(id)r454 count];
    r522 = [TKKSRuntime log:@"[SyncSkylight] friends=%lu stories=%lu shortcuts=%lu"];
    if ((0 & 1)) goto label_0x09ec98;
    r523 = [(id)r453 count];
    if (!r523) goto label_0x09ec70;
    r524 = [self saveCachedAvatars:r468 forKey:@"tkks.msg.cachedDaily.v1"];
    goto label_0x09ec98;
    r525 = [(id)r453 count];
    if (r525) goto label_0x09ec98;
    r526 = NSUserDefaults.standardUserDefaults;
    r527 = [(id)r526 removeObjectForKey:@"tkks.msg.cachedDaily.v1"];

label_0x09ec98: ;
    r528 = [self overlayView];
    r529 = [(id)r528 store];
    r530 = [(id)r529 allItems];
    r531 = [(id)r530 count];
    if (!(r531 == 0)) goto label_0x09ed14;
    r532 = [self overlayView];
    r533 = [(id)r532 store];
    r534 = [(id)r533 updateWithSkylightItems:r468];

label_0x09ed14: ;
    r535 = [self overlayView];
    r536 = [(id)r535 reloadHeaderDataOnly];
    if ((*stack_chk_guard) != v0) goto label_0x09ed9c;
    return r453;

label_0x09ed9c: ;

label_0x09eda0: ;
    r537 = __Unwind_Resume();

label_0x09b9f8: ;
label_0x09ba00: ;
label_0x09bbb8: ;
label_0x09bc34: ;
label_0x09bca4: ;
label_0x09bcc8: ;
label_0x09bd4c: ;
label_0x09bd6c: ;
label_0x09be48: ;
label_0x09be4c: ;
label_0x09bf10: ;
label_0x09c048: ;
label_0x09c050: ;
label_0x09c070: ;
label_0x09c45c: ;
label_0x09c47c: ;
label_0x09c480: ;
label_0x09c484: ;
label_0x09c508: ;
label_0x09c56c: ;
label_0x09c5a4: ;
label_0x09c5e0: ;
label_0x09c61c: ;
label_0x09c664: ;
label_0x09c688: ;
label_0x09c7e8: ;
label_0x09c880: ;
label_0x09c8a4: ;
label_0x09c974: ;
label_0x09c984: ;
label_0x09cae4: ;
label_0x09cb00: ;
label_0x09cb54: ;
label_0x09cc50: ;
label_0x09cc54: ;
label_0x09cc70: ;
label_0x09cd84: ;
label_0x09cdd8: ;
label_0x09cea0: ;
label_0x09ced8: ;
label_0x09cf44: ;
label_0x09d014: ;
label_0x09d074: ;
label_0x09d0f0: ;
label_0x09d118: ;
label_0x09d158: ;
label_0x09d1d0: ;
label_0x09d210: ;
label_0x09d268: ;
label_0x09d29c: ;
label_0x09d3c4: ;
label_0x09d3cc: ;
label_0x09d3ec: ;
label_0x09d438: ;
label_0x09d468: ;
label_0x09d494: ;
label_0x09d4d8: ;
label_0x09d4f8: ;
label_0x09d5c0: ;
label_0x09d624: ;
label_0x09d6c0: ;
label_0x09d730: ;
label_0x09d734: ;
label_0x09d758: ;
label_0x09d7a4: ;
label_0x09d804: ;
label_0x09d8ec: ;
label_0x09d8f0: ;
label_0x09d954: ;
label_0x09d964: ;
label_0x09d970: ;
label_0x09d978: ;
label_0x09d97c: ;
label_0x09da14: ;
label_0x09da54: ;
label_0x09da6c: ;
label_0x09da9c: ;
label_0x09dc44: ;
label_0x09dc84: ;
label_0x09dce4: ;
label_0x09dce8: ;
label_0x09ddb0: ;
label_0x09dec8: ;
label_0x09e040: ;
label_0x09e06c: ;
label_0x09e094: ;
label_0x09e098: ;
label_0x09e12c: ;
label_0x09e130: ;
label_0x09e1ac: ;
label_0x09e25c: ;
label_0x09e264: ;
label_0x09e268: ;
label_0x09e26c: ;
label_0x09e270: ;
label_0x09e278: ;
label_0x09e2e4: ;
label_0x09e314: ;
label_0x09e358: ;
label_0x09e39c: ;
label_0x09e3a4: ;
label_0x09e3c4: ;
label_0x09e45c: ;
label_0x09e48c: ;
label_0x09e4a0: ;
label_0x09e4c0: ;
label_0x09e53c: ;
label_0x09e540: ;
label_0x09e580: ;
label_0x09e584: ;
label_0x09e6c4: ;
label_0x09e6d4: ;
label_0x09e78c: ;
label_0x09e7a8: ;
label_0x09e818: ;
label_0x09e86c: ;
label_0x09e90c: ;
label_0x09e9a0: ;
label_0x09ea14: ;
label_0x09ea50: ;
label_0x09eae8: ;
label_0x09eaf0: ;
label_0x09eb24: ;
label_0x09ec70: ;
label_0x09ed30: ;
label_0x09ed34: ;
label_0x09ed68: ;
label_0x09ed78: ;
label_0x09ed80: ;
    return (BOOL)DYVal();
}

// [0x09eda4..0x09f068]
- (id)resolveEditableChatItem:(id)resolveEditableChatItem controller:(id)controller indexPath:(id *)indexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r27, r28, r29, r30, tmp26;
    r1 = [resolveEditableChatItem nativeModel];
    if (!r1) goto label_0x09ee74;
    r2 = [resolveEditableChatItem category];
    if (!r2) goto label_0x09edf0;
    r3 = [resolveEditableChatItem category];
    if (r3 != 1) goto label_0x09ee74;

label_0x09edf0: ;
    r4 = controller.viewIfLoaded;
    r5 = [(id)r4 window];
    r6 = [self overlayView];
    r7 = [(id)r6 window];
    r8 = [(id)r5 isEqual:r7];
    if (!r8) goto label_0x09ee7c;
    r9 = [self overlayView];
    r10 = [(id)r9 isHidden];
    if (!(r10 & 1)) goto label_0x09eeac;
    goto label_0x09ee98;

label_0x09ee74: ;
    goto label_0x09ee94;

label_0x09ee88: ;

label_0x09ee8c: ;
    return 0;
    r11 = [TKKSRuntime safeObjectFrom:controller selectors:@[@"chatList"]];
    r12 = [TKKSRuntime safeObjectFrom:controller selectors:@[@"tableView"]];
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r13, controller, @[@"tableView"]);
    if (!(r14 & 1)) goto label_0x09ee8c;
    r15 = [UITableView class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r15, controller, @[@"tableView"]);
    if (!(r16 & 1)) goto label_0x09ee8c;
    r17 = [resolveEditableChatItem nativeModel];
    r18 = [(id)r11 indexOfObjectIdenticalTo:r17];
    if (r18 != 9223372036854775807) goto label_0x09f018;
    r19 = [resolveEditableChatItem nativeModel];
    r20 = [TKKSRuntime safeStringFrom:r19 selectors:@[@"sessionId"]];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x09eff4;
    r22 = [(id)r11 count];
    if (0 >= r22) goto label_0x09efec;
    r23 = [(id)r11 objectAtIndexedSubscript:0];
    r24 = [TKKSRuntime safeStringFrom:r23 selectors:@[@"sessionId"]];
    r25 = [(id)r24 isEqualToString:r20];
    tmp26 = ((r25 != 0) ? ((9223372036854775807 != 9223372036854775807) ? 9223372036854775807 : 0) : 9223372036854775807);
    if ((((r25 != 0) ? (9223372036854775807 != 9223372036854775807) : 4) & 1)) goto label_0x09effc;
    goto label_0x09ef70;

label_0x09efec: ;
    goto label_0x09f000;

label_0x09eff4: ;
    goto label_0x09ee88;

label_0x09effc: ;
    if ((2 & 1)) goto label_0x09ee90;
    if (tmp26 == 9223372036854775807) goto label_0x09ee90;

label_0x09f018: ;
    r27 = [(id)r12 numberOfSections];
    if (!r27) goto label_0x09ee8c;
    r28 = [(id)r12 numberOfRowsInSection:0];
    if (tmp26 >= r28) goto label_0x09ee8c;
    r29 = [NSIndexPath indexPathForRow:tmp26 inSection:0];
    *indexPath = r29;
    r30 = [(id)r11 objectAtIndexedSubscript:tmp26];
    goto label_0x09ee90;

label_0x09ee7c: ;
label_0x09ee90: ;
label_0x09ee94: ;
label_0x09ee98: ;
label_0x09eeac: ;
label_0x09ef70: ;
label_0x09f000: ;
    return (id)DYVal();
}

// [0x09f068..0x09f178]
- (void)overlayDidLongPressChatItem:(id)overlayDidLongPressChatItem anchor:(id)anchor point:(CGPoint)point {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v30;
    r1 = [self chatListVC];
    r2 = [self resolveEditableChatItem:overlayDidLongPressChatItem controller:r1 indexPath:&local_0x8];
    r3 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"delegate"]];
    r4 = DY_SDK_CALL(NSSelectorFromString, @"cellLongPressPopupGestureDidTrigeredWithIndexPath:cell:point:chat:", v30, r1, @[@"delegate"]);
    if (!r2) goto label_0x09f150;
    r5 = anchor.window;
    if (!r5) goto label_0x09f14c;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTabBaseListComponent"), r1, @[@"delegate"]);
    if (!(r6 & 1)) goto label_0x09f14c;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, r1, @[@"delegate"]);
    if (!(r7 & 1)) goto label_0x09f150;
    r8 = objc_msgSend(r3, r4, 0);
    r9 = [TKKSRuntime log:@"[ChatActions] Passed conversation long press to native menu"];
    goto label_0x09f150;
    return;

label_0x09f14c: ;
label_0x09f150: ;
    return;
}

// [0x09f178..0x09f264]
- (id)nativeSwipeActionsForChatItem:(id)nativeSwipeActionsForChatItem indexPath:(id *)indexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v30;
    r1 = [self chatListVC];
    r2 = DY_SDK_CALL(NSSelectorFromString, @"tableView:editActionsForRowAtIndexPath:forOrientation:", v30, nativeSwipeActionsForChatItem, indexPath);
    r3 = [self resolveEditableChatItem:nativeSwipeActionsForChatItem controller:r1 indexPath:&local_0x8];
    if (!r3) goto label_0x09f24c;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r2, nativeSwipeActionsForChatItem, r1);
    if (!(r4 & 1)) goto label_0x09f250;
    r5 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tableView"]];
    r6 = objc_msgSend(r1, r2, r5);
    *indexPath = 0;
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, r5, 0);
    goto label_0x09f250;
    return NSArray0__struct;

label_0x09f24c: ;
label_0x09f250: ;
    return (id)DYVal();
}

// [0x09f264..0x09f2f4]
- (BOOL)invokeNativeSwipeAction:(id)invokeNativeSwipeAction indexPath:(id)indexPath {
    DYVal r1, r2, r3;
    if (!indexPath) goto label_0x09f2dc;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, invokeNativeSwipeAction, DY_SDK_CALL(NSClassFromString, @"AWEIMSwipeAction"), invokeNativeSwipeAction, indexPath);
    if (!(r1 & 1)) goto label_0x09f2dc;
    r2 = [TKKSRuntime safeObjectFrom:invokeNativeSwipeAction selectors:@[@"handler"]];
    if (!r2) goto label_0x09f2d4;
    return (r2[0x10])(r2, invokeNativeSwipeAction, indexPath, @[@"handler"]);
    r3 = [TKKSRuntime log:@"[ChatActions] Passed swipe action to native handler"];
    goto label_0x09f2e0;

label_0x09f2dc: ;
    return 0;

label_0x09f2d4: ;
label_0x09f2e0: ;
    return (BOOL)DYVal();
}

// [0x09f2f4..0x09f77c]
- (BOOL)performChatSwipeWithTitle:(id)title item:(id)item {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x38, local_0x60, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self nativeSwipeActionsForChatItem:item indexPath:(v29 - 0xf8)];
    r2 = hook_or_fn_0x0a5c78(r1, title, item, (v29 - 0xf8));
    if (!r2) goto label_0x09f3e8;
    r3 = [TKKSRuntime safeBoolFrom:r2 selectors:@[@"needReConfirm"] defaultValue:0];
    if (!(r3 & 1)) goto label_0x09f3f0;
    r4 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"reConfirmActions"]];
    r5 = [TKKSRuntime safeStringFrom:r2 selectors:@[@"reconfirmTitle"]];
    r6 = [self messageTabVC];
    if (!r6) goto label_0x09f404;
    goto label_0x09f418;

label_0x09f3e8: ;
    goto label_0x09f720;
    r7 = [self invokeNativeSwipeAction:r2 indexPath:r1];
    goto label_0x09f71c;

label_0x09f404: ;
    r8 = [self chatListVC];
    r9 = [(id)r8 viewIfLoaded];
    r10 = [(id)r9 window];
    if (!r10) goto label_0x09f70c;
    r11 = [(id)r8 presentedViewController];
    if ((r11 == 0)) goto label_0x09f478;
    goto label_0x09f710;

label_0x09f478: ;
    r12 = [(id)r5 length];
    r13 = [UIAlertController alertControllerWithTitle:((r12 == 0) ? title : r5) message:0 preferredStyle:1];
    r14 = [NSArray class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r14, ((r12 == 0) ? title : r5), 0);
    if (!(r15 & 1)) goto label_0x09f4d4;
    r16 = [(id)r4 count];
    goto label_0x09f4d8;

label_0x09f4d4: ;

label_0x09f4d8: ;
    *(v29 - 0x100) = /* weak */ self;
    if (!0) goto label_0x09f660;
    r17 = [(id)r4 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (!r17) goto label_0x09f630;

label_0x09f568: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09f578;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x09f578: ;
    r19 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"title"]];
    r20 = hook_or_fn_0x0a5c78(r4, r19, v8[0], @[@"title"]);
    if (((r20 == 0) & 1)) goto label_0x09f614;
    r21 = [UIAlertAction actionWithTitle:r19 style:2 handler:&local_0x60];
    r22 = [(id)r13 addAction:r21];
    if ((0 + 1) < r17) goto label_0x09f56c;
    r23 = [(id)r4 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (r23) goto label_0x09f568;
    r24 = [(id)r13 actions];
    r25 = [(id)r24 count];
    if (!((r25 == 0) & 1)) goto label_0x09f6b4;
    goto label_0x09f6ec;

label_0x09f660: ;
    r26 = [v8[0xf38] actionWithTitle:title style:2 handler:&local_0x38];
    r27 = [(id)r13 addAction:r26];

label_0x09f6b4: ;
    r28 = [v8[0xf38] actionWithTitle:@"取消" style:1 handler:0];
    r29 = [(id)r13 addAction:r28];
    r30 = [(id)r8 presentViewController:r13 animated:1 completion:0];

label_0x09f71c: ;

label_0x09f720: ;
    if ((*stack_chk_guard) != v8) goto label_0x09f74c;
    return 1;

label_0x09f74c: ;
    goto label_0x09f760;
    goto label_0x09f760;
    goto label_0x09f760;
    goto label_0x09f760;

label_0x09f760: ;
    goto label_0x09f778;
    r31 = __Unwind_Resume((v29 - 0x100));

label_0x09f3f0: ;
label_0x09f418: ;
label_0x09f56c: ;
label_0x09f614: ;
label_0x09f630: ;
label_0x09f6ec: ;
label_0x09f70c: ;
label_0x09f710: ;
label_0x09f778: ;
    return (BOOL)DYVal();
}

// [0x09f77c..0x09f9a4]
- (id)overlaySwipeActionsForChatItem:(id)overlaySwipeActionsForChatItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x18, local_0x50, local_0x90, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = [self nativeSwipeActionsForChatItem:overlaySwipeActionsForChatItem indexPath:&local_0x98];
    r2 = [NSMutableArray array];
    *&local_0x90 = /* weak */ self;
    r3 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (!r3) goto label_0x09f938;

label_0x09f808: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x09f818;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x09f818: ;
    r5 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"title"]];
    r6 = hook_or_fn_0x0a5c78(r1, r5, v8[0], @[@"title"]);
    if (!((r6 == v8[0]) & 1)) goto label_0x09f91c;
    r7 = [UIContextualAction contextualActionWithStyle:0 title:r5 handler:&local_0x18];
    r8 = [TKKSRuntime safeObjectFrom:v8[0] selectors:@[@"backgroundColor"]];
    r9 = [UIColor class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, v8[0], @[@"backgroundColor"]);
    if (!(r10 & 1)) goto label_0x09f8f4;
    r11 = [(id)r7 setBackgroundColor:r8];

label_0x09f8f4: ;
    r12 = [(id)r2 addObject:r7];
    if ((0 + 1) < r3) goto label_0x09f80c;
    r13 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (r13) goto label_0x09f808;
    if ((*stack_chk_guard) != &local_0x18) goto label_0x09f960;
    return r2;

label_0x09f960: ;
    goto label_0x09f990;
    goto label_0x09f990;
    goto label_0x09f994;
    goto label_0x09f990;
    goto label_0x09f994;

label_0x09f990: ;
    goto label_0x09f9a0;
    r14 = __Unwind_Resume(&local_0x90);

label_0x09f80c: ;
label_0x09f91c: ;
label_0x09f938: ;
label_0x09f994: ;
label_0x09f9a0: ;
    return (id)DYVal();
}

// [0x09f9a4..0x09fa24]
- (BOOL)openURLWithAWERouter:(id)aWERouter {
    DYVal r1, r2, r3, r4, r5;
    r1 = aWERouter.length;
    if (!r1) goto label_0x09fa10;
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x09fa14;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", aWERouter);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r2, aWERouter);
    if (!(r3 & 1)) goto label_0x09fa10;
    r4 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r2, aWERouter);
    r5 = [TKKSRuntime log:@"[AWERouter] transferToURLString:%@ -> %d"];
    goto label_0x09fa14;

label_0x09fa10: ;
    return 0;

label_0x09fa14: ;
    return (BOOL)DYVal();
}

// [0x09fa24..0x0a0314] // Keys: DYInsDisableReadReceipt
- (void)overlayDidSelectChatItem:(id)overlayDidSelectChatItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v8, w1;
    r1 = [self chatListVC];
    if (!r1) goto label_0x0a02e0;
    r2 = [overlayDidSelectChatItem nativeModel];
    if (!r2) goto label_0x09fa74;
    goto label_0x09fb78;

label_0x09fa74: ;
    r3 = [overlayDidSelectChatItem identifier];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x09fb78;
    r5 = [self overlayView];
    r6 = [(id)r5 store];
    r7 = [(id)r6 allItems];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r8) goto label_0x09fb60;

label_0x09fae0: ;
    if ((*v8) == (*v8)) goto label_0x09faf0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x09faf0: ;
    r10 = [v8[0] nativeModel];
    if (!r10) goto label_0x09fb48;
    r11 = [v8[0] identifier];
    r12 = [overlayDidSelectChatItem identifier];
    r13 = [(id)r11 isEqualToString:r12];
    if (r13) goto label_0x09fb68;
    if ((0 + 1) < r8) goto label_0x09fae4;
    r14 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r14) goto label_0x09fae0;

label_0x09fb60: ;
    goto label_0x09fb70;

label_0x09fb78: ;
    r15 = [overlayDidSelectChatItem nativeModel];
    if (!r15) goto label_0x09fc20;

label_0x09fb98: ;
    r16 = [overlayDidSelectChatItem nativeModel];
    if ((r16 == 0)) goto label_0x09fcec;
    r17 = [overlayDidSelectChatItem unreadCount];
    if (r17 > 0) goto label_0x09fbcc;
    r18 = [overlayDidSelectChatItem hasUnreadDot];
    if (!r18) goto label_0x09fd48;
    r19 = NSUserDefaults.standardUserDefaults;
    r20 = [(id)r19 boolForKey:@"DYInsDisableReadReceipt"];
    if ((r20 & 1)) goto label_0x09fd48;
    r21 = [overlayDidSelectChatItem identifier];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x09fd20;
    r23 = [overlayDidSelectChatItem identifier];
    goto label_0x09fd30;

label_0x09fc20: ;
    r24 = [overlayDidSelectChatItem identifier];
    r25 = [(id)r24 length];
    if (((r25 == 0) & 1)) goto label_0x09fb98;
    r26 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"chatList"]];
    r27 = [NSArray class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27, r1, @[@"chatList"]);
    if (!(r28 & 1)) goto label_0x09fb94;
    r29 = [(id)r26 count];
    if (0 >= r29) goto label_0x09ffb8;
    r30 = [(id)r26 objectAtIndexedSubscript:0];
    r31 = [TKKSRuntime safeStringFrom:r30 selectors:@[@"sessionId", @"trackSameChatIdentifier", @"groupID"]];
    r32 = [overlayDidSelectChatItem identifier];
    r33 = [(id)r31 isEqualToString:r32];
    if (r33) goto label_0x09ff78;
    goto label_0x09fc88;
    r34 = [overlayDidSelectChatItem title];
    r35 = [TKKSRuntime log:@"[TapChat] Snapshot item pending native sync: %@"];
    r36 = [(id)r34 scheduleSyncChatListFromVC:@"[TapChat] Snapshot item pending native sync: %@"];
    goto label_0x0a02e0;

label_0x09fd20: ;
    r37 = [overlayDidSelectChatItem nativeModel];

label_0x09fd30: ;
    r38 = [self recordDisplayedConversation:v0];
    r39 = [self recordReadMarkerForItem:overlayDidSelectChatItem];
    r40 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tableView"]];
    r41 = DY_SDK_CALL(NSSelectorFromString, @"adapter_tableView:didSelectRowAtIndexPath:isFromAvatar:", r1, @[@"tableView"]);
    r42 = DY_SDK_CALL(NSSelectorFromString, @"indexPathForTargetConversationID:", r1, @[@"tableView"]);
    r43 = [overlayDidSelectChatItem identifier];
    r44 = [(id)r43 length];
    if (!r44) goto label_0x09fdfc;
    r45 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r42, r1, @[@"tableView"]);
    if (!(r45 & 1)) goto label_0x09fe0c;
    r46 = [overlayDidSelectChatItem identifier];
    r47 = objc_msgSend(r1, r42, r46);
    r48 = [NSIndexPath class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r48, r46, @[@"tableView"]);
    if (!(r49 & 1)) goto label_0x09fdfc;
    goto label_0x09fe00;

label_0x09fdfc: ;
    if (!0) goto label_0x09fe14;
    goto label_0x0a0070;

label_0x09fe0c: ;
    if (0) goto label_0x0a0070;

label_0x09fe14: ;
    if (!r40) goto label_0x0a0070;
    r50 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"chatList"]];
    r51 = [NSArray class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r51, r1, @[@"chatList"]);
    if (!(r52 & 1)) goto label_0x09fe54;
    r53 = [(id)r50 count];
    if (r53) goto label_0x09fe9c;
    r54 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"chatListDataController", @"viewModel"]];
    r55 = [TKKSRuntime safeObjectFrom:r54 selectors:@[@"chatArray", @"chatList"]];

label_0x09fe9c: ;
    r56 = [NSArray class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r55, r56);
    if (!(r57 & 1)) goto label_0x09ff70;
    r58 = [overlayDidSelectChatItem nativeModel];
    r59 = [(id)r55 indexOfObject:r58];
    if (r59 != 9223372036854775807) goto label_0x09ffc8;
    r60 = [overlayDidSelectChatItem identifier];
    r61 = [(id)r60 length];
    if (((r61 == 0) & 1)) goto label_0x0a0048;
    r62 = [(id)r55 count];
    if (0 >= r62) goto label_0x0a0048;
    r63 = [(id)r55 objectAtIndexedSubscript:0];
    r64 = [TKKSRuntime safeStringFrom:r63 selectors:@[@"sessionId", @"trackSameChatIdentifier", @"groupID"]];
    r65 = [overlayDidSelectChatItem identifier];
    r66 = [(id)r64 isEqualToString:r65];
    if ((r66 & 1)) goto label_0x09ffc0;
    goto label_0x09ff08;

label_0x09ff70: ;
    goto label_0x0a006c;
    r67 = [(id)r40 objectAtIndexedSubscript:r65];
    r68 = [overlayDidSelectChatItem setNativeModel:r67];
    r69 = [NSIndexPath indexPathForRow:r65 inSection:0];
    r70 = [overlayDidSelectChatItem setNativeIndexPath:r69];
    goto label_0x09fb94;
    if (0 == 9223372036854775807) goto label_0x0a0048;

label_0x09ffc8: ;
    r71 = [(id)r40 numberOfSections];

label_0x09ffd8: ;
    if ((r61 == 0) == 0) goto label_0x0a0000;
    r72 = [(id)r40 numberOfRowsInSection:0];
    r73 = [(id)r67 count];
    if (r72 == r73) goto label_0x0a0050;
    goto label_0x09ffd8;

label_0x0a0000: ;

label_0x0a000c: ;
    if ((r61 == 0) == 0) goto label_0x0a0040;
    r74 = [(id)r40 numberOfRowsInSection:0];
    goto label_0x0a000c;
    if (((r74 != -1) ? 0 : 9223372036854775807) != 9223372036854775807) goto label_0x0a0050;

label_0x0a0048: ;
    goto label_0x0a0068;
    r75 = [NSIndexPath indexPathForRow:0 inSection:((r74 != -1) ? 0 : 9223372036854775807)];

label_0x0a0070: ;
    if (!r40) goto label_0x0a0174;
    if (!r75) goto label_0x0a0174;
    r76 = [(id)r75 section];
    r77 = [(id)r40 numberOfSections];
    if (r76 >= r77) goto label_0x0a0174;
    r78 = [(id)r75 row];
    r79 = [(id)r75 section];
    r80 = [(id)r40 numberOfRowsInSection:r79];
    if (r78 >= r80) goto label_0x0a0174;
    r81 = [(id)r40 scrollToRowAtIndexPath:r75 atScrollPosition:2 animated:0];
    r82 = [(id)r40 layoutIfNeeded];

label_0x0a00b8: ;
    r83 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(tableView:didSelectRowAtIndexPath:));
    if (!(r83 & 1)) goto label_0x0a0118;
    r84 = [(id)r1 tableView:r40 didSelectRowAtIndexPath:r75];
    r85 = [(id)r75 section];
    r86 = [(id)r75 row];
    r87 = [overlayDidSelectChatItem title];
    r88 = [TKKSRuntime log:@"[TapChat] Opened via didSelectRow (%ld,%ld) for %@"];
    goto label_0x0a02d4;

label_0x0a0118: ;
    r89 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r41);
    if (!(r89 & 1)) goto label_0x0a0174;
    r90 = objc_msgSend(r1, r41, r40);
    r91 = [(id)r75 section];
    r92 = [(id)r75 row];
    r93 = [overlayDidSelectChatItem title];
    r94 = [TKKSRuntime log:@"[TapChat] Opened via adapter_tableView (%ld,%ld) for %@"];
    goto label_0x0a02d4;
    r95 = [overlayDidSelectChatItem nativeModel];
    r96 = [TKKSRuntime safeStringFrom:r95 selectors:@[@"schemaURL"]];
    r97 = [(id)r96 length];
    if (!r97) goto label_0x0a01c0;
    r98 = [self openURLWithAWERouter:r96];
    if ((r98 & 1)) goto label_0x0a02d4;

label_0x0a01c0: ;
    r99 = [overlayDidSelectChatItem identifier];
    r100 = [(id)r99 length];
    if (((r100 == 0) & 1)) goto label_0x0a028c;
    r101 = [overlayDidSelectChatItem identifier];
    r102 = [NSCharacterSet URLQueryAllowedCharacterSet];
    r103 = [(id)r101 stringByAddingPercentEncodingWithAllowedCharacters:r102];
    if (r103) goto label_0x0a0244;
    r104 = [overlayDidSelectChatItem identifier];

label_0x0a0244: ;
    r105 = [NSString stringWithFormat:@"aweme://im/chat?conversation_id=%@"];
    if (!(r103 == 0)) goto label_0x0a0274;

label_0x0a0274: ;
    r106 = [self openURLWithAWERouter:r105];
    if ((r106 & 1)) goto label_0x0a02d4;

label_0x0a028c: ;
    r107 = [overlayDidSelectChatItem title];
    r108 = [overlayDidSelectChatItem identifier];
    r109 = [TKKSRuntime log:@"[TapChat] Failed to open %@ (id=%@, resolvedIP=%@)"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0a02f8;
    return;

label_0x0a02f8: ;
    if (w1 != 1) goto label_0x0a0310;
    r110 = DY_SDK_CALL(objc_begin_catch);
    r111 = DY_SDK_CALL(objc_end_catch, r110);
    goto label_0x0a00b8;

label_0x0a0310: ;
    r112 = __Unwind_Resume();

label_0x09fae4: ;
label_0x09fb48: ;
label_0x09fb68: ;
label_0x09fb70: ;
label_0x09fb94: ;
label_0x09fbcc: ;
label_0x09fc88: ;
label_0x09fcec: ;
label_0x09fd48: ;
label_0x09fe00: ;
label_0x09fe54: ;
label_0x09ff08: ;
label_0x09ff78: ;
label_0x09ffb8: ;
label_0x09ffc0: ;
label_0x0a0040: ;
label_0x0a0050: ;
label_0x0a0068: ;
label_0x0a006c: ;
label_0x0a0174: ;
label_0x0a02d4: ;
label_0x0a02e0: ;
    return;
}

// [0x0a0314..0x0a04d4]
- (void)overlayDidSelectSkylightAvatar:(id)overlayDidSelectSkylightAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = [overlayDidSelectSkylightAvatar displayName];
    r2 = [TKKSRuntime log:@"[TapAvatar] Tapped wave friend: %@"];
    r3 = [overlayDidSelectSkylightAvatar nativeModel];
    r4 = [TKKSChatItem class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"[TapAvatar] Tapped wave friend: %@");
    r6 = [overlayDidSelectSkylightAvatar nativeModel];
    if (!(r5 & 1)) goto label_0x0a03a4;
    goto label_0x0a04b4;

label_0x0a03a4: ;
    if (!r6) goto label_0x0a03dc;
    r7 = [overlayDidSelectSkylightAvatar nativeModel];
    r8 = [TKKSRuntime safePerformVoid:r7 selectorName:@"invokeSelectAction"];
    if ((r8 & 1)) goto label_0x0a04bc;
    r9 = [self overlayView];
    r10 = [(id)r9 store];
    r11 = [(id)r10 allItems];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r12) goto label_0x0a04b8;

label_0x0a042c: ;
    if ((*v8) == (*v8)) goto label_0x0a043c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [overlayDidSelectSkylightAvatar displayName];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x0a0494;
    r16 = [(*v8)[0] title];
    r17 = [overlayDidSelectSkylightAvatar displayName];
    r18 = [(id)r16 isEqualToString:r17];
    if (r18) goto label_0x0a04b0;
    goto label_0x0a0498;
    if ((0 + 1) < r12) goto label_0x0a0430;
    r19 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r19) goto label_0x0a042c;
    goto label_0x0a04b8;

label_0x0a04b4: ;
    r20 = [(id)v0 overlayDidSelectChatItem:v2];
    if ((*stack_chk_guard) != v8) goto label_0x0a04d0;
    return;

label_0x0a04d0: ;

label_0x0a03dc: ;
label_0x0a0430: ;
label_0x0a043c: ;
label_0x0a0494: ;
label_0x0a0498: ;
label_0x0a04b0: ;
label_0x0a04b8: ;
label_0x0a04bc: ;
    return;
}

// [0x0a04d4..0x0a08d4]
- (id)nativeSkylightIndexPathForItem:(id)nativeSkylightIndexPathForItem collectionView:(id *)collectionView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal w1;
    r1 = [self resolveSkylightCollectionView];
    if (!collectionView) goto label_0x0a0510;
    *collectionView = r1;

label_0x0a0510: ;
    if (!r1) goto label_0x0a05f0;
    r2 = [self resolveSkylightDataSourceForCollectionView:r1];
    r3 = DY_SDK_CALL(NSSelectorFromString, @"indexPathForItemIdentifier:", r1);
    r4 = DY_SDK_CALL(NSSelectorFromString, @"itemIdentifierForIndexPath:", r1);
    r5 = [nativeSkylightIndexPathForItem nativeCellVM];
    if (!r5) goto label_0x0a08b4;
    r6 = [nativeSkylightIndexPathForItem nativeModel];
    if (!r6) goto label_0x0a08b4;
    r7 = [nativeSkylightIndexPathForItem isSystemShortcut];
    if ((r7 & 1)) goto label_0x0a0574;
    r8 = hook_or_fn_0x0a4e78(nativeSkylightIndexPathForItem, r1);
    if (!r8) goto label_0x0a08b4;

label_0x0a0574: ;
    r9 = [nativeSkylightIndexPathForItem nativeIndexPath];
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3);
    if (!(r10 & 1)) goto label_0x0a05f8;
    r11 = [nativeSkylightIndexPathForItem nativeCellVM];
    r12 = objc_msgSend(r2, r3, r11);
    r13 = [NSIndexPath class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, r11);
    if (!(r14 & 1)) goto label_0x0a0600;
    r15 = [(id)r12 length];
    if (r15 != 2) goto label_0x0a0600;
    goto label_0x0a0604;

label_0x0a05f0: ;
    goto label_0x0a08bc;

label_0x0a05f8: ;
    goto label_0x0a0608;

label_0x0a0600: ;

label_0x0a0608: ;
    r16 = [NSIndexPath class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r16);
    if (!(r17 & 1)) goto label_0x0a087c;
    r18 = [(id)r12 length];
    if (r18 != 2) goto label_0x0a087c;
    r19 = [(id)r12 section];
    if (((r19 >> 63) & 1)) goto label_0x0a087c;
    r20 = [(id)r12 section];
    r21 = [(id)r1 numberOfSections];
    if (r20 >= r21) goto label_0x0a087c;
    r22 = [(id)r12 item];
    if (((r22 >> 63) & 1)) goto label_0x0a087c;
    r23 = [(id)r12 item];
    r24 = [(id)r12 section];
    r25 = [(id)r1 numberOfItemsInSection:r24];
    if (r23 >= r25) goto label_0x0a087c;
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, 0, r24);
    if (!(r26 & 1)) goto label_0x0a06c4;
    r27 = objc_msgSend(r2, 0, r12);
    r28 = [nativeSkylightIndexPathForItem nativeCellVM];
    r29 = [nativeSkylightIndexPathForItem nativeModel];
    r30 = hook_or_fn_0x0a58d0(r27, r28, r29);
    if ((r30 & 1)) goto label_0x0a0864;
    goto label_0x0a087c;

label_0x0a06c4: ;
    if (!r30) goto label_0x0a06d8;
    r31 = DY_SDK_CALL(NSSelectorFromString, @"snapshot");
    r32 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r31);
    if (!(r32 & 1)) goto label_0x0a0864;

label_0x0a06d8: ;
    r33 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"snapshot"]];
    r34 = [TKKSRuntime safeObjectFrom:r33 selectors:@[@"sectionIdentifiers"]];
    r35 = DY_SDK_CALL(NSSelectorFromString, @"itemIdentifiersInSectionWithIdentifier:", r33, @[@"sectionIdentifiers"]);
    r36 = [NSArray class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r36, r33, @[@"sectionIdentifiers"]);
    if (!(r37 & 1)) goto label_0x0a0810;
    r38 = DY_SDK_CALL(objc_opt_respondsToSelector, r33, r35, r33, @[@"sectionIdentifiers"]);
    if (!(r38 & 1)) goto label_0x0a0810;
    r39 = [(id)r12 section];
    r40 = [(id)r34 count];
    if (r39 >= r40) goto label_0x0a0874;
    r41 = [(id)r12 section];
    r42 = [(id)r34 objectAtIndexedSubscript:r41];
    r43 = objc_msgSend(r33, r35, r42);
    r44 = [NSArray class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r43, r44, r42, @[@"sectionIdentifiers"]);
    if (!(r45 & 1)) goto label_0x0a0870;
    r46 = [(id)r12 item];
    r47 = [(id)r43 count];
    if (r46 >= r47) goto label_0x0a0870;
    r48 = [(id)r12 item];
    r49 = [(id)r43 objectAtIndexedSubscript:r48];
    r50 = [nativeSkylightIndexPathForItem nativeCellVM];
    r51 = [nativeSkylightIndexPathForItem nativeModel];
    r52 = hook_or_fn_0x0a58d0(r49, r50, r51, @[@"sectionIdentifiers"]);
    if ((r52 & 1)) goto label_0x0a085c;
    goto label_0x0a0874;

label_0x0a0810: ;
    if ((r51 & 1)) goto label_0x0a085c;
    r53 = [(id)r1 cellForItemAtIndexPath:r12];
    r54 = [nativeSkylightIndexPathForItem nativeCellVM];
    r55 = [nativeSkylightIndexPathForItem nativeModel];
    r56 = hook_or_fn_0x0a575c(r53, r54, r55);
    if (!r56) goto label_0x0a0874;
    goto label_0x0a0880;

label_0x0a087c: ;
    goto label_0x0a08b8;
    goto label_0x0a08a4;
    goto label_0x0a08a4;
    goto label_0x0a08a4;
    goto label_0x0a08a4;
    goto label_0x0a08a4;
    goto label_0x0a08a4;
    goto label_0x0a08a4;

label_0x0a08a4: ;
    if (w1 != 1) goto label_0x0a08d0;
    r57 = DY_SDK_CALL(objc_begin_catch);
    r58 = DY_SDK_CALL(objc_end_catch, r57);

label_0x0a08b4: ;
    return 0;

label_0x0a08d0: ;
    r59 = __Unwind_Resume();

label_0x0a0604: ;
label_0x0a085c: ;
label_0x0a0864: ;
label_0x0a0870: ;
label_0x0a0874: ;
label_0x0a0880: ;
label_0x0a08b8: ;
label_0x0a08bc: ;
    return (id)DYVal();
}

// [0x0a08d4..0x0a0b84]
- (id)tkks_currentOpenSignature {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSMutableString string];
    r2 = [self messageTabVC];
    r3 = [(id)r2 navigationController];
    if (!r3) goto label_0x0a0938;
    goto label_0x0a095c;

label_0x0a0938: ;
    r4 = [self chatListVC];
    r5 = [(id)r4 navigationController];
    r6 = [(id)r5 viewControllers];
    r7 = [(id)r6 count];
    r8 = [(id)r1 appendFormat:@"nav=%lu|"];
    r9 = UIApplication.sharedApplication;
    r10 = [(id)r9 connectedScenes];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x0a0b64;

label_0x0a09e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a09f8;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x0a09f8: ;
    r13 = [UIWindowScene class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x0a0b4c;
    r15 = [v8[0] windows];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r16) goto label_0x0a0b3c;

label_0x0a0a3c: ;
    if ((*v8) == (*v8)) goto label_0x0a0a4c;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x0a0a4c: ;
    r18 = [v8[0] rootViewController];
    if (!r18) goto label_0x0a0a84;
    r19 = [(id)r18 class];
    r20 = DY_SDK_CALL(NSStringFromClass, r19);
    goto label_0x0a0a8c;

label_0x0a0a84: ;
    r21 = [v8[0] isHidden];
    r22 = [(id)r1 appendFormat:@"%@:%d"];
    if (!r18) goto label_0x0a0aac;

label_0x0a0aac: ;
    r23 = [(id)r18 presentedViewController];
    if (!r23) goto label_0x0a0b0c;

label_0x0a0ac4: ;
    if (0 hi 5) goto label_0x0a0b0c;
    r24 = [(id)r23 class];
    r25 = DY_SDK_CALL(NSStringFromClass, r24);
    r26 = [(id)r1 appendFormat:@">%@"];
    r27 = [(id)r23 presentedViewController];
    if (r27) goto label_0x0a0ac4;

label_0x0a0b0c: ;
    r28 = [(id)r1 appendString:@"|"];
    if ((0 + 1) < r16) goto label_0x0a0a40;
    r29 = [(id)r15 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r29) goto label_0x0a0a3c;
    if ((0 + 1) < (*v8)) goto label_0x0a09ec;
    r30 = [(id)r10 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r30) goto label_0x0a09e4;
    if ((*stack_chk_guard) != v8) goto label_0x0a0b80;
    return r1;

label_0x0a0b80: ;

label_0x0a095c: ;
label_0x0a09ec: ;
label_0x0a0a40: ;
label_0x0a0a8c: ;
label_0x0a0b3c: ;
label_0x0a0b4c: ;
label_0x0a0b64: ;
    return (id)DYVal();
}

// [0x0a0b84..0x0a0ca4]
- (BOOL)dailyStoryStillMatches:(id)dailyStoryStillMatches {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = hook_or_fn_0x0a4e78(dailyStoryStillMatches, dailyStoryStillMatches);
    if (!r1) goto label_0x0a0c78;
    r2 = [TKKSSkylightAvatarItem new];
    r3 = [dailyStoryStillMatches uid];
    r4 = [(id)r2 setUid:r3];
    r5 = [dailyStoryStillMatches secUid];
    r6 = [(id)r2 setSecUid:r5];
    r7 = [dailyStoryStillMatches nativeModel];
    r8 = [(id)r2 setNativeModel:r7];
    r9 = [dailyStoryStillMatches nativeCellVM];
    r10 = [(id)r2 setNativeCellVM:r9];
    r11 = [self readStoryStateForItem:r2];
    r12 = [(id)r2 hasStory];
    if (!r12) goto label_0x0a0c80;
    r13 = [dailyStoryStillMatches storyID];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x0a0c88;
    r15 = [(id)r2 storyID];
    r16 = [dailyStoryStillMatches storyID];
    r17 = [(id)r15 isEqualToString:r16];
    goto label_0x0a0c8c;

label_0x0a0c78: ;
    goto label_0x0a0c94;

label_0x0a0c80: ;
    goto label_0x0a0c90;

label_0x0a0c88: ;
    return 1;

label_0x0a0c8c: ;
label_0x0a0c90: ;
label_0x0a0c94: ;
    return (BOOL)DYVal();
}

// [0x0a0ca4..0x0a1674]
- (BOOL)tkks_selectNativeSkylightItem:(id)tkks_selectNativeSkylightItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114;
    DYVal local_0x70, local_0x78;
    DYVal v20, v29, v8, w1;
    r1 = [self nativeSkylightIndexPathForItem:tkks_selectNativeSkylightItem collectionView:(v29 - 0x60)];
    if (!v20) goto label_0x0a0e70;
    if (!r1) goto label_0x0a0e70;
    r2 = [(id)r1 section];
    if (((r2 >> 63) & 1)) goto label_0x0a0e70;
    r3 = [(id)r1 item];
    if (((r3 >> 63) & 1)) goto label_0x0a0e70;
    r4 = [(id)r1 section];
    r5 = [(id)v20 numberOfSections];
    if (r4 >= r5) goto label_0x0a0ed4;
    r6 = [(id)r1 item];
    r7 = [(id)r1 section];
    r8 = [(id)v20 numberOfItemsInSection:r7];
    if (r6 >= r8) goto label_0x0a0ed4;
    r9 = [NSMutableArray array];
    r10 = [NSMutableArray array];
    r11 = [NSMutableArray array];
    if (!v20) goto label_0x0a0f04;

label_0x0a0d80: ;
    if (0 hi 3) goto label_0x0a0f04;
    r12 = [self messageTabVC];
    r13 = [(id)r12 view];
    if (v20 == r13) goto label_0x0a0efc;
    r14 = [self chatListVC];
    r15 = [(id)r14 view];
    if (v20 == r15) goto label_0x0a0f04;
    r16 = [(id)r9 addObject:v20];
    r17 = [(id)v20 isHidden];
    r18 = [NSNumber numberWithBool:r17];
    r19 = [(id)r10 addObject:r18];
    r20 = [(id)v20 isUserInteractionEnabled];
    r21 = [NSNumber numberWithBool:r20];
    r22 = [(id)r11 addObject:r21];
    r23 = [(id)v20 setHidden:0];
    r24 = [(id)v20 setUserInteractionEnabled:1];
    r25 = [(id)v20 superview];
    if (!r25) goto label_0x0a0f04;
    goto label_0x0a0d80;
    r26 = [tkks_selectNativeSkylightItem dailyCardOrigin];
    if (!r26) goto label_0x0a0ed4;
    r27 = [tkks_selectNativeSkylightItem nativeIndexPath];
    if (r27) goto label_0x0a0ed0;
    r28 = [tkks_selectNativeSkylightItem isSystemShortcut];
    if ((r28 & 1)) goto label_0x0a0ed0;
    r29 = [tkks_selectNativeSkylightItem isLive];
    if ((r29 & 1)) goto label_0x0a0ed0;
    r30 = hook_or_fn_0x0a4e78(tkks_selectNativeSkylightItem, 1);
    if (!r30) goto label_0x0a0ed0;
    r31 = [tkks_selectNativeSkylightItem hasStory];
    if (!(r31 & 1)) goto label_0x0a0ebc;
    r32 = [(id)r15 dailyStoryStillMatches:tkks_selectNativeSkylightItem];
    if (!r32) goto label_0x0a0ed4;

label_0x0a0ebc: ;
    r33 = hook_or_fn_0x0a50e8(0, tkks_selectNativeSkylightItem);
    goto label_0x0a0ed8;

label_0x0a0ed4: ;
    return 0;
    r34 = [(id)v20 cellForItemAtIndexPath:r1];
    if (r34) goto label_0x0a0fa8;
    r35 = [self isNativeSkylightScrolling];
    if (!(r35 & 1)) goto label_0x0a0f80;
    goto label_0x0a0fa8;
    r36 = [(id)v20 scrollToItemAtIndexPath:r1 atScrollPosition:16 animated:0];
    r37 = [(id)v20 layoutIfNeeded];
    r38 = [(id)v20 cellForItemAtIndexPath:r1];

label_0x0a0fa8: ;
    r39 = [self nativeSkylightIndexPathForItem:tkks_selectNativeSkylightItem collectionView:&local_0x70];
    if (0 != v20) goto label_0x0a153c;
    r40 = [(id)r1 isEqual:r39];
    if (!r40) goto label_0x0a153c;
    r41 = [(id)v20 cellForItemAtIndexPath:r39];
    if (!r41) goto label_0x0a1080;
    r42 = [(id)v20 indexPathForCell:r41];
    r43 = [(id)r42 isEqual:r39];
    if (!r43) goto label_0x0a108c;
    r44 = hook_or_fn_0x0a56dc(r41, r39, &local_0x70);
    if (!r44) goto label_0x0a1094;
    r45 = [tkks_selectNativeSkylightItem nativeCellVM];
    r46 = [tkks_selectNativeSkylightItem nativeModel];
    r47 = hook_or_fn_0x0a575c(r41, r45, r46, &local_0x70);
    goto label_0x0a1098;

label_0x0a1080: ;
    goto label_0x0a10a0;

label_0x0a108c: ;
    goto label_0x0a109c;

label_0x0a1094: ;

label_0x0a10a0: ;
    r48 = [(id)r47 contentView];
    r49 = hook_or_fn_0x0a57a8(r48, 6);
    if (!r49) goto label_0x0a10d8;
    r50 = [tkks_selectNativeSkylightItem isLive];
    if ((r50 & 1)) goto label_0x0a10d8;
    r51 = [tkks_selectNativeSkylightItem hasStory];
    r52 = [tkks_selectNativeSkylightItem isLive];
    if ((r52 & 1)) goto label_0x0a10ec;
    r53 = [tkks_selectNativeSkylightItem isSystemShortcut];
    if (!(v8 & 1)) goto label_0x0a1150;

label_0x0a10ec: ;
    if (!(1 & 1)) goto label_0x0a153c;

label_0x0a10f0: ;
    r54 = [(id)v20 delegate];
    r55 = DY_SDK_CALL(objc_opt_respondsToSelector, r54, @selector(collectionView:didSelectItemAtIndexPath:));
    if ((r55 & 1)) goto label_0x0a112c;
    r56 = [self skylightViewComponent];

label_0x0a112c: ;
    r57 = DY_SDK_CALL(objc_opt_respondsToSelector, r56, @selector(collectionView:didSelectItemAtIndexPath:));
    if (!(r57 & 1)) goto label_0x0a1148;
    r58 = [(id)r56 collectionView:v20 didSelectItemAtIndexPath:r1];
    goto label_0x0a1540;
    r59 = [tkks_selectNativeSkylightItem hasStory];
    if (!r59) goto label_0x0a116c;
    r60 = [(id)r56 dailyStoryStillMatches:tkks_selectNativeSkylightItem];
    if ((v8 & 1)) goto label_0x0a1170;
    goto label_0x0a153c;

label_0x0a116c: ;
    if (!1) goto label_0x0a153c;
    r61 = [tkks_selectNativeSkylightItem hasStory];
    if ((r61 & 1)) goto label_0x0a1180;
    r62 = [tkks_selectNativeSkylightItem dailyCardOrigin];
    if (!r62) goto label_0x0a129c;

label_0x0a1180: ;
    r63 = hook_or_fn_0x0a56dc(r47);
    if (!r63) goto label_0x0a1294;
    r64 = [tkks_selectNativeSkylightItem storyID];
    r65 = [(id)r64 length];
    if (!r65) goto label_0x0a1294;
    r66 = [TKKSSkylightAvatarItem new];
    r67 = [tkks_selectNativeSkylightItem uid];
    r68 = [(id)r66 setUid:r67];
    r69 = [tkks_selectNativeSkylightItem secUid];
    r70 = [(id)r66 setSecUid:r69];
    r71 = [TKKSRuntime safeObjectFrom:r63 selectors:@[@"model"]];
    r72 = [(id)r66 setNativeModel:((r71 == 0) ? r63 : r71)];
    r73 = [(id)r66 setNativeCellVM:r63];
    r74 = [(id)r56 readStoryStateForItem:r66];
    r75 = [(id)r66 storyID];
    r76 = [(id)r75 length];
    if (!r76) goto label_0x0a12a8;
    r77 = [(id)r66 storyID];
    r78 = [tkks_selectNativeSkylightItem storyID];
    r79 = [(id)r77 isEqualToString:r78];
    goto label_0x0a12ac;
    goto label_0x0a12b4;

label_0x0a129c: ;
    goto label_0x0a1524;

label_0x0a12b4: ;
    r80 = [tkks_selectNativeSkylightItem nativeModel];
    r81 = [TKKSRuntime safeObjectFrom:r80 selectors:@[@"momentColorRingInfo"]];
    if (!r81) goto label_0x0a1380;
    r82 = hook_or_fn_0x0a4708(r81, @[@"uid", @"userID", @"userId", @"authorUID", @"authorUid"], r80, @[@"momentColorRingInfo"]);
    r83 = hook_or_fn_0x0a4708(r81, @[@"secUid", @"secUserID"], r80, @[@"momentColorRingInfo"]);
    r84 = [(id)r82 length];
    if (!r84) goto label_0x0a1394;
    r85 = [tkks_selectNativeSkylightItem uid];
    r86 = [(id)r85 length];
    if (!r86) goto label_0x0a139c;
    r87 = [tkks_selectNativeSkylightItem uid];
    r88 = [(id)r82 isEqualToString:r87];
    if (!(r88 & 1)) goto label_0x0a13fc;
    goto label_0x0a13a0;

label_0x0a1380: ;
    if ((1 & 1)) goto label_0x0a1480;

label_0x0a1388: ;
    goto label_0x0a151c;

label_0x0a1394: ;
    goto label_0x0a13a0;

label_0x0a139c: ;
    r89 = [(id)r83 length];
    if (!r89) goto label_0x0a13ec;
    r90 = [tkks_selectNativeSkylightItem secUid];
    r91 = [(id)r90 length];
    if (!r91) goto label_0x0a1408;
    r92 = [tkks_selectNativeSkylightItem secUid];
    r93 = [(id)r83 isEqualToString:r92];
    goto label_0x0a1410;

label_0x0a13ec: ;
    if (0) goto label_0x0a1418;
    goto label_0x0a141c;
    goto label_0x0a1424;

label_0x0a1410: ;
    if (!(0 & 1)) goto label_0x0a141c;

label_0x0a141c: ;
    if (!r84) goto label_0x0a1428;
    r94 = [tkks_selectNativeSkylightItem dailyCardOrigin];
    if ((r94 & 1)) goto label_0x0a1460;
    r95 = hook_or_fn_0x0a4654(r81, 0);
    if (!r95) goto label_0x0a1498;
    r96 = hook_or_fn_0x0a48b4(r81, tkks_selectNativeSkylightItem);
    if (!(r96 & 1)) goto label_0x0a1498;

label_0x0a1460: ;
    if (!(1 & 1)) goto label_0x0a1388;
    r97 = [tkks_selectNativeSkylightItem dailyCardOrigin];
    if (!r97) goto label_0x0a14b0;
    r98 = hook_or_fn_0x0a50e8(r47, tkks_selectNativeSkylightItem);
    goto label_0x0a14b4;
    goto label_0x0a151c;

label_0x0a14b0: ;

label_0x0a14b4: ;
    if (!r47) goto label_0x0a151c;
    if ((0 & 1)) goto label_0x0a151c;
    r99 = [tkks_selectNativeSkylightItem hasStory];
    if (!r99) goto label_0x0a1514;
    r100 = [(id)r56 nativeSkylightView];
    r101 = [TKKSRuntime safeObjectFrom:r100 selectors:@[@"skylightInterface"]];
    if (!r101) goto label_0x0a1568;
    goto label_0x0a157c;

label_0x0a1514: ;

label_0x0a1524: ;
    if ((0 & 1)) goto label_0x0a1540;
    if ((0 & 1)) goto label_0x0a1540;
    r102 = [tkks_selectNativeSkylightItem dailyCardOrigin];
    if ((r102 & 1)) goto label_0x0a10f0;
    r103 = [tkks_selectNativeSkylightItem hasStory];
    if (!(r103 & 1)) goto label_0x0a10f0;

label_0x0a153c: ;
    if (!(0 & 1)) goto label_0x0a163c;
    r104 = DY_SDK_CALL(dispatch_time, 0, 0x1dcd6500);
    r105 = DY_SDK_CALL(dispatch_after, r104, dispatch_main_q, &local_0x78);
    goto label_0x0a1648;

label_0x0a1568: ;
    r106 = [self skylightViewComponent];
    r107 = hook_or_fn_0x0a4acc(r106, @"handleStory25ColorRingSelecteCollectionViewCell:", r47);
    if (!(r107 & 1)) goto label_0x0a15ac;
    goto label_0x0a14a4;
    r108 = [tkks_selectNativeSkylightItem dailyCardOrigin];
    if (!(r108 & 1)) goto label_0x0a15c4;
    goto label_0x0a14a4;

label_0x0a15c4: ;
    r109 = hook_or_fn_0x0a4acc(r47, @"didTapAvatar", 0);
    goto label_0x0a14a4;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    goto label_0x0a162c;
    if (@"didTapAvatar" != 1) goto label_0x0a1670;
    r110 = DY_SDK_CALL(objc_begin_catch, r109, @"didTapAvatar", 0);
    r111 = DY_SDK_CALL(objc_end_catch, r110, @"didTapAvatar", 0);
    goto label_0x0a0fa8;

label_0x0a162c: ;
    if (w1 != 1) goto label_0x0a1670;
    r112 = DY_SDK_CALL(objc_begin_catch);
    r113 = DY_SDK_CALL(objc_end_catch, r112);

label_0x0a163c: ;
    return (&local_0x78[0x10])(&local_0x78);
    goto label_0x0a0ed8;

label_0x0a1670: ;
    r114 = __Unwind_Resume();

label_0x0a0e70: ;
label_0x0a0ed0: ;
label_0x0a0ed8: ;
label_0x0a0efc: ;
label_0x0a0f04: ;
label_0x0a0f80: ;
label_0x0a1098: ;
label_0x0a109c: ;
label_0x0a10d8: ;
label_0x0a1148: ;
label_0x0a1150: ;
label_0x0a1170: ;
label_0x0a1294: ;
label_0x0a12a8: ;
label_0x0a12ac: ;
label_0x0a13a0: ;
label_0x0a13fc: ;
label_0x0a1408: ;
label_0x0a1418: ;
label_0x0a1424: ;
label_0x0a1428: ;
label_0x0a1480: ;
label_0x0a1498: ;
label_0x0a14a4: ;
label_0x0a151c: ;
label_0x0a1540: ;
label_0x0a157c: ;
label_0x0a15ac: ;
label_0x0a1648: ;
    return (BOOL)DYVal();
}

// [0x0a1674..0x0a194c]
- (BOOL)openDailyStoryForSkylightItem:(id)openDailyStoryForSkylightItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    r1 = [self tkks_selectNativeSkylightItem:openDailyStoryForSkylightItem];
    if (!(r1 & 1)) goto label_0x0a16a0;
    goto label_0x0a1934;
    r2 = [self dailyStoryStillMatches:openDailyStoryForSkylightItem];
    if (!r2) goto label_0x0a176c;
    r3 = [openDailyStoryForSkylightItem nativeModel];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"momentColorRingInfo"]];
    r5 = hook_or_fn_0x0a4654(r4, 0, r3, @[@"momentColorRingInfo"]);
    r6 = [self dailyMomentController];
    r7 = DY_SDK_CALL(NSSelectorFromString, @"canResponseSelectCellWithRingInfo:", 0, r3, @[@"momentColorRingInfo"]);
    r8 = hook_or_fn_0x0a4708(r5, @[@"uid", @"userID", @"userId", @"authorUid", @"authorUID"], r3, @[@"momentColorRingInfo"]);
    r9 = [openDailyStoryForSkylightItem uid];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x0a1774;
    r11 = [openDailyStoryForSkylightItem uid];
    r12 = [(id)r8 isEqualToString:r11];
    if (!(r12 & 1)) goto label_0x0a1778;
    goto label_0x0a1878;

label_0x0a176c: ;
    goto label_0x0a1934;

label_0x0a1774: ;
    goto label_0x0a177c;

label_0x0a1778: ;

label_0x0a177c: ;
    r13 = [openDailyStoryForSkylightItem secUid];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x0a17d8;
    r15 = hook_or_fn_0x0a4708(r5, @[@"secUid", @"secUserID"]);
    r16 = [openDailyStoryForSkylightItem secUid];
    r17 = [(id)r15 isEqualToString:r16];
    if (!(r17 & 1)) goto label_0x0a17e0;
    goto label_0x0a185c;

label_0x0a17d8: ;
    goto label_0x0a17e4;

label_0x0a17e0: ;

label_0x0a17e4: ;
    r18 = [openDailyStoryForSkylightItem storyID];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x0a184c;
    r20 = hook_or_fn_0x0a4814(r5);
    r21 = [openDailyStoryForSkylightItem storyID];
    r22 = [(id)r20 isEqualToString:r21];
    goto label_0x0a1854;

label_0x0a1854: ;
    if (!r14) goto label_0x0a1864;
    if (!r10) goto label_0x0a1870;
    if (!(0 & 1)) goto label_0x0a18b8;
    r23 = hook_or_fn_0x0a48b4(0, openDailyStoryForSkylightItem);
    if (!r23) goto label_0x0a18b8;
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, r20, 0);
    if (!(r24 & 1)) goto label_0x0a189c;
    r25 = hook_or_fn_0x0a4a1c(r20, 0);
    if (!r25) goto label_0x0a18b8;

label_0x0a189c: ;
    r26 = hook_or_fn_0x0a4acc(r20, @"didSelectMomentColorRing:", 0);
    if (!(r26 & 1)) goto label_0x0a18b8;
    goto label_0x0a1928;

label_0x0a18b8: ;
    r27 = [openDailyStoryForSkylightItem storyID];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x0a18d8;
    goto label_0x0a1924;

label_0x0a18d8: ;
    r29 = [openDailyStoryForSkylightItem uid];
    r30 = hook_or_fn_0x0a4588(r29);
    if (!r30) goto label_0x0a1944;
    r31 = [openDailyStoryForSkylightItem uid];
    r32 = hook_or_fn_0x0a4acc(r20, @"transferToOthersMomentFeedWithUid:", r31);
    return r32;

label_0x0a1944: ;
    goto label_0x0a1928;

label_0x0a16a0: ;
label_0x0a184c: ;
label_0x0a185c: ;
label_0x0a1864: ;
label_0x0a1870: ;
label_0x0a1878: ;
label_0x0a1924: ;
label_0x0a1928: ;
label_0x0a1934: ;
    return (BOOL)DYVal();
}

// [0x0a194c..0x0a233c]
- (BOOL)openPrivateChatForSkylightItem:(id)openPrivateChatForSkylightItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self overlayView];
    r2 = [(id)r1 store];
    r3 = [(id)r2 allItems];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x0a1a44;

label_0x0a19c0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0a19d0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [openPrivateChatForSkylightItem conversationID];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x0a1a28;
    r8 = [(*v8)[0] identifier];
    r9 = [openPrivateChatForSkylightItem conversationID];
    r10 = [(id)r8 isEqualToString:r9];
    if ((r10 & 1)) goto label_0x0a1a4c;
    goto label_0x0a1a2c;
    if ((0 + 1) < r4) goto label_0x0a19c4;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x0a19c0;
    goto label_0x0a1a58;
    if ((*v8)[0]) goto label_0x0a1bf8;

label_0x0a1a58: ;
    r12 = [openPrivateChatForSkylightItem uid];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x0a1c30;
    r14 = [self overlayView];
    r15 = [(id)r14 store];
    r16 = [(id)r15 allItems];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r17) goto label_0x0a1bd4;

label_0x0a1ac4: ;
    if ((*v8) == (*v8)) goto label_0x0a1ad8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x0a1ad8: ;
    r19 = [v8[0] category];
    if (r19) goto label_0x0a1bbc;
    r20 = [v8[0] identifier];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x0a1bb8;
    r22 = [v8[0] identifier];
    r23 = hook_or_fn_0x0a43a8(r22);
    r24 = [openPrivateChatForSkylightItem uid];
    r25 = [(id)r23 isEqualToString:r24];
    if ((r25 & 1)) goto label_0x0a1bdc;
    r26 = [v8[0] identifier];
    r27 = [openPrivateChatForSkylightItem uid];
    r28 = [(id)r26 isEqualToString:r27];
    if ((r28 & 1)) goto label_0x0a1bec;
    goto label_0x0a1bbc;
    if ((0 + 1) < r17) goto label_0x0a1acc;
    r29 = [(id)r16 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r29) goto label_0x0a1ac4;
    goto label_0x0a1c30;
    if (!v8[0]) goto label_0x0a1c30;

label_0x0a1bf8: ;
    r30 = [self overlayDidSelectChatItem:v8[0]];
    r31 = [openPrivateChatForSkylightItem displayName];
    r32 = [TKKSRuntime log:@"[TapDaily] Opened chat via matched chatList item (%@)"];
    goto label_0x0a230c;

label_0x0a1c30: ;
    r33 = [openPrivateChatForSkylightItem uid];
    r34 = [(id)r33 length];
    if (!r34) goto label_0x0a1c50;
    goto label_0x0a1c9c;

label_0x0a1c50: ;
    r35 = [openPrivateChatForSkylightItem conversationID];
    r36 = [(id)r35 length];
    if (!r36) goto label_0x0a1c9c;
    r37 = [openPrivateChatForSkylightItem conversationID];
    r38 = hook_or_fn_0x0a43a8(r37);
    r39 = [(id)r38 length];
    if (r39) goto label_0x0a1d74;
    r40 = [openPrivateChatForSkylightItem nativeModel];
    if (!r40) goto label_0x0a1d74;
    r41 = [openPrivateChatForSkylightItem nativeModel];
    r42 = [TKKSRuntime safeObjectFrom:r41 selectors:@[@"friendInfoModel"]];
    r43 = [TKKSRuntime safeObjectFrom:r42 selectors:@[@"user", @"imUser"]];
    r44 = [TKKSRuntime safeStringFrom:r42 selectors:@[@"uid", @"userID"]];
    if (r44) goto label_0x0a1d54;
    r45 = [TKKSRuntime safeStringFrom:r43 selectors:@[@"uid", @"userID"]];
    if (r44) goto label_0x0a1d64;
    goto label_0x0a1d78;

label_0x0a1d74: ;
    r46 = [self messageTabVC];
    if (!r46) goto label_0x0a1d9c;
    goto label_0x0a1db0;

label_0x0a1d9c: ;
    r47 = [self chatListVC];
    r48 = [openPrivateChatForSkylightItem nativeModel];
    if (!r48) goto label_0x0a1e0c;
    r49 = [openPrivateChatForSkylightItem nativeModel];
    r50 = [TKKSRuntime safeObjectFrom:r49 selectors:@[@"friendInfoModel"]];
    goto label_0x0a1e10;

label_0x0a1e0c: ;
    r51 = [TKKSRuntime safeBoolFrom:0 selectors:@[@"isGroupChat"] defaultValue:0];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMTransferUtility")) goto label_0x0a1eb8;
    if ((r51 & 1)) goto label_0x0a1eb8;
    r52 = [(id)r38 length];
    if (!r52) goto label_0x0a1ebc;
    r53 = DY_SDK_CALL(NSSelectorFromString, @"transferToMessageVCWithUid:nickname:alias:fromVC:ext:completion:", 0, @[@"isGroupChat"]);
    r54 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEIMTransferUtility"), r53, 0, @[@"isGroupChat"]);
    if (!(r54 & 1)) goto label_0x0a2048;
    r55 = [openPrivateChatForSkylightItem displayName];
    r56 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEIMTransferUtility"), r53, r38);
    r57 = [openPrivateChatForSkylightItem displayName];
    goto label_0x0a20b8;

label_0x0a1eb8: ;
    if (!r57) goto label_0x0a1f6c;

label_0x0a1ebc: ;
    r58 = [openPrivateChatForSkylightItem conversationID];
    r59 = [(id)r58 length];
    if (!r59) goto label_0x0a1f6c;
    r60 = DY_SDK_CALL(NSSelectorFromString, @"transferToMessageVCWithConversationID:conversationType:fromVC:extension:completion:");
    r61 = DY_SDK_CALL(objc_opt_respondsToSelector, r57, r60);
    if (!(r61 & 1)) goto label_0x0a1f6c;
    r62 = [openPrivateChatForSkylightItem conversationID];
    r63 = objc_msgSend(r57, r60, r62);
    r64 = [openPrivateChatForSkylightItem conversationID];
    r65 = [openPrivateChatForSkylightItem displayName];
    r66 = [TKKSRuntime log:@"[TapDaily] Opened chat via AWEIMTransferUtility cid=%@ type=%lu (%@)"];
    goto label_0x0a2300;

label_0x0a1f6c: ;
    r67 = [self skylightInteractComponent];
    if (!r67) goto label_0x0a1f94;
    goto label_0x0a1fcc;

label_0x0a1f94: ;
    r68 = [self skylightViewComponent];
    r69 = [TKKSRuntime safeObjectFrom:r68 selectors:@[@"interactInterface"]];
    if (!r69) goto label_0x0a20c4;

label_0x0a1fcc: ;
    r70 = [openPrivateChatForSkylightItem nativeModel];
    if (!r70) goto label_0x0a20c8;
    r71 = DY_SDK_CALL(NSSelectorFromString, @"didSelectedChatWithModel:cell:");
    r72 = DY_SDK_CALL(objc_opt_respondsToSelector, r69, r71);
    if (!(r72 & 1)) goto label_0x0a20c8;
    r73 = [openPrivateChatForSkylightItem nativeModel];
    r74 = objc_msgSend(r69, r71, r73);
    r75 = [openPrivateChatForSkylightItem displayName];
    r76 = [TKKSRuntime log:@"[TapDaily] Opened chat via didSelectedChatWithModel: (%@)"];
    goto label_0x0a22f4;

label_0x0a2048: ;
    r77 = DY_SDK_CALL(NSSelectorFromString, @"transferToMessageVCWithUid:nickname:alias:isCompanyProfile:fromVC:showKeyboard:");
    r78 = DY_SDK_CALL(objc_opt_respondsToSelector, r69, r77);
    if (!(r78 & 1)) goto label_0x0a1ebc;
    r79 = [openPrivateChatForSkylightItem displayName];
    r80 = objc_msgSend(r69, r77, r38);
    r81 = [openPrivateChatForSkylightItem displayName];
    r82 = [TKKSRuntime log:@"[TapDaily] Opened chat via AWEIMTransferUtility(kbd) uid=%@ (%@)"];
    goto label_0x0a2304;

label_0x0a20c4: ;
    r83 = [(id)r38 length];
    if (!r83) goto label_0x0a21b4;
    r84 = [NSCharacterSet URLQueryAllowedCharacterSet];
    r85 = [(id)r38 stringByAddingPercentEncodingWithAllowedCharacters:r84];
    r86 = [NSString stringWithFormat:@"aweme://chat/message?uid=%@"];
    r87 = [self openURLWithAWERouter:r86];
    if (!r87) goto label_0x0a2144;
    goto label_0x0a2174;

label_0x0a2144: ;
    r88 = [NSString stringWithFormat:@"aweme://chatting/message?uid=%@"];
    r89 = [self openURLWithAWERouter:r88];
    if (!r89) goto label_0x0a21a8;
    r90 = [openPrivateChatForSkylightItem displayName];
    r91 = [TKKSRuntime log:@"[TapDaily] Opened chat via AWERouter uid (%@)"];
    goto label_0x0a22f8;

label_0x0a21b4: ;
    r92 = [openPrivateChatForSkylightItem conversationID];
    r93 = [(id)r92 length];
    if (!r93) goto label_0x0a2224;
    r94 = [openPrivateChatForSkylightItem conversationID];
    r95 = [NSCharacterSet URLQueryAllowedCharacterSet];
    r96 = [(id)r94 stringByAddingPercentEncodingWithAllowedCharacters:r95];
    if (!r96) goto label_0x0a2230;
    goto label_0x0a2248;

label_0x0a2224: ;
    goto label_0x0a2304;

label_0x0a2230: ;
    r97 = [(id)v8 conversationID];
    r98 = [0[0xb88] stringWithFormat:@"aweme://chat/message?cid=%@"];
    r99 = [self openURLWithAWERouter:r98];
    if (!r99) goto label_0x0a2294;
    goto label_0x0a22cc;

label_0x0a2294: ;
    r100 = [0[0xb88] stringWithFormat:@"aweme://im/chat?conversation_id=%@"];
    r101 = [0 openURLWithAWERouter:r100];
    if (!r101) goto label_0x0a2330;
    r102 = [(id)v8 displayName];
    r103 = [TKKSRuntime log:@"[TapDaily] Opened chat via AWERouter cid (%@)"];

label_0x0a22f4: ;

label_0x0a22f8: ;

label_0x0a2300: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a2338;
    return 1;

label_0x0a2330: ;
    goto label_0x0a22f8;

label_0x0a2338: ;

label_0x0a19c4: ;
label_0x0a19d0: ;
label_0x0a1a28: ;
label_0x0a1a2c: ;
label_0x0a1a44: ;
label_0x0a1a4c: ;
label_0x0a1acc: ;
label_0x0a1bb8: ;
label_0x0a1bbc: ;
label_0x0a1bd4: ;
label_0x0a1bdc: ;
label_0x0a1bec: ;
label_0x0a1c9c: ;
label_0x0a1d54: ;
label_0x0a1d64: ;
label_0x0a1d78: ;
label_0x0a1db0: ;
label_0x0a1e10: ;
label_0x0a20b8: ;
label_0x0a20c8: ;
label_0x0a2174: ;
label_0x0a21a8: ;
label_0x0a2248: ;
label_0x0a22cc: ;
label_0x0a2304: ;
label_0x0a230c: ;
    return (BOOL)DYVal();
}

// [0x0a233c..0x0a2530]
- (void)resyncDailyAfterMiss {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x8;
    DYVal v3;
    r1 = [self refreshExternalDaily];
    r2 = [self dailySyncNotice];
    r3 = [(id)r2 superview];
    if (!r3) goto label_0x0a2398;
    return;

label_0x0a2398: ;
    r4 = [self overlayView];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x0a2528;
    r6 = [UILabel new];
    r7 = [(id)r6 setText:@"正在同步日常，请稍后重试"];
    r8 = [UIColor whiteColor];
    r9 = [(id)r6 setTextColor:r8];
    r10 = [(id)r6 setTextAlignment:1];
    r11 = [UIColor colorWithWhite:1 alpha:v3];
    r12 = [(id)r6 setBackgroundColor:r11];
    r13 = [UIFont systemFontOfSize:r11 weight:v3];
    r14 = [(id)r6 setFont:r13];
    r15 = [(id)r6 layer];
    r16 = [(id)r15 setCornerRadius:17];
    r17 = [(id)r6 setClipsToBounds:1];
    r18 = [(id)r6 setUserInteractionEnabled:0];
    r19 = [self overlayView];
    r20 = [(id)r19 bounds];
    r21 = DY_SDK_CALL(CGRectGetMidX, r20, 0);
    r22 = [self overlayView];
    r23 = [(id)r22 bounds];
    r24 = DY_SDK_CALL(CGRectGetMidY, r23, 0);
    r25 = [(id)r6 setFrame:CGRectMake(17, -98, 196, 36)];
    r26 = [self overlayView];
    r27 = [(id)r26 addSubview:r6];
    r28 = [self setDailySyncNotice:r6];
    r29 = DY_SDK_CALL(dispatch_time, 0, 0x53724e00, r6);
    r30 = DY_SDK_CALL(dispatch_after, r29, dispatch_main_q, &local_0x8);

label_0x0a2528: ;
    return;
}

// [0x0a2530..0x0a2f54]
- (void)overlayDidSelectDailySkylightItem:(id)overlayDidSelectDailySkylightItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131;
    DYVal local_0x128, local_0xa8, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v8, w8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!overlayDidSelectDailySkylightItem) goto label_0x0a2df0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    if (!r2) goto label_0x0a2df0;
    r3 = [overlayDidSelectDailySkylightItem dailyCardOrigin];
    if (!r3) goto label_0x0a25cc;
    r4 = [self overlayView];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x0a26d4;
    r6 = [self overlayView];
    r7 = [(id)r6 isHidden];
    if ((r7 & 1)) goto label_0x0a2df0;

label_0x0a25cc: ;
    r8 = DY_SDK_CALL(CACurrentMediaTime);
    r9 = [self lastDailyTapTime];
    if ((d8 - d0) <= 0.5) goto label_0x0a2600;
    r10 = [self lastDailyTapID];
    r11 = [(id)r10 length];
    if (r11) goto label_0x0a2df0;

label_0x0a2600: ;
    r12 = [self lastDailyTapID];
    r13 = [overlayDidSelectDailySkylightItem dailyActionID];
    r14 = [(id)r12 isEqualToString:r13];
    if (!r14) goto label_0x0a2650;
    r15 = [self lastDailyTapTime];
    if ((d8 - d0) <= 1.5) goto label_0x0a2658;
    goto label_0x0a2df0;

label_0x0a2658: ;
    r16 = [overlayDidSelectDailySkylightItem dailyCardOrigin];
    r17 = [self skylightDataComponent];
    r18 = [self syncSkylightFromComponent:r17 currentItems:&local_0x128];
    if (0) goto label_0x0a26dc;
    if (!r16) goto label_0x0a26dc;
    r19 = [overlayDidSelectDailySkylightItem isDailyCreator];
    if (!r19) goto label_0x0a26e0;
    r20 = [overlayDidSelectDailySkylightItem dailyActionID];
    r21 = [self setLastDailyTapID:r20];
    r22 = [self setLastDailyTapTime:r20];
    r23 = [self openDailyCamera];
    if (!(r23 & 1)) goto label_0x0a2c28;
    goto label_0x0a2de8;

label_0x0a26d4: ;
    goto label_0x0a2dec;

label_0x0a26dc: ;
    if (0) goto label_0x0a26e8;
    r24 = [overlayDidSelectDailySkylightItem isSystemShortcut];
    if (!(r24 & 1)) goto label_0x0a2c28;
    r25 = [0 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (!r25) goto label_0x0a2c48;

label_0x0a2718: ;

label_0x0a2720: ;
    if ((*v8) == (*v8)) goto label_0x0a2730;
    r26 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x0a2730: ;
    r27 = [overlayDidSelectDailySkylightItem isSystemShortcut];
    r28 = [v8[0] isSystemShortcut];
    if (r27 != r28) goto label_0x0a2be0;
    r29 = [v8[0] identifier];
    r30 = [overlayDidSelectDailySkylightItem identifier];
    r31 = [(id)r29 isEqualToString:r30];
    if (!(r31 & 1)) goto label_0x0a2784;
    goto label_0x0a28cc;

label_0x0a2784: ;
    r32 = [overlayDidSelectDailySkylightItem uid];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x0a27d8;
    r34 = [v8[0] uid];
    r35 = [overlayDidSelectDailySkylightItem uid];
    r36 = [(id)r34 isEqualToString:r35];
    if (!(r36 & 1)) goto label_0x0a27d8;
    goto label_0x0a28b8;

label_0x0a27d8: ;
    r37 = [overlayDidSelectDailySkylightItem secUid];
    r38 = [(id)r37 length];
    if (!r38) goto label_0x0a282c;
    r39 = [v8[0] secUid];
    r40 = [overlayDidSelectDailySkylightItem secUid];
    r41 = [(id)r39 isEqualToString:r40];
    if (!(r41 & 1)) goto label_0x0a282c;
    goto label_0x0a289c;

label_0x0a282c: ;
    r42 = [overlayDidSelectDailySkylightItem conversationID];
    r43 = [(id)r42 length];
    if (!r43) goto label_0x0a288c;
    r44 = [v8[0] conversationID];
    r45 = [overlayDidSelectDailySkylightItem conversationID];
    r46 = [(id)r44 isEqualToString:r45];
    if (!r38) goto label_0x0a2bec;
    goto label_0x0a289c;
    if (!r38) goto label_0x0a2bf8;
    if (!v8) goto label_0x0a28c0;
    r47 = [v8[0] uid];
    r48 = [(id)r47 length];
    if (!r48) goto label_0x0a2944;
    r49 = [overlayDidSelectDailySkylightItem uid];
    r50 = [(id)r49 length];
    if (!r50) goto label_0x0a2944;
    r51 = [v8[0] uid];
    r52 = [overlayDidSelectDailySkylightItem uid];
    r53 = [(id)r51 isEqualToString:r52];
    if (r53) goto label_0x0a2948;
    goto label_0x0a2a90;

label_0x0a2944: ;

label_0x0a2948: ;
    r54 = [v8[0] secUid];
    r55 = [(id)r54 length];
    if (!r55) goto label_0x0a29c0;
    r56 = [overlayDidSelectDailySkylightItem secUid];
    r57 = [(id)r56 length];
    if (!r57) goto label_0x0a29c0;
    r58 = [v8[0] secUid];
    r59 = [overlayDidSelectDailySkylightItem secUid];
    r60 = [(id)r58 isEqualToString:r59];
    if (r60) goto label_0x0a29c4;
    goto label_0x0a2a70;

label_0x0a29c0: ;

label_0x0a29c4: ;
    r61 = [v8[0] conversationID];
    r62 = [(id)r61 length];
    if (!r62) goto label_0x0a2a40;
    r63 = [overlayDidSelectDailySkylightItem conversationID];
    r64 = [(id)r63 length];
    if (!r64) goto label_0x0a2a50;
    r65 = [v8[0] conversationID];
    r66 = [overlayDidSelectDailySkylightItem conversationID];
    r67 = [(id)r65 isEqualToString:r66];
    goto label_0x0a2a54;
    if (0) goto label_0x0a2a68;
    goto label_0x0a2bb4;

label_0x0a2a50: ;
    if (!(0 & 1)) goto label_0x0a2bac;

label_0x0a2a68: ;
    if (!r55) goto label_0x0a2bc0;
    if (!(0 & 1)) goto label_0x0a2bcc;

label_0x0a2a8c: ;
    if (!r48) goto label_0x0a2aa0;
    r68 = [overlayDidSelectDailySkylightItem isSystemShortcut];
    if (!r68) goto label_0x0a2ae4;
    r69 = [v8[0] identifier];
    r70 = [overlayDidSelectDailySkylightItem identifier];
    r71 = [(id)r69 isEqualToString:r70];
    if (!(r71 & 1)) goto label_0x0a2b50;
    goto label_0x0a2b98;
    r72 = [overlayDidSelectDailySkylightItem storyID];
    r73 = [(id)r72 length];
    r74 = [v8[0] storyID];
    r75 = [overlayDidSelectDailySkylightItem storyID];
    r76 = [(id)r74 isEqualToString:r75];
    if (!(w8 & 1)) goto label_0x0a2b70;
    goto label_0x0a2be0;
    r77 = [overlayDidSelectDailySkylightItem isDailyCreator];
    if (!r77) goto label_0x0a2bd8;
    r78 = [v8[0] isDailyCreator];
    if ((r78 & 1)) goto label_0x0a2b98;
    goto label_0x0a2be0;
    if ((((r73 == 0) ? 0 : w8) & 1)) goto label_0x0a2be0;

label_0x0a2b98: ;
    if (0) goto label_0x0a2c30;
    goto label_0x0a2be0;

label_0x0a2bac: ;

label_0x0a2bb4: ;
    if (r25) goto label_0x0a2a7c;
    if (0) goto label_0x0a2a8c;

label_0x0a2bcc: ;
    if (r48) goto label_0x0a2a9c;
    goto label_0x0a2aa0;
    if ((0 + 1) < r25) goto label_0x0a2720;
    goto label_0x0a2c00;

label_0x0a2bec: ;
    goto label_0x0a28a4;

label_0x0a2bf8: ;
    goto label_0x0a28a4;
    r79 = [(*v8) countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (r79) goto label_0x0a2718;
    if (!v8[0]) goto label_0x0a2c4c;
    goto label_0x0a2c60;
    r80 = [self resyncDailyAfterMiss];
    goto label_0x0a2de8;

label_0x0a2c30: ;
    r81 = [self resyncDailyAfterMiss];

label_0x0a2c3c: ;

label_0x0a2c40: ;
    goto label_0x0a2de0;

label_0x0a2c4c: ;
    r82 = [overlayDidSelectDailySkylightItem isDailyCreator];
    if (!(r82 & 1)) goto label_0x0a2c78;

label_0x0a2c60: ;
    r83 = [overlayDidSelectDailySkylightItem hasStory];
    if (!r83) goto label_0x0a2c84;
    r84 = [overlayDidSelectDailySkylightItem isLive];
    goto label_0x0a2c88;
    r85 = [self resyncDailyAfterMiss];
    goto label_0x0a2de0;

label_0x0a2c84: ;

label_0x0a2c88: ;
    if (!r16) goto label_0x0a2ca4;
    r86 = [overlayDidSelectDailySkylightItem isDailyCreator];
    if (!(r86 & 1)) goto label_0x0a2da8;

label_0x0a2ca4: ;
    if (!0) goto label_0x0a2cd4;
    r87 = [overlayDidSelectDailySkylightItem hasStory];
    if (!r87) goto label_0x0a2ccc;
    r88 = [overlayDidSelectDailySkylightItem isLive];
    if (!r88) goto label_0x0a2cd4;
    r89 = [self resyncDailyAfterMiss];
    goto label_0x0a2de0;

label_0x0a2cd4: ;
    r90 = [overlayDidSelectDailySkylightItem dailyActionID];
    r91 = [self setLastDailyTapID:r90];
    r92 = [self setLastDailyTapTime:r90];
    if (!r16) goto label_0x0a2d80;
    r93 = [overlayDidSelectDailySkylightItem externalDailyTarget];
    r94 = [overlayDidSelectDailySkylightItem nativeCellVM];
    r95 = [(id)r93 setNativeCellVM:r94];
    r96 = [overlayDidSelectDailySkylightItem nativeModel];
    r97 = [(id)r93 setNativeModel:r96];
    r98 = [overlayDidSelectDailySkylightItem nativeIndexPath];
    r99 = [(id)r93 setNativeIndexPath:r98];
    r100 = [(id)r93 hasStory];
    if (!r100) goto label_0x0a2d70;
    r101 = [(id)r93 isLive];
    if (!(r101 & 1)) goto label_0x0a2e48;
    r102 = [self tkks_selectNativeSkylightItem:r93];
    if (!(r102 & 1)) goto label_0x0a2e54;
    goto label_0x0a2f48;

label_0x0a2d80: ;
    r103 = [(id)v0 isSystemShortcut];
    if (!r103) goto label_0x0a2dcc;
    r104 = [overlayDidSelectDailySkylightItem isDailyCreator];
    if (!r104) goto label_0x0a2e78;
    r105 = [self tkks_currentOpenSignature];
    goto label_0x0a2e7c;

label_0x0a2da8: ;
    r106 = [overlayDidSelectDailySkylightItem isLive];
    r107 = [0 isLive];
    if (r106 == r107) goto label_0x0a2e08;
    r108 = [self resyncDailyAfterMiss];
    goto label_0x0a2de0;

label_0x0a2dcc: ;
    r109 = [overlayDidSelectDailySkylightItem isLive];
    if (!r109) goto label_0x0a2e98;
    r110 = [self tkks_selectNativeSkylightItem:overlayDidSelectDailySkylightItem];

label_0x0a2de8: ;

label_0x0a2dec: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a2f50;
    return;

label_0x0a2e08: ;
    r111 = [overlayDidSelectDailySkylightItem storyExpiresAt];
    if (d0 <= 0.0) goto label_0x0a2ca4;
    r112 = [overlayDidSelectDailySkylightItem storyExpiresAt];
    r113 = [NSDate date];
    r114 = [(id)r113 timeIntervalSince1970];
    if (d9 hi d10) goto label_0x0a2ca4;
    goto label_0x0a2dc0;
    r115 = [self openDailyStoryForSkylightItem:r113];
    if ((r115 & 1)) goto label_0x0a2f48;

label_0x0a2e54: ;
    r116 = [(id)r113 isDailyCreator];
    if (!r116) goto label_0x0a2e68;
    r117 = [self openDailyCamera];
    if ((r117 & 1)) goto label_0x0a2f48;
    r118 = [self setLastDailyTapID:0];
    r119 = [self resyncDailyAfterMiss];
    goto label_0x0a2f48;

label_0x0a2e78: ;

label_0x0a2e7c: ;
    r120 = [self tkks_selectNativeSkylightItem:overlayDidSelectDailySkylightItem];
    if (!(r120 & 1)) goto label_0x0a2ed0;
    goto label_0x0a2edc;

label_0x0a2e98: ;
    r121 = [overlayDidSelectDailySkylightItem hasStory];
    if (!r121) goto label_0x0a2f34;
    r122 = [self openDailyStoryForSkylightItem:overlayDidSelectDailySkylightItem];
    if ((r122 & 1)) goto label_0x0a2c40;
    r123 = [self setLastDailyTapID:0];
    r124 = [TKKSRuntime log:@"[TapDaily] 日常目标已失效或暂时无法确认，刷新卡片"];
    r125 = [self resyncDailyAfterMiss];
    goto label_0x0a2c40;
    r126 = [self tryNativeDailyShortcut:overlayDidSelectDailySkylightItem];
    r127 = [overlayDidSelectDailySkylightItem isDailyCreator];
    if (!r127) goto label_0x0a2f48;
    if (!(r126 & 1)) goto label_0x0a2f44;
    r128 = DY_SDK_CALL(dispatch_time, 0, 0x2faf0800, overlayDidSelectDailySkylightItem);
    r129 = DY_SDK_CALL(dispatch_after, r128, dispatch_main_q, &local_0xa8);
    goto label_0x0a2f48;
    r130 = [self openPrivateChatForSkylightItem:overlayDidSelectDailySkylightItem];
    if (!(r130 & 1)) goto label_0x0a2dd8;
    goto label_0x0a2de0;
    r131 = [self openDailyCamera];

label_0x0a2f48: ;
    goto label_0x0a2c3c;

label_0x0a2f50: ;

label_0x0a2650: ;
label_0x0a26e0: ;
label_0x0a26e8: ;
label_0x0a288c: ;
label_0x0a289c: ;
label_0x0a28a4: ;
label_0x0a28b8: ;
label_0x0a28c0: ;
label_0x0a28cc: ;
label_0x0a2a40: ;
label_0x0a2a54: ;
label_0x0a2a70: ;
label_0x0a2a7c: ;
label_0x0a2a90: ;
label_0x0a2a9c: ;
label_0x0a2aa0: ;
label_0x0a2ae4: ;
label_0x0a2b50: ;
label_0x0a2b70: ;
label_0x0a2bc0: ;
label_0x0a2bd8: ;
label_0x0a2be0: ;
label_0x0a2c00: ;
label_0x0a2c28: ;
label_0x0a2c48: ;
label_0x0a2c78: ;
label_0x0a2ccc: ;
label_0x0a2d70: ;
label_0x0a2dc0: ;
label_0x0a2dd8: ;
label_0x0a2de0: ;
label_0x0a2df0: ;
label_0x0a2e48: ;
label_0x0a2e68: ;
label_0x0a2ed0: ;
label_0x0a2edc: ;
label_0x0a2f34: ;
label_0x0a2f44: ;
    return;
}

// [0x0a2f54..0x0a2f60]
- (BOOL)openDailyCamera {
    return [self openURLWithAWERouter:@"aweme://aweme/closefriends/moments?enter_type=camera&enter_from=online_board&shoot_way=online_board"];
}

// [0x0a2f60..0x0a33a8]
- (BOOL)tryNativeDailyShortcut:(id)tryNativeDailyShortcut {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x18;
    DYVal w1;
    r1 = [tryNativeDailyShortcut nativeModel];
    if (!r1) goto label_0x0a2fac;
    r2 = [TKKSRuntime safeIntegerFrom:r1 selectors:@[@"vmType"] defaultValue:0];
    goto label_0x0a2fb0;

label_0x0a2fac: ;

label_0x0a2fb0: ;
    r3 = [self skylightInteractComponent];
    if (!r3) goto label_0x0a2fd4;
    goto label_0x0a3008;

label_0x0a2fd4: ;
    r4 = [self skylightViewComponent];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"interactInterface"]];
    r6 = [self dailyMomentController];
    r7 = DY_SDK_CALL(NSSelectorFromString, @"didSelectItemCell:model:momentController:", r4, @[@"interactInterface"]);
    r8 = [tryNativeDailyShortcut displayName];
    r9 = [(id)r8 isEqualToString:@"状态设置"];
    if (!r1) goto label_0x0a3114;
    if (!r5) goto label_0x0a3114;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r7, @"状态设置", @[@"interactInterface"]);
    if (!(r10 & 1)) goto label_0x0a3144;
    if ((((0 == 4) ? 0 : r9) & 1)) goto label_0x0a3144;
    r11 = [self nativeSkylightIndexPathForItem:tryNativeDailyShortcut collectionView:&local_0x18];
    if (!r8) goto label_0x0a3138;
    if (!r11) goto label_0x0a3138;
    r12 = [(id)r11 section];
    r13 = [(id)r8 numberOfSections];
    if (r12 >= r13) goto label_0x0a3138;
    r14 = [(id)r11 item];
    r15 = [(id)r11 section];
    r16 = [(id)r8 numberOfItemsInSection:r15];
    if (r14 >= r16) goto label_0x0a3138;
    r17 = [(id)r8 cellForItemAtIndexPath:r11];
    if (!r17) goto label_0x0a3138;
    r18 = objc_msgSend(r5, r7, r17);
    goto label_0x0a337c;

label_0x0a3114: ;
    if (r1) goto label_0x0a3144;
    if (r9) goto label_0x0a3338;
    goto label_0x0a3384;
    if (w1 != 1) goto label_0x0a33a4;
    r19 = DY_SDK_CALL(objc_begin_catch);
    r20 = DY_SDK_CALL(objc_end_catch, r19);

label_0x0a3144: ;
    r21 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"customModel"]];
    r22 = [TKKSRuntime safeObjectFrom:r21 selectors:@[@"clickBlock"]];
    if (!r22) goto label_0x0a31cc;
    r23 = (r22[0x10])(r22, r21, @[@"clickBlock"]);
    r24 = [tryNativeDailyShortcut displayName];
    r25 = [TKKSRuntime log:@"[TapDaily] Triggered system shortcut via customModel.clickBlock (%@)"];
    goto label_0x0a3388;

label_0x0a31cc: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightBizViewModel")) goto label_0x0a3330;
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightBizViewModel"));
    if (!(r26 & 1)) goto label_0x0a3330;
    r27 = [TKKSRuntime safePerformVoid:r1 selectorName:@"invokeSelectAction"];
    if (!r27) goto label_0x0a3220;
    r28 = [tryNativeDailyShortcut displayName];
    goto label_0x0a31b0;

label_0x0a3220: ;
    r29 = DY_SDK_CALL(NSSelectorFromString, @"invokeSelectActionWithCompletion:");
    r30 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r29);
    if (!(r30 & 1)) goto label_0x0a326c;
    r31 = objc_msgSend(r1, r29, 0);
    r32 = [tryNativeDailyShortcut displayName];
    goto label_0x0a31b0;

label_0x0a326c: ;
    r33 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"businessModel"]];
    r34 = [TKKSRuntime safeStringFrom:r33 selectors:@[@"schema"]];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x0a32d0;
    r36 = [1 openURLWithAWERouter:r34];
    if (!(r36 & 1)) goto label_0x0a32d0;
    goto label_0x0a32fc;

label_0x0a32d0: ;
    if (!r5) goto label_0x0a3324;
    r37 = [TKKSRuntime safePerform:r5 selectorName:@"p_didSelectBizCellWithModel:" withObject:r1];
    if (!(r37 & 1)) goto label_0x0a3324;
    r38 = [tryNativeDailyShortcut displayName];
    r39 = [TKKSRuntime log:@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)"];
    goto label_0x0a31b4;
    if (!TKKSRuntime) goto label_0x0a3384;

label_0x0a3338: ;
    r40 = [@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)" openURLWithAWERouter:@"aweme://im/online_privacy_popup?enter_from=popup"];
    if ((r40 & 1)) goto label_0x0a3368;
    r41 = [@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)" openURLWithAWERouter:@"aweme://im/online_privacy_popup"];
    if ((r41 & 1)) goto label_0x0a3368;
    r42 = [@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)" openURLWithAWERouter:@"aweme://privacy/setting?enter_from=im_online_provacy"];
    if (!r42) goto label_0x0a3384;

label_0x0a3368: ;
    r43 = [r38[0xf60] log:@"[TapDaily] Triggered 状态设置 via AWERouter fallback (vmType=%ld)"];

label_0x0a337c: ;
    goto label_0x0a3388;

label_0x0a3384: ;
    return 0;

label_0x0a33a4: ;
    r44 = __Unwind_Resume();

label_0x0a3008: ;
label_0x0a3138: ;
label_0x0a31b0: ;
label_0x0a31b4: ;
label_0x0a32fc: ;
label_0x0a3324: ;
label_0x0a3330: ;
label_0x0a3388: ;
    return (BOOL)DYVal();
}

// [0x0a33a8..0x0a3404]
- (void)overlayDidTapPickNamedImage:(id)overlayDidTapPickNamedImage {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a33e4;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a33f8;
    r3 = [TKKSSettingsViewController presentNamedImagePickerForKey:overlayDidTapPickNamedImage fromViewController:r2 completion:0];

label_0x0a33f8: ;
    return;

label_0x0a33e4: ;
    return;
}

// [0x0a3404..0x0a3460]
- (void)overlayDidTapEditCoupleName:(BOOL)overlayDidTapEditCoupleName {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a343c;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a3458;
    r3 = [TKKSSettingsViewController presentCoupleNameEditorIsLeft:overlayDidTapEditCoupleName from:r2 completion:0];
    return;

label_0x0a3458: ;
    return;

label_0x0a343c: ;
    return;
}

// [0x0a3460..0x0a34b4]
- (void)overlayDidTapEditCoupleInfo {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a3494;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a34ac;
    r3 = [TKKSSettingsViewController presentCoupleInfoEditorFrom:r2 completion:0];
    return;

label_0x0a34ac: ;
    return;

label_0x0a3494: ;
    return;
}

// [0x0a34b4..0x0a3508]
- (void)overlayDidTapEditCountdown {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a34e8;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a3500;
    r3 = [TKKSSettingsViewController presentCountdownEditorFrom:r2 completion:0];
    return;

label_0x0a3500: ;
    return;

label_0x0a34e8: ;
    return;
}

// [0x0a3508..0x0a3564]
- (void)overlayDidRequestBoardCardEditor:(NSInteger)overlayDidRequestBoardCardEditor {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a3540;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a355c;
    r3 = [TKKSSettingsViewController presentBoardCardEditor:overlayDidRequestBoardCardEditor from:r2 completion:0];
    return;

label_0x0a355c: ;
    return;

label_0x0a3540: ;
    return;
}

// [0x0a3564..0x0a36f8]
- (void)overlayDidRequestRefresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal w1;
    r1 = [self resetDailyRecovery];
    r2 = [self setLastDailySnapshotSignature:0];
    r3 = [self chatListVC];
    if (!r3) goto label_0x0a3660;
    r4 = [self setHasRequestedLoadMore:0];
    r5 = [self setAutoLoadMoreSteps:0];
    r6 = [self setStagnantLoadMoreRounds:0];
    r7 = [self setAutoPrefetchCompletedOnce:0];
    r8 = [self setDeepLoadAllManualMode:1];
    r9 = [self setLastChatSnapshotSignature:0];
    r10 = [self chatListVC];
    r11 = [TKKSRuntime safePerformVoid:r10 selectorName:@"p_reloadWhenAppear"];
    r12 = [self chatListVC];
    r13 = [TKKSRuntime safePerformVoid:r12 selectorName:@"loadMoreDataIfNeed"];
    r14 = [self chatListVC];
    r15 = [self scheduleSyncChatListFromVC:r14];
    r16 = [self chatListVC];
    r17 = [self triggerNativeLoadMoreIfNeeded:r16];
    r18 = [self scheduleSyncSkylight];
    r19 = [self nativeSkylightView];
    if (!r19) goto label_0x0a36d8;
    r20 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithIgnoreFrequency:", r16, @"loadMoreDataIfNeed");
    r21 = [self nativeSkylightView];
    r22 = DY_SDK_CALL(objc_opt_respondsToSelector, r21, r20, r16, @"loadMoreDataIfNeed");
    if (!(r22 & 1)) goto label_0x0a36cc;
    r23 = [self setNativeSkylightAllowRefresh:1];
    r24 = [self nativeSkylightView];
    r25 = objc_msgSend(r24, r20, 1);
    r26 = [self setNativeSkylightAllowRefresh:0];

label_0x0a36cc: ;
    [self syncNativeSkylightMountState];
    return;

label_0x0a36d8: ;
    return;
    if (w1 != 1) goto label_0x0a36f4;
    r27 = DY_SDK_CALL(objc_begin_catch);
    r28 = DY_SDK_CALL(objc_end_catch, r27);
    goto label_0x0a36c4;

label_0x0a36f4: ;
    r29 = __Unwind_Resume();

label_0x0a3660: ;
label_0x0a36c4: ;
    return;
}

// [0x0a36f8..0x0a3748]
- (void)overlayDidTapOpenSettings {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a372c;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a3740;
    r3 = [TKKSSettingsViewController presentFromViewController:r2];
    return;

label_0x0a3740: ;
    return;

label_0x0a372c: ;
    return;
}

// [0x0a3748..0x0a379c]
- (void)overlayDidTapEditTitleSubtitle {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a377c;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a3794;
    r3 = [TKKSSettingsViewController presentTitleSubtitleEditorFrom:r2 completion:0];
    return;

label_0x0a3794: ;
    return;

label_0x0a377c: ;
    return;
}

// [0x0a379c..0x0a37f0]
- (void)overlayDidTapEditQuote {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (r1) goto label_0x0a37d0;
    r2 = [self chatListVC];
    if (!r2) goto label_0x0a37e8;
    r3 = [TKKSSettingsViewController presentQuoteEditorFrom:r2 completion:0];
    return;

label_0x0a37e8: ;
    return;

label_0x0a37d0: ;
    return;
}

// [0x0a37f0..0x0a3860]
- (void)overlayDidTapMenuButton {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self sideBarComponent];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"customNaviButtonView", @"sideBarView"]];
    r3 = [UIControl class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, r1, @[@"customNaviButtonView", @"sideBarView"]);
    if (!(r4 & 1)) goto label_0x0a384c;
    r5 = [(id)r2 sendActionsForControlEvents:64];
    goto label_0x0a3854;

label_0x0a384c: ;
    r6 = [self overlayDidTapOpenSettings];

label_0x0a3854: ;
    return;
}

// [0x0a3860..0x0a3a20]
- (void)overlayDidTapInteractButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = [self cachedInteractChatItem];
    if (!r1) goto label_0x0a38bc;

label_0x0a388c: ;
    r2 = [(id)r1 nativeModel];
    if (!r2) goto label_0x0a3958;
    r3 = [self overlayDidSelectChatItem:r1];
    goto label_0x0a398c;
    r4 = [self overlayView];
    r5 = [(id)r4 store];
    r6 = [(id)r5 allItems];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x0a3938;

label_0x0a3900: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a3910;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x0a3910: ;
    r9 = [self isInteractNoticeChatItem:v8[0]];
    if ((r9 & 1)) goto label_0x0a3944;
    if ((0 + 1) < r7) goto label_0x0a3904;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x0a3900;
    goto label_0x0a3958;
    r11 = [self setCachedInteractChatItem:0];
    if (0) goto label_0x0a388c;

label_0x0a3958: ;
    r12 = [self openURLWithAWERouter:@"aweme://im/commentAtAddDigg?enter_from=message&enter_method=click_message_notification"];
    if ((r12 & 1)) goto label_0x0a3980;
    r13 = [self openURLWithAWERouter:@"aweme://im/newInteractionNotice"];
    if (!r13) goto label_0x0a39a4;

label_0x0a398c: ;
    r14 = [(id)v0 log:v2];
    if ((*stack_chk_guard) != v8) goto label_0x0a3a1c;
    return;

label_0x0a39a4: ;
    r15 = [self interactComponent];
    r16 = [TKKSRuntime safeObjectFrom:r15 selectors:@[@"interactListVC", @"interactListViewController"]];
    if (!r16) goto label_0x0a3a04;
    r17 = [TKKSRuntime safePerform:r16 selectorName:@"diggBtnClicked:" withObject:0];
    if (!(r17 & 1)) goto label_0x0a3a04;
    goto label_0x0a3a0c;

label_0x0a3a04: ;

label_0x0a3a0c: ;
    r18 = [TKKSRuntime log:v2];
    goto label_0x0a3990;

label_0x0a3a1c: ;

label_0x0a38bc: ;
label_0x0a3904: ;
label_0x0a3938: ;
label_0x0a3944: ;
label_0x0a3980: ;
label_0x0a3990: ;
    return;
}

// [0x0a3a20..0x0a3ba8]
- (void)overlayDidTapSearchButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2;
    r1 = [self searchComponent];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"searchView"]];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"onSearchEntryViewClickBlock"]];
    if (!r3) goto label_0x0a3abc;
    r4 = [TKKSRuntime safePerform:r2 selectorName:@"onSearchEntryViewClick:" withObject:0];
    if (!r4) goto label_0x0a3abc;
    goto label_0x0a3afc;

label_0x0a3abc: ;
    r5 = [self searchButtonComponent];
    r6 = [TKKSRuntime safePerformVoid:r5 selectorName:@"p_transferToIMSearch"];
    if (!r6) goto label_0x0a3b04;

label_0x0a3afc: ;
    r7 = [(id)v0 log:v2];
    goto label_0x0a3b9c;

label_0x0a3b04: ;
    r8 = [self searchComponent];
    r9 = [TKKSRuntime safeObjectFrom:r8 selectors:@[@"searchBarView"]];
    r10 = [UIControl class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r9 == 0) ? r2 : r9), r10, r8, @[@"searchBarView"]);
    if (!(r11 & 1)) goto label_0x0a3b58;
    r12 = [((r9 == 0) ? r2 : r9) allControlEvents];
    if (((r12 >> 6) & 1)) goto label_0x0a3b80;

label_0x0a3b58: ;
    r13 = [self openURLWithAWERouter:@"aweme://im/search"];
    goto label_0x0a3b94;

label_0x0a3b80: ;
    r14 = [((r9 == 0) ? r2 : r9) sendActionsForControlEvents:64];

label_0x0a3b94: ;
    r15 = [(id)v0 log:v2];

label_0x0a3b9c: ;
    return;
}

// [0x0a3ba8..0x0a3c44]
- (void)overlayDidTapPlusButton {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self plusButtonComponent];
    r2 = [TKKSRuntime safePerformVoid:r1 selectorName:@"p_didClickPlusButton"];
    if (!(r2 & 1)) goto label_0x0a3bf4;
    return;

label_0x0a3bf4: ;
    r3 = [self plusButtonComponent];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"barIconPlusButton", @"customNaviButtonView"]];
    r5 = [UIControl class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r3, @[@"barIconPlusButton", @"customNaviButtonView"]);
    if (!(r6 & 1)) goto label_0x0a3c38;
    r7 = [(id)r4 sendActionsForControlEvents:64];

label_0x0a3c38: ;
    return;
}

// [0x0a3c44..0x0a3c7c]
- (void)overlayDidUpdateStatusBarStyle {
    DYVal r1, r2, r3;
    r1 = [self messageTabVC];
    if (!r1) goto label_0x0a3c70;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0a3c70;
    r3 = [(id)r1 setNeedsStatusBarAppearanceUpdate];

label_0x0a3c70: ;
    return;
}

// [0x0a3c7c..0x0a3c90]
- (id)messageTabVC {
    return self->_messageTabVC;
}

// [0x0a3c90..0x0a3c94]
- (void)setMessageTabVC:(id)messageTabVC {
    self->_messageTabVC = messageTabVC;
    return;
}

// [0x0a3c94..0x0a3ca8]
- (id)chatListVC {
    return self->_chatListVC;
}

// [0x0a3ca8..0x0a3cac]
- (void)setChatListVC:(id)chatListVC {
    self->_chatListVC = chatListVC;
    return;
}

// [0x0a3cac..0x0a3cc0]
- (id)skylightDataComponent {
    return self->_skylightDataComponent;
}

// [0x0a3cc0..0x0a3cc4]
- (void)setSkylightDataComponent:(id)skylightDataComponent {
    self->_skylightDataComponent = skylightDataComponent;
    return;
}

// [0x0a3cc4..0x0a3cd8]
- (id)skylightViewComponent {
    return self->_skylightViewComponent;
}

// [0x0a3cd8..0x0a3cdc]
- (void)setSkylightViewComponent:(id)skylightViewComponent {
    self->_skylightViewComponent = skylightViewComponent;
    return;
}

// [0x0a3cdc..0x0a3cf0]
- (id)skylightInteractComponent {
    return self->_skylightInteractComponent;
}

// [0x0a3cf0..0x0a3cf4]
- (void)setSkylightInteractComponent:(id)skylightInteractComponent {
    self->_skylightInteractComponent = skylightInteractComponent;
    return;
}

// [0x0a3cf4..0x0a3d08]
- (id)skylightMomentComponent {
    return self->_skylightMomentComponent;
}

// [0x0a3d08..0x0a3d0c]
- (void)setSkylightMomentComponent:(id)skylightMomentComponent {
    self->_skylightMomentComponent = skylightMomentComponent;
    return;
}

// [0x0a3d0c..0x0a3d20]
- (id)interactComponent {
    return self->_interactComponent;
}

// [0x0a3d20..0x0a3d24]
- (void)setInteractComponent:(id)interactComponent {
    self->_interactComponent = interactComponent;
    return;
}

// [0x0a3d24..0x0a3d38]
- (id)plusButtonComponent {
    return self->_plusButtonComponent;
}

// [0x0a3d38..0x0a3d3c]
- (void)setPlusButtonComponent:(id)plusButtonComponent {
    self->_plusButtonComponent = plusButtonComponent;
    return;
}

// [0x0a3d3c..0x0a3d50]
- (id)searchComponent {
    return self->_searchComponent;
}

// [0x0a3d50..0x0a3d54]
- (void)setSearchComponent:(id)searchComponent {
    self->_searchComponent = searchComponent;
    return;
}

// [0x0a3d54..0x0a3d68]
- (id)searchButtonComponent {
    return self->_searchButtonComponent;
}

// [0x0a3d68..0x0a3d6c]
- (void)setSearchButtonComponent:(id)searchButtonComponent {
    self->_searchButtonComponent = searchButtonComponent;
    return;
}

// [0x0a3d6c..0x0a3d80]
- (id)sideBarComponent {
    return self->_sideBarComponent;
}

// [0x0a3d80..0x0a3d84]
- (void)setSideBarComponent:(id)sideBarComponent {
    self->_sideBarComponent = sideBarComponent;
    return;
}

// [0x0a3d84..0x0a3d88]
- (id)cachedInteractChatItem {
    return self->_cachedInteractChatItem;
}

// [0x0a3d88..0x0a3da4]
- (void)setCachedInteractChatItem:(id)cachedInteractChatItem {
    self->_cachedInteractChatItem = cachedInteractChatItem;
    return;
}

// [0x0a3da4..0x0a3da8]
- (id)overlayView {
    return self->_overlayView;
}

// [0x0a3da8..0x0a3dc4]
- (void)setOverlayView:(id)overlayView {
    self->_overlayView = overlayView;
    return;
}

// [0x0a3dc4..0x0a3dc8]
- (id)todayFormatter {
    return self->_todayFormatter;
}

// [0x0a3dc8..0x0a3de4]
- (void)setTodayFormatter:(id)todayFormatter {
    self->_todayFormatter = todayFormatter;
    return;
}

// [0x0a3de4..0x0a3de8]
- (id)dayFormatter {
    return self->_dayFormatter;
}

// [0x0a3de8..0x0a3e04]
- (void)setDayFormatter:(id)dayFormatter {
    self->_dayFormatter = dayFormatter;
    return;
}

// [0x0a3e04..0x0a3e08]
- (BOOL)syncScheduled {
    return self->_syncScheduled;
}

// [0x0a3e08..0x0a3e0c]
- (void)setSyncScheduled:(BOOL)syncScheduled {
    self->_syncScheduled = syncScheduled;
    return;
}

// [0x0a3e0c..0x0a3e10]
- (BOOL)skylightSyncScheduled {
    return self->_skylightSyncScheduled;
}

// [0x0a3e10..0x0a3e14]
- (void)setSkylightSyncScheduled:(BOOL)skylightSyncScheduled {
    self->_skylightSyncScheduled = skylightSyncScheduled;
    return;
}

// [0x0a3e14..0x0a3e18]
- (id)dailyRecoveryTimer {
    return self->_dailyRecoveryTimer;
}

// [0x0a3e18..0x0a3e34]
- (void)setDailyRecoveryTimer:(id)dailyRecoveryTimer {
    self->_dailyRecoveryTimer = dailyRecoveryTimer;
    return;
}

// [0x0a3e34..0x0a3e38]
- (NSUInteger)dailyRecoveryAttempt {
    return self->_dailyRecoveryAttempt;
}

// [0x0a3e38..0x0a3e3c]
- (void)setDailyRecoveryAttempt:(NSUInteger)dailyRecoveryAttempt {
    self->_dailyRecoveryAttempt = dailyRecoveryAttempt;
    return;
}

// [0x0a3e3c..0x0a3e40]
- (id)pendingDailyOwners {
    return self->_pendingDailyOwners;
}

// [0x0a3e40..0x0a3e44]
- (void)setPendingDailyOwners:(id)pendingDailyOwners {
    self->_pendingDailyOwners = pendingDailyOwners;
    return;
}

// [0x0a3e44..0x0a3e4c]
- (double)dailyReductionTime {
    return self->_dailyReductionTime;
}

// [0x0a3e4c..0x0a3e54]
- (void)setDailyReductionTime:(double)dailyReductionTime {
    self->_dailyReductionTime = dailyReductionTime;
    return;
}

// [0x0a3e54..0x0a3e58]
- (NSUInteger)dailySnapshotGeneration {
    return self->_dailySnapshotGeneration;
}

// [0x0a3e58..0x0a3e5c]
- (void)setDailySnapshotGeneration:(NSUInteger)dailySnapshotGeneration {
    self->_dailySnapshotGeneration = dailySnapshotGeneration;
    return;
}

// [0x0a3e5c..0x0a3e60]
- (id)storyExpiryTimer {
    return self->_storyExpiryTimer;
}

// [0x0a3e60..0x0a3e7c]
- (void)setStoryExpiryTimer:(id)storyExpiryTimer {
    self->_storyExpiryTimer = storyExpiryTimer;
    return;
}

// [0x0a3e7c..0x0a3e80]
- (id)lastDailyTapID {
    return self->_lastDailyTapID;
}

// [0x0a3e80..0x0a3e84]
- (void)setLastDailyTapID:(id)lastDailyTapID {
    self->_lastDailyTapID = lastDailyTapID;
    return;
}

// [0x0a3e84..0x0a3e9c]
- (id)dailySyncNotice {
    return self->_dailySyncNotice;
}

// [0x0a3e9c..0x0a3ea0]
- (void)setDailySyncNotice:(id)dailySyncNotice {
    self->_dailySyncNotice = dailySyncNotice;
    return;
}

// [0x0a3ea0..0x0a3ea4]
- (double)lastDailyTapTime {
    return self->_lastDailyTapTime;
}

// [0x0a3ea4..0x0a3ea8]
- (void)setLastDailyTapTime:(double)lastDailyTapTime {
    self->_lastDailyTapTime = lastDailyTapTime;
    return;
}

// [0x0a3ea8..0x0a3eac]
- (BOOL)hasRequestedLoadMore {
    return self->_hasRequestedLoadMore;
}

// [0x0a3eac..0x0a3eb0]
- (void)setHasRequestedLoadMore:(BOOL)hasRequestedLoadMore {
    self->_hasRequestedLoadMore = hasRequestedLoadMore;
    return;
}

// [0x0a3eb0..0x0a3eb4]
- (NSInteger)autoLoadMoreSteps {
    return self->_autoLoadMoreSteps;
}

// [0x0a3eb4..0x0a3eb8]
- (void)setAutoLoadMoreSteps:(NSInteger)autoLoadMoreSteps {
    self->_autoLoadMoreSteps = autoLoadMoreSteps;
    return;
}

// [0x0a3eb8..0x0a3ebc]
- (NSUInteger)lastLoadMoreChatCount {
    return self->_lastLoadMoreChatCount;
}

// [0x0a3ebc..0x0a3ec0]
- (void)setLastLoadMoreChatCount:(NSUInteger)lastLoadMoreChatCount {
    self->_lastLoadMoreChatCount = lastLoadMoreChatCount;
    return;
}

// [0x0a3ec0..0x0a3ec4]
- (NSInteger)lastLoadMoreNativeRows {
    return self->_lastLoadMoreNativeRows;
}

// [0x0a3ec4..0x0a3ec8]
- (void)setLastLoadMoreNativeRows:(NSInteger)lastLoadMoreNativeRows {
    self->_lastLoadMoreNativeRows = lastLoadMoreNativeRows;
    return;
}

// [0x0a3ec8..0x0a3ecc]
- (NSInteger)stagnantLoadMoreRounds {
    return self->_stagnantLoadMoreRounds;
}

// [0x0a3ecc..0x0a3ed0]
- (void)setStagnantLoadMoreRounds:(NSInteger)stagnantLoadMoreRounds {
    self->_stagnantLoadMoreRounds = stagnantLoadMoreRounds;
    return;
}

// [0x0a3ed0..0x0a3ed4]
- (BOOL)deepLoadAllManualMode {
    return self->_deepLoadAllManualMode;
}

// [0x0a3ed4..0x0a3ed8]
- (void)setDeepLoadAllManualMode:(BOOL)deepLoadAllManualMode {
    self->_deepLoadAllManualMode = deepLoadAllManualMode;
    return;
}

// [0x0a3ed8..0x0a3edc]
- (BOOL)autoPrefetchCompletedOnce {
    return self->_autoPrefetchCompletedOnce;
}

// [0x0a3edc..0x0a3ee0]
- (void)setAutoPrefetchCompletedOnce:(BOOL)autoPrefetchCompletedOnce {
    self->_autoPrefetchCompletedOnce = autoPrefetchCompletedOnce;
    return;
}

// [0x0a3ee0..0x0a3ee4]
- (double)lastAutoPrefetchStart {
    return self->_lastAutoPrefetchStart;
}

// [0x0a3ee4..0x0a3ee8]
- (void)setLastAutoPrefetchStart:(double)lastAutoPrefetchStart {
    self->_lastAutoPrefetchStart = lastAutoPrefetchStart;
    return;
}

// [0x0a3ee8..0x0a3eec]
- (double)lastPrefetchFinishedAt {
    return self->_lastPrefetchFinishedAt;
}

// [0x0a3eec..0x0a3ef0]
- (void)setLastPrefetchFinishedAt:(double)lastPrefetchFinishedAt {
    self->_lastPrefetchFinishedAt = lastPrefetchFinishedAt;
    return;
}

// [0x0a3ef0..0x0a3ef4]
- (id)activeLoginUID {
    return self->_activeLoginUID;
}

// [0x0a3ef4..0x0a3efc]
- (void)setActiveLoginUID:(id)activeLoginUID {
    self->_activeLoginUID = activeLoginUID;
    return;
}

// [0x0a3efc..0x0a3f04]
- (CGPoint)savedNativeTableOffset {
    return self->_savedNativeTableOffset;
}

// [0x0a3f04..0x0a3f0c]
- (void)setSavedNativeTableOffset:(CGPoint)savedNativeTableOffset {
    self->_savedNativeTableOffset = savedNativeTableOffset;
    return;
}

// [0x0a3f0c..0x0a3f10]
- (id)accumulatedChatsById {
    return self->_accumulatedChatsById;
}

// [0x0a3f10..0x0a3f30]
- (void)setAccumulatedChatsById:(id)accumulatedChatsById {
    *(self + 0x110) = accumulatedChatsById;
    return;
}

// [0x0a3f30..0x0a3f34]
- (id)accumulatedChatOrder {
    return self->_accumulatedChatOrder;
}

// [0x0a3f34..0x0a3f50]
- (void)setAccumulatedChatOrder:(id)accumulatedChatOrder {
    self->_accumulatedChatOrder = accumulatedChatOrder;
    return;
}

// [0x0a3f50..0x0a3f54]
- (id)readMarkers {
    return self->_readMarkers;
}

// [0x0a3f54..0x0a3f74]
- (void)setReadMarkers:(id)readMarkers {
    *(self + 0x120) = readMarkers;
    return;
}

// [0x0a3f74..0x0a3f78]
- (id)readMarkersLoadedUID {
    return self->_readMarkersLoadedUID;
}

// [0x0a3f78..0x0a3f80]
- (void)setReadMarkersLoadedUID:(id)readMarkersLoadedUID {
    self->_readMarkersLoadedUID = readMarkersLoadedUID;
    return;
}

// [0x0a3f80..0x0a3f84]
- (id)changedUnreadModels {
    return self->_changedUnreadModels;
}

// [0x0a3f84..0x0a3fa4]
- (void)setChangedUnreadModels:(id)changedUnreadModels {
    *(self + 0x130) = changedUnreadModels;
    return;
}

// [0x0a3fa4..0x0a3fa8]
- (id)lastChatSnapshotSignature {
    return self->_lastChatSnapshotSignature;
}

// [0x0a3fa8..0x0a3fb0]
- (void)setLastChatSnapshotSignature:(id)lastChatSnapshotSignature {
    self->_lastChatSnapshotSignature = lastChatSnapshotSignature;
    return;
}

// [0x0a3fb0..0x0a3fb4]
- (id)lastOrbitSnapshotSignature {
    return self->_lastOrbitSnapshotSignature;
}

// [0x0a3fb4..0x0a3fbc]
- (void)setLastOrbitSnapshotSignature:(id)lastOrbitSnapshotSignature {
    self->_lastOrbitSnapshotSignature = lastOrbitSnapshotSignature;
    return;
}

// [0x0a3fbc..0x0a3fc0]
- (id)lastDailySnapshotSignature {
    return self->_lastDailySnapshotSignature;
}

// [0x0a3fc0..0x0a3fc8]
- (void)setLastDailySnapshotSignature:(id)lastDailySnapshotSignature {
    self->_lastDailySnapshotSignature = lastDailySnapshotSignature;
    return;
}

// [0x0a3fc8..0x0a3fcc]
- (NSUInteger)pendingEmptySyncGeneration {
    return self->_pendingEmptySyncGeneration;
}

// [0x0a3fcc..0x0a3fd4]
- (void)setPendingEmptySyncGeneration:(NSUInteger)pendingEmptySyncGeneration {
    self->_pendingEmptySyncGeneration = pendingEmptySyncGeneration;
    return;
}

// [0x0a3fd4..0x0a3fd8]
- (BOOL)confirmedEmptyChatList {
    return self->_confirmedEmptyChatList;
}

// [0x0a3fd8..0x0a3fdc]
- (void)setConfirmedEmptyChatList:(BOOL)confirmedEmptyChatList {
    self->_confirmedEmptyChatList = confirmedEmptyChatList;
    return;
}

// [0x0a3fdc..0x0a3fe0]
- (id)cachedStatusShortcutIcon {
    return self->_cachedStatusShortcutIcon;
}

// [0x0a3fe0..0x0a4000]
- (void)setCachedStatusShortcutIcon:(id)cachedStatusShortcutIcon {
    *(self + 0x158) = cachedStatusShortcutIcon;
    return;
}

// [0x0a4000..0x0a4004]
- (id)cachedDailyShortcutIcon {
    return self->_cachedDailyShortcutIcon;
}

// [0x0a4004..0x0a4024]
- (void)setCachedDailyShortcutIcon:(id)cachedDailyShortcutIcon {
    *(self + 0x160) = cachedDailyShortcutIcon;
    return;
}

// [0x0a4024..0x0a4028]
- (id)streakCacheBySessionId {
    return self->_streakCacheBySessionId;
}

// [0x0a4028..0x0a4048]
- (void)setStreakCacheBySessionId:(id)streakCacheBySessionId {
    *(self + 0x168) = streakCacheBySessionId;
    return;
}

// [0x0a4048..0x0a4060]
- (id)nativeSkylightView {
    return self->_nativeSkylightView;
}

// [0x0a4060..0x0a4064]
- (void)setNativeSkylightView:(id)nativeSkylightView {
    self->_nativeSkylightView = nativeSkylightView;
    return;
}

// [0x0a4064..0x0a407c]
- (id)nativeSkylightCollectionView {
    return self->_nativeSkylightCollectionView;
}

// [0x0a407c..0x0a4088]
- (void)setNativeSkylightCollectionView:(id)nativeSkylightCollectionView {
    self->_nativeSkylightCollectionView = nativeSkylightCollectionView;
    return;
}

// [0x0a4088..0x0a408c]
- (BOOL)nativeSkylightMounted {
    return self->_nativeSkylightMounted;
}

// [0x0a408c..0x0a4090]
- (void)setNativeSkylightMounted:(BOOL)nativeSkylightMounted {
    self->_nativeSkylightMounted = nativeSkylightMounted;
    return;
}

// [0x0a4090..0x0a4094]
- (BOOL)nativeSkylightRestoring {
    return self->_nativeSkylightRestoring;
}

// [0x0a4094..0x0a4098]
- (void)setNativeSkylightRestoring:(BOOL)nativeSkylightRestoring {
    self->_nativeSkylightRestoring = nativeSkylightRestoring;
    return;
}

// [0x0a4098..0x0a40a0]
- (double)nativeSkylightNaturalHeight {
    return self->_nativeSkylightNaturalHeight;
}

// [0x0a40a0..0x0a40a8]
- (void)setNativeSkylightNaturalHeight:(double)nativeSkylightNaturalHeight {
    self->_nativeSkylightNaturalHeight = nativeSkylightNaturalHeight;
    return;
}

// [0x0a40a8..0x0a40b4]
- (CGRect)nativeSkylightOrigFrame {
    return self->_nativeSkylightOrigFrame;
}

// [0x0a40b4..0x0a40c0]
- (void)setNativeSkylightOrigFrame:(CGRect)nativeSkylightOrigFrame {
    self->_nativeSkylightOrigFrame = nativeSkylightOrigFrame;
    return;
}

// [0x0a40c0..0x0a40c4]
- (BOOL)nativeSkylightOrigTranslatesMask {
    return self->_nativeSkylightOrigTranslatesMask;
}

// [0x0a40c4..0x0a40c8]
- (void)setNativeSkylightOrigTranslatesMask:(BOOL)nativeSkylightOrigTranslatesMask {
    self->_nativeSkylightOrigTranslatesMask = nativeSkylightOrigTranslatesMask;
    return;
}

// [0x0a40c8..0x0a40d0]
- (NSUInteger)nativeSkylightOrigAutoresizing {
    return self->_nativeSkylightOrigAutoresizing;
}

// [0x0a40d0..0x0a40d8]
- (void)setNativeSkylightOrigAutoresizing:(NSUInteger)nativeSkylightOrigAutoresizing {
    self->_nativeSkylightOrigAutoresizing = nativeSkylightOrigAutoresizing;
    return;
}

// [0x0a40d8..0x0a40dc]
- (id)nativeSkylightOrigBgColor {
    return self->_nativeSkylightOrigBgColor;
}

// [0x0a40dc..0x0a40fc]
- (void)setNativeSkylightOrigBgColor:(id)nativeSkylightOrigBgColor {
    *(self + 0x190) = nativeSkylightOrigBgColor;
    return;
}

// [0x0a40fc..0x0a4100]
- (BOOL)nativeSkylightWasTableHeader {
    return self->_nativeSkylightWasTableHeader;
}

// [0x0a4100..0x0a4104]
- (void)setNativeSkylightWasTableHeader:(BOOL)nativeSkylightWasTableHeader {
    self->_nativeSkylightWasTableHeader = nativeSkylightWasTableHeader;
    return;
}

// [0x0a4104..0x0a411c]
- (id)nativeSkylightOrigTable {
    return self->_nativeSkylightOrigTable;
}

// [0x0a411c..0x0a4128]
- (void)setNativeSkylightOrigTable:(id)nativeSkylightOrigTable {
    self->_nativeSkylightOrigTable = nativeSkylightOrigTable;
    return;
}

// [0x0a4128..0x0a4140]
- (id)nativeSkylightOrigSuperview {
    return self->_nativeSkylightOrigSuperview;
}

// [0x0a4140..0x0a4144]
- (void)setNativeSkylightOrigSuperview:(id)nativeSkylightOrigSuperview {
    self->_nativeSkylightOrigSuperview = nativeSkylightOrigSuperview;
    return;
}

// [0x0a4144..0x0a4148]
- (id)nativeSkylightHeaderPlaceholder {
    return self->_nativeSkylightHeaderPlaceholder;
}

// [0x0a4148..0x0a4168]
- (void)setNativeSkylightHeaderPlaceholder:(id)nativeSkylightHeaderPlaceholder {
    *(self + 0x1a8) = nativeSkylightHeaderPlaceholder;
    return;
}

// [0x0a4168..0x0a416c]
- (id)nativeSkylightPausedConstraints {
    return self->_nativeSkylightPausedConstraints;
}

// [0x0a416c..0x0a418c]
- (void)setNativeSkylightPausedConstraints:(id)nativeSkylightPausedConstraints {
    *(self + 0x1b0) = nativeSkylightPausedConstraints;
    return;
}

// [0x0a418c..0x0a4190]
- (id)lastSkylightStyleStamp {
    return self->_lastSkylightStyleStamp;
}

// [0x0a4190..0x0a4198]
- (void)setLastSkylightStyleStamp:(id)lastSkylightStyleStamp {
    self->_lastSkylightStyleStamp = lastSkylightStyleStamp;
    return;
}

// [0x0a4198..0x0a41a0]
- (double)lastNativeSkylightRefreshReq {
    return self->_lastNativeSkylightRefreshReq;
}

// [0x0a41a0..0x0a41a8]
- (void)setLastNativeSkylightRefreshReq:(double)lastNativeSkylightRefreshReq {
    self->_lastNativeSkylightRefreshReq = lastNativeSkylightRefreshReq;
    return;
}

// [0x0a41a8..0x0a41b0]
- (double)nativeSkylightSavedOffsetX {
    return self->_nativeSkylightSavedOffsetX;
}

// [0x0a41b0..0x0a41b8]
- (void)setNativeSkylightSavedOffsetX:(double)nativeSkylightSavedOffsetX {
    self->_nativeSkylightSavedOffsetX = nativeSkylightSavedOffsetX;
    return;
}

// [0x0a41b8..0x0a41bc]
- (BOOL)nativeSkylightHasSavedOffset {
    return self->_nativeSkylightHasSavedOffset;
}

// [0x0a41bc..0x0a41c0]
- (void)setNativeSkylightHasSavedOffset:(BOOL)nativeSkylightHasSavedOffset {
    self->_nativeSkylightHasSavedOffset = nativeSkylightHasSavedOffset;
    return;
}

// [0x0a41c0..0x0a41c4]
- (BOOL)nativeSkylightAllowRefresh {
    return self->_nativeSkylightAllowRefresh;
}

// [0x0a41c4..0x0a41c8]
- (void)setNativeSkylightAllowRefresh:(BOOL)nativeSkylightAllowRefresh {
    self->_nativeSkylightAllowRefresh = nativeSkylightAllowRefresh;
    return;
}

// [0x0a41c8..0x0a41d0]
- (double)nativeSkylightLockUntil {
    return self->_nativeSkylightLockUntil;
}

// [0x0a41d0..0x0a41d8]
- (void)setNativeSkylightLockUntil:(double)nativeSkylightLockUntil {
    self->_nativeSkylightLockUntil = nativeSkylightLockUntil;
    return;
}

// [0x0a41d8..0x0a42dc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x0a7998..0x0a79e4]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d010 != -1) goto label_0x0a79cc;

label_0x0a79b4: ;
    return g_data_0x88d008;

label_0x0a79cc: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d010, __global_block_0x0a79e4);
    goto label_0x0a79b4;
    return (id)DYVal();
}

@end
