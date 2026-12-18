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
    r1 = DYMsg(arg0[0x20], @selector(lastDailyTapTime));
    if (d0 != arg0[0x30]) goto label_0x0a439c;
    r2 = DYMsg(arg0[0x20], @selector(overlayView));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x0a4348;
    r4 = DYMsg(arg0[0x20], @selector(overlayView));
    r5 = DYMsg(r4, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x0a4354;

label_0x0a4348: ;
    return r2;

label_0x0a4354: ;
    r6 = DYMsg(arg0[0x20], @selector(tkks_currentOpenSignature));
    r7 = DYMsg(r6, @selector(isEqualToString:), arg0[0x28]);
    if (!r7) goto label_0x0a439c;
    return DYMsg(arg0[0x20], @selector(openDailyCamera));

label_0x0a439c: ;
    return v0;
}

// [0x0a43a4..0x0a43a8]
DYVal hook_or_fn_0x0a43a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"currentLoginUser"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r2, @[@"uid", @"userID"]);
    r4 = DYMsg(r3, @selector(length));
    return ((r4 == 0) ? DYVal(0 ) : DYVal(r3));
}

// [0x0a4490..0x0a4588]
DYVal hook_or_fn_0x0a4490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x0a44f0;
    r2 = DYMsg(arg0, @selector(hasPrefix:), @"0:1:");
    if (!r2) goto label_0x0a44f0;
    r3 = DYMsg(arg0, @selector(componentsSeparatedByString:), @":");
    r4 = DYMsg(r3, @selector(count));
    if (r4 >= 4) goto label_0x0a44f8;
    goto label_0x0a4570;

label_0x0a44f0: ;
    goto label_0x0a4574;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 2);
    r6 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 3);
    r7 = DYMsg(arg1, @selector(length));
    if (!r7) goto label_0x0a4564;
    r8 = DYMsg(r5, @selector(isEqualToString:), arg1);
    if (!r8) goto label_0x0a4540;
    r9 = hook_or_fn_0x0a4588(r6, arg1);
    if ((r9 & 1)) goto label_0x0a455c;
    r10 = DYMsg(r6, @selector(isEqualToString:), arg1);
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
    r1 = DYMsg(arg0, @selector(length));
    if (r1 < 4) goto label_0x0a45b0;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 <= 24) goto label_0x0a45b8;

label_0x0a45b0: ;
    goto label_0x0a45dc;

label_0x0a45b8: ;
    if (g_data_0x88d030 != -1) goto label_0x0a45ec;

label_0x0a45c8: ;
    r3 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), g_data_0x88d028);
    return (r3 == 9223372036854775807);

label_0x0a45ec: ;
    r4 = DYCallSDK(dispatch_once, 0x88d030, __global_block_0x0a4604);
    goto label_0x0a45c8;

label_0x0a45dc: ;
    return (DYVal)DYVal();
}

// [0x0a4604..0x0a4654] // GlobalBlock struct @ 0x73c7c8 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x0a4604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r2 = DYMsg(r1, @selector(invertedSet));
    g_data_0x88d028 = r2;
    return r1;
}

// [0x0a4654..0x0a4708] // Refs: NSDate
DYVal hook_or_fn_0x0a4654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0a4694;
    r1 = hook_or_fn_0x0a4bb0(arg0, @[@"isExpired", @"expired"], arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!(r2 & 1)) goto label_0x0a469c;

label_0x0a4694: ;
    goto label_0x0a46f8;

label_0x0a469c: ;
    r3 = hook_or_fn_0x0a4ce4(arg0, @[@"expireTime", @"expireAt", @"expirationTime", @"expireTimestamp"]);
    if (d0 <= 0.0) goto label_0x0a46f0;
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r4, @selector(timeIntervalSince1970));
    if (d8 <= d9) goto label_0x0a4694;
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0a47d4;
    r3 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0a47c8;

label_0x0a4748: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a4758;
    r4 = DYCallSDK(objc_enumerationMutation, arg1);
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, (*DYVal(v8))[0]);
    if (!(r7 & 1)) goto label_0x0a4798;
    r8 = DYMsg(r5, @selector(stringValue));

label_0x0a4798: ;
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x0a47b0;
    r11 = DYMsg(r8, @selector(length));
    if (r11) goto label_0x0a47f0;
    if ((0 + 1) < r3) goto label_0x0a474c;
    r12 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x0a4748;
    goto label_0x0a47f4;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, arg1);
    goto label_0x0a47f4;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0a4810;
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
    r2 = DYMsg(r1, @selector(length));
    if (r2) goto label_0x0a4888;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"awemeModel", @"aweme"]);
    r4 = hook_or_fn_0x0a4708(r3, @[@"awemeID", @"awemeId", @"itemID", @"itemId"], arg0, @[@"awemeModel", @"aweme"]);

label_0x0a4888: ;
    r5 = DYMsg(r4, @selector(isEqualToString:), @"0");
    return ((r5 != 0) ? DYVal(0 ) : DYVal(r4));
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
    r4 = DYMsg(r1, @selector(length));
    if (!r4) goto label_0x0a4968;
    r5 = DYMsg(arg1, @selector(uid));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x0a4964;
    r7 = DYMsg(arg1, @selector(uid));
    r8 = DYMsg(r1, @selector(isEqualToString:), r7);
    if (r8) goto label_0x0a4968;
    goto label_0x0a49ac;
    r9 = DYMsg(r2, @selector(length));
    if (!r9) goto label_0x0a49b8;
    r10 = DYMsg(arg1, @selector(secUid));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x0a49b4;
    r12 = DYMsg(arg1, @selector(secUid));
    r13 = DYMsg(r2, @selector(isEqualToString:), r12);
    if (r13) goto label_0x0a49b8;

label_0x0a49ac: ;
    goto label_0x0a4a00;

label_0x0a49b8: ;
    r14 = DYMsg(arg1, @selector(storyID));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x0a49f8;
    r16 = DYMsg(r3, @selector(length));
    if (!r16) goto label_0x0a49f8;
    r17 = DYMsg(arg1, @selector(storyID));
    r18 = DYMsg(r3, @selector(isEqualToString:), r17);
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
    r1 = DYCallSDK(NSSelectorFromString, @"canResponseSelectCellWithRingInfo:", arg1, arg2, arg3);
    if (!arg1) goto label_0x0a4ab0;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0a4ab0;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != 3) goto label_0x0a4a94;
    r5 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r5)) != 64) goto label_0x0a4a94;
    r6 = DYMsg(r3, @selector(methodReturnType));
    r7 = DYCallSDK(memchr, "BcC", (*DYVal(r6)), 4, arg3);
    if (!r7) goto label_0x0a4a94;
    r8 = DYMsg(arg0, r1, arg1);
    goto label_0x0a4a98;

label_0x0a4a94: ;
    goto label_0x0a4ab4;
    if (w1 != 1) goto label_0x0a4ac8;
    r9 = DYCallSDK(objc_begin_catch, r3);
    r10 = DYCallSDK(objc_end_catch, r9);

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
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0a4b90;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x0a4b68;
    r4 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r4)) != 0x76) goto label_0x0a4b68;
    r5 = DYMsg(r3, @selector(numberOfArguments));
    if (r5 != 2) goto label_0x0a4b3c;
    r6 = DYMsg(arg0, r1, r1);

label_0x0a4b34: ;
    goto label_0x0a4b6c;
    r7 = DYMsg(r3, @selector(numberOfArguments));
    if (r7 != 3) goto label_0x0a4b68;
    r8 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r8)) != 64) goto label_0x0a4b68;
    r9 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 2);
    if (r9[0x1] != 63) goto label_0x0a4b74;

label_0x0a4b68: ;
    goto label_0x0a4b94;
    r10 = DYMsg(arg0, 0, arg2);
    goto label_0x0a4b34;
    if (0 != 1) goto label_0x0a4bac;
    r11 = DYCallSDK(objc_begin_catch, r10, 0, arg2);
    r12 = DYCallSDK(objc_end_catch, r11, 0, arg2);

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
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x0a4cb8;

label_0x0a4bf4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0a4c04;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0a4c30;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    goto label_0x0a4c50;
    r6 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0], r3, (*DYVal(v8))[0]);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, (*DYVal(v8))[0]);
    if (!(r7 & 1)) goto label_0x0a4c58;
    r8 = DYMsg(arg0, @selector(valueForKey:), (*DYVal(v8))[0]);

label_0x0a4c50: ;
    goto label_0x0a4c5c;

label_0x0a4c58: ;

label_0x0a4c5c: ;
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x0a4c88;
    r11 = DYMsg(0, @selector(isEqual:), kCFBooleanTrue);
    if ((r11 & 1)) goto label_0x0a4cbc;
    r12 = DYMsg(0, @selector(isEqual:), kCFBooleanFalse);
    if ((r12 & 1)) goto label_0x0a4cbc;
    if ((0 + 1) < r1) goto label_0x0a4bf8;
    goto label_0x0a4cac;
    if (r9 != 1) goto label_0x0a4ce0;
    r13 = DYCallSDK(objc_begin_catch, 0, r9, kCFBooleanFalse);
    r14 = DYCallSDK(objc_end_catch, r13, r9, kCFBooleanFalse);
    goto label_0x0a4c8c;
    r15 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r15) goto label_0x0a4bf4;

label_0x0a4cb8: ;
    if (stack_chk_guard != v8) goto label_0x0a4cdc;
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
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x0a4e34;

label_0x0a4d3c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0a4d50;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0a4d7c;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    goto label_0x0a4d9c;
    r6 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0], r3, (*DYVal(v8))[0]);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, (*DYVal(v8))[0]);
    if (!(r7 & 1)) goto label_0x0a4da4;
    r8 = DYMsg(arg0, @selector(valueForKey:), (*DYVal(v8))[0]);

label_0x0a4d9c: ;
    goto label_0x0a4da8;

label_0x0a4da4: ;

label_0x0a4da8: ;
    r9 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x0a4dc8;
    r11 = DYMsg(0, @selector(timeIntervalSince1970));
    goto label_0x0a4e3c;

label_0x0a4dc8: ;
    r12 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(doubleValue));
    if (!(r12 & 1)) goto label_0x0a4e00;
    r13 = DYMsg(0, @selector(doubleValue));
    if (d8 <= d11) goto label_0x0a4e00;
    if (d8 == inf) goto label_0x0a4e00;
    if (d8 > inf) goto label_0x0a4e00;
    goto label_0x0a4e40;
    if ((0 + 1) < r1) goto label_0x0a4d44;
    goto label_0x0a4e28;
    goto label_0x0a4e14;

label_0x0a4e14: ;
    if (w1 != 1) goto label_0x0a4e74;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);
    goto label_0x0a4e04;
    r16 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x0a4d3c;

label_0x0a4e34: ;
    goto label_0x0a4e44;

label_0x0a4e3c: ;
    if (stack_chk_guard != v8) goto label_0x0a4e70;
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
    r1 = DYMsg(arg0, @selector(nativeCellVM));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"model"]);
    if (!r2) goto label_0x0a4ed4;
    goto label_0x0a4ee8;

label_0x0a4ed4: ;
    r3 = DYMsg(arg0, @selector(nativeCellVM));
    r4 = DYMsg(arg0, @selector(nativeCellVM));
    r5 = DYMsg(arg0, @selector(nativeModel));
    r6 = hook_or_fn_0x0a58d0(r3, r4, r5);
    if (!r6) goto label_0x0a4fd8;
    r7 = hook_or_fn_0x0a5a24(r3, r4, r5);
    r8 = DYMsg(arg0, @selector(nativeCellVM));
    if (r3 == r8) goto label_0x0a4f6c;
    r9 = hook_or_fn_0x0a5b90(r7, r4, r5);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x0a4fe0;

label_0x0a4f70: ;
    r11 = hook_or_fn_0x0a5b90(r7);
    r12 = hook_or_fn_0x0a5b9c(r7);
    r13 = DYMsg(r11, @selector(length));
    if (!r13) goto label_0x0a5034;
    r14 = DYMsg(arg0, @selector(uid));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x0a5030;
    r16 = DYMsg(arg0, @selector(uid));
    r17 = DYMsg(r11, @selector(isEqualToString:), r16);
    if (r17) goto label_0x0a5034;
    goto label_0x0a5078;

label_0x0a4fd8: ;
    goto label_0x0a50d4;

label_0x0a4fe0: ;
    r18 = hook_or_fn_0x0a5b9c(r7);
    r19 = DYMsg(r18, @selector(length));
    if (r19) goto label_0x0a4f70;
    r20 = DYMsg(arg0, @selector(nativeCellVM));
    r21 = hook_or_fn_0x0a5a24(r20);
    goto label_0x0a4f68;
    r22 = DYMsg(r7, @selector(length));
    if (!r22) goto label_0x0a5084;
    r23 = DYMsg(arg0, @selector(secUid));
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x0a5080;
    r25 = DYMsg(arg0, @selector(secUid));
    r26 = DYMsg(r7, @selector(isEqualToString:), r25);
    if (r26) goto label_0x0a5084;

label_0x0a5078: ;
    goto label_0x0a50c8;

label_0x0a5084: ;
    r27 = DYMsg(arg0, @selector(storyExpiresAt));
    if (d0 == 0.0) goto label_0x0a50c4;
    r28 = DYMsg(arg0, @selector(storyExpiresAt));
    r29 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r30 = DYMsg(r29, @selector(timeIntervalSince1970));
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
    r1 = DYMsg(arg1, @selector(nativeCellVM));
    if (!r1) goto label_0x0a5198;
    r2 = DYMsg(arg1, @selector(nativeModel));
    if (!r2) goto label_0x0a5198;
    if (!arg0) goto label_0x0a51a0;
    r3 = DYMsg(arg1, @selector(nativeCellVM));
    r4 = DYMsg(arg1, @selector(nativeModel));
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 3);
    goto label_0x0a51e8;

label_0x0a5198: ;
    goto label_0x0a5610;

label_0x0a51a0: ;
    r6 = DYMsg(arg1, @selector(nativeCellVM));
    r7 = DYMsg(arg1, @selector(nativeModel));
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 2);
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a8, 16);
    if (!r9) goto label_0x0a526c;

label_0x0a521c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a522c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x0a522c: ;
    r11 = hook_or_fn_0x0a4acc(v8[0], @"didTapAvatar", 0);
    if ((r11 & 1)) goto label_0x0a5514;
    r12 = hook_or_fn_0x0a4acc(v8[0], @"didClickAvatar", 0);
    if ((r12 & 1)) goto label_0x0a5514;
    if ((0 + 1) < r9) goto label_0x0a5220;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a8, 16);
    if (r13) goto label_0x0a521c;
    r14 = DYMsg(arg0, @selector(contentView));
    r15 = DYMsg(r14, @selector(subviews));
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), ((r15 == 0) ? DYVal(NSArray0__struct ) : DYVal(r15)));
    r17 = DYMsg(r16, @selector(count));
    if (0 >= r17) goto label_0x0a5520;
    if (0 > 0x5f) goto label_0x0a5520;
    r18 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(r18, @selector(isHidden));
    if ((r19 & 1)) goto label_0x0a5508;
    r20 = DYMsg(r18, @selector(alpha));
    if (d0 > 0.05) goto label_0x0a5508;
    r21 = DYMsg(r18, @selector(subviews));
    r22 = DYMsg(r16, @selector(addObjectsFromArray:), r21);
    r23 = DYMsg(r18, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23, @"didClickAvatar", r21, &local_0x2a8);
    r25 = DYMsg(r24, @selector(lowercaseString));
    r26 = DYMsg(r18, @selector(bounds));
    r27 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r18, r27, r21, &local_0x2a8);
    if (((d8 > 100) ? 0 : (d8 >= 34)) > 1) goto label_0x0a53d8;
    r29 = DYMsg(r25, @selector(containsString:), @"avatar");
    if ((r29 & 1)) goto label_0x0a53d8;
    r30 = DYMsg(r25, @selector(containsString:), @"story");
    if ((r30 & 1)) goto label_0x0a53d8;
    r31 = DYMsg(r25, @selector(containsString:), @"colorring");
    if (!r31) goto label_0x0a5504;

label_0x0a53d8: ;
    r32 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r18, r32);
    if (!(r33 & 1)) goto label_0x0a540c;
    r34 = DYMsg(r18, @selector(isEnabled));
    if (!r34) goto label_0x0a5408;
    r35 = DYMsg(r18, @selector(allControlEvents));
    if (((r35 >> 6) & 1)) goto label_0x0a55e8;
    r36 = DYMsg(r18, @selector(gestureRecognizers));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x228, 16);
    if (!r37) goto label_0x0a5500;

label_0x0a5438: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a5448;
    r38 = DYCallSDK(objc_enumerationMutation, r36);

label_0x0a5448: ;
    r39 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r39);
    if (!(r40 & 1)) goto label_0x0a549c;
    r41 = DYMsg(v8[0], @selector(isEnabled));
    if (!r41) goto label_0x0a549c;
    r42 = DYMsg(v8[0], @selector(numberOfTapsRequired));
    if (r42 != 1) goto label_0x0a549c;
    r43 = DYMsg(v8[0], @selector(numberOfTouchesRequired));
    if (r43 != 1) goto label_0x0a549c;
    r44 = DYMsg(v8[0], @selector(state));
    if (!r44) goto label_0x0a54a8;
    if ((0 + 1) < r37) goto label_0x0a543c;
    goto label_0x0a54ec;

label_0x0a54a8: ;
    r45 = DYMsg(r18, @selector(window));
    if (((r45 == 0) & 1)) goto label_0x0a549c;
    r46 = DYMsg(v8[0], @selector(setState:), 3);
    goto label_0x0a55f4;
    if (w1 != 1) goto label_0x0a5634;
    r47 = DYCallSDK(objc_begin_catch, r46, 3);
    r48 = DYCallSDK(objc_end_catch, r47, 3);
    goto label_0x0a549c;

label_0x0a54ec: ;
    r49 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x228, 16);
    if (r49) goto label_0x0a5438;
    goto label_0x0a52d0;

label_0x0a5514: ;
    goto label_0x0a5608;
    r50 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a8, 16);
    if (!r50) goto label_0x0a55e0;

label_0x0a5548: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a5558;
    r51 = DYCallSDK(objc_enumerationMutation, r8);

label_0x0a5558: ;
    r52 = DYMsg(@[@"didTapAvatar:", @"avatarTapped:", @"onTapAvatar:", @"tapAvatarAction:", @"handleAvatarTap:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x128, 16);
    if (!r52) goto label_0x0a55bc;

label_0x0a557c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a558c;
    r53 = DYCallSDK(objc_enumerationMutation, @[@"didTapAvatar:", @"avatarTapped:", @"onTapAvatar:", @"tapAvatarAction:", @"handleAvatarTap:"]);

label_0x0a558c: ;
    r54 = hook_or_fn_0x0a4acc(v8[0], v8[0], 0);
    if ((r54 & 1)) goto label_0x0a55dc;
    if ((0 + 1) < r52) goto label_0x0a5580;
    r55 = DYMsg(@[@"didTapAvatar:", @"avatarTapped:", @"onTapAvatar:", @"tapAvatarAction:", @"handleAvatarTap:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x128, 16);
    if (r55) goto label_0x0a557c;
    if ((0 + 1) < r50) goto label_0x0a554c;
    r56 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a8, 16);
    if (!r56) goto label_0x0a55e0;
    goto label_0x0a5548;

label_0x0a55dc: ;

label_0x0a55e0: ;
    goto label_0x0a5600;

label_0x0a55e8: ;
    r57 = DYMsg(r8, @selector(sendActionsForControlEvents:), 64);

label_0x0a5608: ;
    if (stack_chk_guard != v8) goto label_0x0a5630;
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
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (0 >= r1) goto label_0x0a56d4;
    r2 = DYMsg(arg0[0x28], @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(boolValue));
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(setHidden:), r3);
    r6 = DYMsg(arg0[0x30], @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(boolValue));
    r8 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(setUserInteractionEnabled:), r7);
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b973, arg2, arg3);
    if (!r1) goto label_0x0a5728;
    goto label_0x0a5748;

label_0x0a5720: ;
    goto label_0x0a574c;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"cellViewModel", @"viewModel"]);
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0a57e4;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x0a5800;

label_0x0a57e4: ;
    if (stack_chk_guard != v8) goto label_0x0a58cc;
    return 0;
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0a5848;
    r5 = DYMsg(arg0, @selector(text));
    r6 = DYMsg(r5, @selector(isEqualToString:), @"直播");
    if ((r6 & 1)) goto label_0x0a5840;
    r7 = DYMsg(r5, @selector(isEqualToString:), @"直播中");
    if (!(r7 & 1)) goto label_0x0a58b4;

label_0x0a5840: ;
    goto label_0x0a58c4;

label_0x0a5848: ;
    if (!r5) goto label_0x0a57e4;
    r8 = DYMsg(arg0, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x0a58a0;

label_0x0a586c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a587c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x0a57a8((*DYVal(v8))[0], (r5 - 1));
    if ((r11 & 1)) goto label_0x0a58a8;
    if ((0 + 1) < r9) goto label_0x0a5870;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x0a586c;
    goto label_0x0a57e4;
    goto label_0x0a57e8;

label_0x0a58b4: ;
    r13 = DYMsg((r5 - 1), @selector(isEqualToString:), @"正在直播");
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"model"]);
    if (arg0 != arg2) goto label_0x0a5938;
    goto label_0x0a5a0c;

label_0x0a5938: ;
    r2 = hook_or_fn_0x0a5a24(((r1 == 0) ? DYVal(arg0 ) : DYVal(r1)));
    r3 = hook_or_fn_0x0a5a24(arg2);
    r4 = hook_or_fn_0x0a5b90(r2);
    r5 = hook_or_fn_0x0a5b90(r3);
    r6 = hook_or_fn_0x0a5b9c(r2);
    r7 = hook_or_fn_0x0a5b9c(r3);
    r8 = DYMsg(r4, @selector(length));
    if (!r8) goto label_0x0a59b4;
    r9 = DYMsg(r5, @selector(length));
    if (!r9) goto label_0x0a59b4;
    r10 = DYMsg(r4, @selector(isEqualToString:), r5);
    if (!r10) goto label_0x0a59e0;
    r11 = DYMsg(r6, @selector(length));
    if (!r11) goto label_0x0a59d0;
    r12 = DYMsg(r7, @selector(length));
    if (!r12) goto label_0x0a59d0;
    r13 = DYMsg(r6, @selector(isEqualToString:), r7);
    if (!r13) goto label_0x0a59e0;
    r14 = DYMsg(r4, @selector(isEqualToString:), r5);
    if (!(r14 & 1)) goto label_0x0a59e8;
    goto label_0x0a59f4;

label_0x0a59e0: ;
    goto label_0x0a59f4;
    r15 = DYMsg(r6, @selector(isEqualToString:), r7);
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"friendInfoModel", @"userModel", @"imUser", @"user", @"peerUser", @"author"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"user", @"imUser", @"userModel", @"aweUser"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"info"]);
    if (r1) goto label_0x0a5abc;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0a5abc: ;
    if (r2) goto label_0x0a5adc;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0a5adc: ;
    if (r3) goto label_0x0a5afc;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0a5afc: ;
    if (arg0) goto label_0x0a5b1c;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0a5b1c: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    if (!arg0) goto label_0x0a5b6c;
    if (!r3) goto label_0x0a5b74;

label_0x0a5b40: ;
    if (!r2) goto label_0x0a5b7c;

label_0x0a5b44: ;
    if (!r1) goto label_0x0a5b84;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0a5b8c;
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
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x0a5c50;

label_0x0a5be4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0a5bf4;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if ((*DYVal(v8))[0] == r3) goto label_0x0a5c3c;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), (*DYVal(v8))[0], arg1);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x0a5c38;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"0");
    if (!r6) goto label_0x0a5c54;
    if ((0 + 1) < r1) goto label_0x0a5be8;
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r7) goto label_0x0a5be4;

label_0x0a5c50: ;
    if (stack_chk_guard != v8) goto label_0x0a5c74;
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x0a5d34;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x0a5d34;
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x0a5d48;

label_0x0a5cc4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a5cd4;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x0a5cd4: ;
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEIMSwipeAction"));
    if (!(r6 & 1)) goto label_0x0a5d1c;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"title"]);
    r8 = DYMsg(r7, @selector(isEqualToString:), arg1);
    if (!r8) goto label_0x0a5d1c;
    if (0) goto label_0x0a5d3c;
    if ((0 + 1) < r4) goto label_0x0a5cc8;
    r9 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x0a5cc4;
    goto label_0x0a5d4c;

label_0x0a5d34: ;
    goto label_0x0a5d5c;
    goto label_0x0a5d58;

label_0x0a5d48: ;
    if (stack_chk_guard != v8) goto label_0x0a5d78;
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
    r1 = DYMsg(*(arg0 + 0x30), @selector(performChatSwipeWithTitle:item:), arg2, arg3);
    r2 = (arg3[0x10])(arg3, r1, arg2, arg3);
    return *(arg0 + 0x30);
}

// [0x0a5dbc..0x0a5eb4] // Refs: NSArray, TKKSRuntime
DYVal hook_or_fn_0x0a5dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x30), @selector(nativeSwipeActionsForChatItem:indexPath:), arg0[0x20], &local_0x8);
    r2 = hook_or_fn_0x0a5c78(r1, arg0[0x28], arg0[0x20], &local_0x8);
    if (!r2) goto label_0x0a5ea0;
    if (!0) goto label_0x0a5ea0;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"needReConfirm"], 0);
    if (!r3) goto label_0x0a5ea0;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"reConfirmActions"]);
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x0a5e74;
    r6 = hook_or_fn_0x0a5c78(r4, arg1, r2, @[@"reConfirmActions"]);
    goto label_0x0a5e88;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, r7, r2, @[@"reConfirmActions"]);
    if (!(r8 & 1)) goto label_0x0a5e88;
    r9 = DYMsg(r4, @selector(count));
    if (r9) goto label_0x0a5e9c;
    r10 = DYMsg(*(arg0 + 0x30), @selector(invokeNativeSwipeAction:indexPath:), r6, 0);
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
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, r1);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0, r1);
    if (!(r4 & 1)) goto label_0x0a5f4c;
    r5 = DYMsg(r2, @selector(copy));
    goto label_0x0a5f50;

label_0x0a5f4c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0a5f68;
    return 0;

label_0x0a5f68: ;

label_0x0a5f50: ;
    return (DYVal)DYVal();
}

// [0x0a5f6c..0x0a5ff4] // Refs: NSNull
DYVal hook_or_fn_0x0a5f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x0a5fd8;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0a5fd8;
    r2 = DYMsg(arg0, arg1, arg2);
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x0a5fdc;
    if (arg1 != 1) goto label_0x0a5ff0;
    r4 = DYCallSDK(objc_begin_catch, r2, arg1, arg2, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, arg1, arg2, arg3);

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
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x0a6060;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x0a6068;
    if (g_data_0x88d020 != -1) goto label_0x0a6080;

label_0x0a604c: ;
    r5 = DYMsg(g_data_0x88d018, @selector(containsObject:), r3);
    goto label_0x0a606c;

label_0x0a6060: ;
    goto label_0x0a6070;

label_0x0a6068: ;
    return 0;

label_0x0a6080: ;
    r6 = DYCallSDK(dispatch_once, 0x88d020, __global_block_0x0a6270);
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0a6154;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x0a6154;
    r3 = DYMsg(arg0, @selector(bounds));
    if (d2 > 6) goto label_0x0a618c;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (!r5) goto label_0x0a6150;

label_0x0a611c: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x0a612c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x0a6098((*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x0a6180;
    if ((0 + 1) < r5) goto label_0x0a6120;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (r8) goto label_0x0a611c;

label_0x0a6154: ;
    if (stack_chk_guard != v8) goto label_0x0a6240;
    return 0;

label_0x0a6184: ;
    goto label_0x0a6158;
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(cornerRadius));
    if (d9 < (d8 * 0.35)) goto label_0x0a60fc;
    r11 = DYMsg(arg0, @selector(backgroundColor));
    r12 = DYMsg(r11, @selector(getRed:green:blue:alpha:), &local_0x60, &local_0x58, &local_0x50, &local_0x48);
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
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(scheduleSyncSkylight));
    return r1;
}

// [0x0a6270..0x0a62ac] // GlobalBlock struct @ 0x73c7a8 | Refs: NSSet
DYVal __global_block_invoke_0x0a6270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"群通知", @"评论弹幕", @"评论与弹幕", @"评论和弹幕", @"评论和@", @"评论", @"粉丝", @"新粉丝", @"新增粉丝", @"新的关注", @"赞与收藏", @"赞和收藏", /* +10 more */]);
    g_data_0x88d018 = r1;
    return g_data_0x88d018;
}

// [0x0a62ac..0x0a63bc] // GlobalBlock struct @ 0x73c608 | Refs: TKKSConfig, TKKSMessageCoordinator
DYVal __global_block_invoke_0x0a62ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(dailyRecoveryTimer));
    if (arg1 != r2) goto label_0x0a6350;
    r3 = DYMsg(r1, @selector(setDailyRecoveryTimer:), 0);
    r4 = DYMsg(r1, @selector(overlayView));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x0a634c;
    r6 = DYMsg(r1, @selector(overlayView));
    r7 = DYMsg(r6, @selector(isHidden));
    if (!(r7 & 1)) goto label_0x0a635c;

label_0x0a6350: ;
    return r1;
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(enabled));
    if (!r9) goto label_0x0a6350;
    r10 = DYMsg(r1, @selector(dailyRecoveryAttempt));
    if (r10 != 3) goto label_0x0a63b4;
    r11 = DYCallSDK(CACurrentMediaTime, r10);
    r12 = DYMsg(r1, @selector(lastNativeSkylightRefreshReq));
    if ((d8 - d0) <= 5) goto label_0x0a63b4;
    r13 = DYMsg(r1, @selector(refreshExternalDaily));
    goto label_0x0a6350;
    r14 = DYMsg(r1, @selector(scheduleSyncSkylight));
    goto label_0x0a6350;

label_0x0a634c: ;
label_0x0a635c: ;
label_0x0a63b4: ;
    return (DYVal)DYVal();
}

// [0x0a63bc..0x0a63e0]
DYVal hook_or_fn_0x0a63bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(syncNativeSkylightMountState));
    return *(arg0 + 0x20);
}

// [0x0a63e0..0x0a6498]
DYVal hook_or_fn_0x0a63e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(overlayView));
    r2 = DYMsg(r1, @selector(dailyCard));
    if (!r2) goto label_0x0a6490;
    r3 = DYMsg(*(arg0 + 0x20), @selector(overlayView));
    r4 = DYMsg(r3, @selector(dailyCard));
    r5 = DYMsg(r4, @selector(setNativeContentHeight:), arg2);
    r6 = DYMsg(*(arg0 + 0x20), @selector(overlayView));
    r7 = DYMsg(r6, @selector(relayoutHeaderAnimated:), 0);
    return *(arg0 + 0x20);

label_0x0a6490: ;
    return v0;
}

// [0x0a6498..0x0a65cc] // Refs: UIBezierPath, UIColor, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x0a6498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r3 = DYMsg(r2, @selector(setFill));
    r4 = DYMsg(r1, @selector(fill));
    r5 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, arg3);
    r6 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"face.smiling", r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"face.smiling", r5, v4, v5);
    r8 = DYMsg(r6, @selector(imageWithTintColor:renderingMode:), r7, 1);
    if (!r8) goto label_0x0a65b4;
    r9 = DYMsg(r8, @selector(size));
    r10 = DYMsg(r8, @selector(drawInRect:), r7);
    return r1;

label_0x0a65b4: ;
    return (DYVal)DYVal();
}

// [0x0a65cc..0x0a65d4]
DYVal hook_or_fn_0x0a65cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(scheduleSyncSkylight));
}

// [0x0a65d4..0x0a6610]
DYVal hook_or_fn_0x0a65d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setSkylightSyncScheduled:), 0);
    r2 = DYMsg(arg0[0x20], @selector(skylightDataComponent));
    r3 = DYMsg(arg0[0x20], @selector(syncSkylightFromComponent:), r2);
    return r2;
}

// [0x0a6610..0x0a6670]
DYVal hook_or_fn_0x0a6610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg0 == 2) goto label_0x0a6648;
    r1 = DYMsg(arg1, @selector(isEqualToString:), @"gray");
    if ((r1 & 1)) goto label_0x0a6648;
    r2 = DYMsg(arg1, @selector(isEqualToString:), @"disable");
    if (!(r2 & 1)) goto label_0x0a665c;

label_0x0a6648: ;
    return 1;

label_0x0a665c: ;
    r3 = DYMsg(arg1, @selector(isEqualToString:), @"chat_days_disable");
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
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x0a6804;

label_0x0a669c: ;
    r2 = DYMsg(arg0[0x28], @selector(streakCacheBySessionId));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0[0x30]);
    if (!r3) goto label_0x0a68b4;
    r4 = DYMsg(r3, @selector(days));
    if (r4 != arg0[0x58]) goto label_0x0a68b4;
    r5 = DYMsg(r3, @selector(dimmed));
    if (arg0[0x68] != r5) goto label_0x0a68b4;
    r6 = DYMsg(r3, @selector(nativeState));
    if (r6 != arg0[0x60]) goto label_0x0a68b4;
    r7 = DYMsg(r3, @selector(level));
    r8 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(isEqualToString:), ((arg0[0x38] == 0) ? DYVal(@"" ) : DYVal(arg0[0x38])));
    if (!r8) goto label_0x0a68b0;
    r9 = DYMsg(r3, @selector(text));
    r10 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(isEqualToString:), ((arg0[0x20] == 0) ? DYVal(@"" ) : DYVal(arg0[0x20])));
    if (!r10) goto label_0x0a68ac;
    r11 = DYMsg(r3, @selector(iconURL));
    r12 = DYMsg(((r11 == 0) ? DYVal(@"" ) : DYVal(r11)), @selector(isEqualToString:), ((arg0[0x40] == 0) ? DYVal(@"" ) : DYVal(arg0[0x40])));
    if (!r12) goto label_0x0a68a8;
    r13 = DYMsg(r3, @selector(iconImage));
    if ((r13 != 0) == (arg0[0x48] == 0)) goto label_0x0a68a4;
    r14 = DYMsg(r3, @selector(textColor));
    if (r14 == arg0[0x50]) goto label_0x0a6998;
    r15 = DYMsg(r3, @selector(textColor));
    r16 = DYMsg(r15, @selector(isEqual:), arg0[0x50]);
    if (!(r16 & 1)) goto label_0x0a68b4;
    goto label_0x0a698c;

label_0x0a6804: ;
    r17 = DYMsg(arg0[0x28], @selector(streakCacheBySessionId));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), arg0[0x30]);
    if (!r18) goto label_0x0a689c;
    r19 = DYMsg(arg0[0x28], @selector(streakCacheBySessionId));
    r20 = DYMsg(r19, @selector(removeObjectForKey:), arg0[0x30]);
    r21 = DYMsg(arg0[0x28], @selector(chatListVC));
    if (!r21) goto label_0x0a689c;
    r22 = DYMsg(arg0[0x28], @selector(overlayView));
    if (!r22) goto label_0x0a689c;
    r23 = DYMsg(arg0[0x28], @selector(chatListVC));
    r24 = DYMsg(arg0[0x28], @selector(scheduleSyncChatListFromVC:), r23);
    goto label_0x0a698c;

label_0x0a689c: ;
    return v0;

label_0x0a68b4: ;
    r25 = DYMsg(DYMsg(objc_getClass("TKKSStreakSnapshot"), @selector(alloc)), @selector(init));
    r26 = DYMsg(r25, @selector(setDays:), arg0[0x28][0x58]);
    r27 = DYMsg(r25, @selector(setText:), arg0[0x28][0x20]);
    r28 = DYMsg(r25, @selector(setIconURL:), arg0[0x28][0x40]);
    r29 = DYMsg(r25, @selector(setIconImage:), arg0[0x28][0x48]);
    r30 = DYMsg(r25, @selector(setTextColor:), arg0[0x28][0x50]);
    r31 = DYMsg(r25, @selector(setLevel:), arg0[0x28][0x38]);
    r32 = DYMsg(r25, @selector(setDimmed:), arg0[0x28][0x68]);
    r33 = DYMsg(r25, @selector(setNativeState:), arg0[0x28][0x60]);
    r34 = DYMsg(arg0[0x28][0x28], @selector(streakCacheBySessionId));
    r35 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), r25, arg0[0x28][0x30]);
    r36 = DYMsg(arg0[0x28][0x28], @selector(chatListVC));
    if (!r36) goto label_0x0a6988;
    r37 = DYMsg(arg0[0x28][0x28], @selector(overlayView));
    if (!r37) goto label_0x0a6988;
    r38 = DYMsg(arg0[0x28][0x28], @selector(chatListVC));
    r39 = DYMsg(arg0[0x28][0x28], @selector(scheduleSyncChatListFromVC:), r38);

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
    r1 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"ts");
    r2 = DYMsg(r1, @selector(doubleValue));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"ts");
    r5 = DYMsg(r4, @selector(doubleValue));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r7 = DYMsg(r3, @selector(compare:), r6);
    return r7;
}

// [0x0a6ab4..0x0a6c84] // Refs: TKKSSkylightAvatarItem
DYVal hook_or_fn_0x0a6ab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x0a6c68;

label_0x0a6ae0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0a6af0;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (r3 >= arg0[0x30]) goto label_0x0a6c68;
    r4 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x0a6b48;
    r6 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r7 = DYMsg(arg0[0x28], @selector(containsObject:), r6);
    if ((r7 & 1)) goto label_0x0a6c54;
    if (arg2) goto label_0x0a6b50;
    goto label_0x0a6b8c;
    if (!arg2) goto label_0x0a6b8c;

label_0x0a6b50: ;
    r8 = DYMsg((*DYVal(v8))[0], @selector(avatarURL));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x0a6b70;
    goto label_0x0a6b8c;

label_0x0a6b70: ;
    r10 = DYMsg((*DYVal(v8))[0], @selector(placeholderAvatar));
    if (!r10) goto label_0x0a6c54;
    r11 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r12 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r13 = DYMsg(r11, @selector(setIdentifier:), r12);
    r14 = DYMsg((*DYVal(v8))[0], @selector(title));
    r15 = DYMsg(r11, @selector(setDisplayName:), r14);
    r16 = DYMsg((*DYVal(v8))[0], @selector(avatarURL));
    r17 = DYMsg(r11, @selector(setAvatarURL:), r16);
    r18 = DYMsg((*DYVal(v8))[0], @selector(placeholderAvatar));
    r19 = DYMsg(r11, @selector(setFallbackImage:), r18);
    r20 = DYMsg(r11, @selector(setNativeModel:), (*DYVal(v8))[0]);
    r21 = DYMsg(arg0[0x20], @selector(addObject:), r11);
    r22 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x0a6c50;
    r24 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r25 = DYMsg(arg0[0x28], @selector(addObject:), r24);
    if ((0 + 1) < r1) goto label_0x0a6ae4;
    r26 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r26) goto label_0x0a6ae0;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0a6c80;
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
    r1 = DYMsg(arg0[0x20], @selector(syncChatListFromVC:), *(arg0 + 0x28));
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(pendingEmptySyncGeneration));
    if (r1 != arg0[0x30]) goto label_0x0a6d48;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setConfirmedEmptyChatList:), 1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(syncChatListFromVC:), *(arg0 + 0x28));
    r4 = DYMsg(*(arg0 + 0x20), @selector(setConfirmedEmptyChatList:), 0);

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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"chat"]);
    r2 = DYMsg(r1, @selector(count));
    if (r2 > 11) goto label_0x0a6dbc;
    r3 = DYMsg(v24, @selector(convertChatModel:index:debugLog:), ((r1 == 0) ? DYVal(arg1 ) : DYVal(r1)), arg2, ((r2 > 11) ? DYVal(0 ) : DYVal(&local_0x8)));
    if (r2 <= 11) goto label_0x0a6de8;
    if (r3) goto label_0x0a6df0;
    goto label_0x0a6e64;
    if (!r3) goto label_0x0a6e64;

label_0x0a6df0: ;
    r4 = DYMsg(r3, @selector(identifier));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x0a6e64;
    r6 = DYMsg(r3, @selector(identifier));
    r7 = DYMsg(arg0[0x30], @selector(containsObject:), r6);
    if ((r7 & 1)) goto label_0x0a6e64;
    r8 = DYMsg(r3, @selector(identifier));
    r9 = DYMsg(arg0[0x30], @selector(addObject:), r8);
    r10 = DYMsg(arg0[0x28], @selector(addObject:), r3);
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x0a6e64;
    r12 = DYMsg(arg0[0x38], @selector(addObject:), 0);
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
    return DYMsg(v8, @selector(scheduleSyncChatListFromVC:), arg2);
}

// [0x0a6e84..0x0a7054] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0a6e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    if (!*(arg0 + 0x28)) goto label_0x0a7014;
    if (!*(arg0 + 0x20)) goto label_0x0a7014;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setHasRequestedLoadMore:), 0);
    r2 = DYMsg(*(arg0 + 0x28), @selector(syncChatListFromVC:), *(arg0 + 0x20));
    r3 = DYMsg(*(arg0 + 0x28), @selector(nativeTableViewForVC:), *(arg0 + 0x20));
    r4 = DYMsg(*(arg0 + 0x28), @selector(nativeTableTotalRows:), r3);
    r5 = DYMsg(*(arg0 + 0x28), @selector(accumulatedChatsById));
    r6 = DYMsg(r5, @selector(count));
    if (r4 > arg0[0x30]) goto label_0x0a6f4c;
    r7 = DYMsg(*(arg0 + 0x28), @selector(lastLoadMoreNativeRows));
    if (r4 > r7) goto label_0x0a6f48;
    if (r6 <= arg0[0x38]) goto label_0x0a7020;
    r8 = DYMsg(*(arg0 + 0x28), @selector(lastLoadMoreNativeRows));
    r9 = DYMsg(*(arg0 + 0x28), @selector(setLastLoadMoreNativeRows:), ((r4 > r8) ? DYVal(r4 ) : DYVal(r8)));
    r10 = DYMsg(*(arg0 + 0x28), @selector(lastLoadMoreChatCount));
    r11 = DYMsg(*(arg0 + 0x28), @selector(setLastLoadMoreChatCount:), ((r6 > r10) ? DYVal(r6 ) : DYVal(r10)));

label_0x0a6fa4: ;
    r12 = DYMsg(v0, @selector(setStagnantLoadMoreRounds:), v2);
    r13 = DYMsg(*(arg0 + 0x28), @selector(autoLoadMoreSteps));
    r14 = DYMsg(*(arg0 + 0x28), @selector(stagnantLoadMoreRounds));
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[LoadMore] Round %ld (wait=%.2fs): rows=%ld->%ld chats=%lu->%lu stall=%ld/%ld");
    r16 = DYMsg(*(arg0 + 0x28), @selector(triggerNativeLoadMoreIfNeeded:), *(arg0 + 0x20));

label_0x0a7014: ;
    return *(arg0 + 0x20);
    r17 = DYMsg(*(*(arg0 + 0x28) + 0x28), @selector(lastLoadMoreChatCount));
    if (r6 > r17) goto label_0x0a6f4c;
    r18 = DYMsg(*(*(arg0 + 0x28) + 0x28), @selector(stagnantLoadMoreRounds));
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x20);
}

// [0x0a709c..0x0a70ec]
DYVal hook_or_fn_0x0a709c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x0a70e4;
    if (!*(arg0 + 0x28)) goto label_0x0a70e4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scheduleSyncChatListFromVC:), *(arg0 + 0x28));
    return *(arg0 + 0x20);

label_0x0a70e4: ;
    return v0;
}

// [0x0a70ec..0x0a7148] // Refs: NSValue
DYVal hook_or_fn_0x0a70ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg1) goto label_0x0a713c;
    r1 = DYMsg(objc_getClass("NSValue"), @selector(valueWithPointer:), arg1);
    r2 = DYMsg(arg0[0x20], @selector(containsObject:), r1);
    if ((r2 & 1)) goto label_0x0a7138;
    r3 = DYMsg(arg0[0x20], @selector(addObject:), r1);
    r4 = DYMsg(arg0[0x28], @selector(addObject:), arg1);

label_0x0a713c: ;
    return arg1;

label_0x0a7138: ;
    return (DYVal)DYVal();
}

// [0x0a7148..0x0a71a0]
DYVal hook_or_fn_0x0a7148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setSyncScheduled:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(chatListVC));
    if (!r2) goto label_0x0a7194;
    r3 = DYMsg(*(arg0 + 0x20), @selector(syncChatListFromVC:), r2);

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
    r1 = DYMsg(arg0[0x20], @selector(messageTabVC));
    if (!r1) goto label_0x0a71d4;
    goto label_0x0a71ec;

label_0x0a71d4: ;
    r2 = DYMsg(arg0[0x20], @selector(chatListVC));
    if (!r2) goto label_0x0a779c;
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x0a779c;
    r4 = DYMsg(arg0[0x20], @selector(overlayView));
    if (r4) goto label_0x0a7368;
    r5 = DYMsg(r2, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("TKKSMessageOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYMsg(arg0[0x20], @selector(setOverlayView:), r7);
    r9 = DYMsg(arg0[0x20], @selector(overlayView));
    r10 = DYMsg(r9, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(arg0[0x20], @selector(overlayView));
    r12 = DYMsg(r11, @selector(setDelegate:), arg0[0x20]);
    r13 = DYMsg(arg0[0x20], @selector(loadCachedAvatarsForKey:), @"tkks.msg.cachedOrbit.v1");
    r14 = DYMsg(r13, @selector(count));
    if (!r14) goto label_0x0a72d0;
    r15 = DYMsg(arg0[0x20], @selector(overlayView));
    r16 = DYMsg(r15, @selector(store));
    r17 = DYMsg(r16, @selector(updateWithSkylightItems:), r13);

label_0x0a72d0: ;
    r18 = DYMsg(arg0[0x20], @selector(loadCachedAvatarsForKey:), @"tkks.msg.cachedDaily.v1");
    r19 = DYMsg(r18, @selector(count));
    if (!r19) goto label_0x0a7338;
    r20 = hook_or_fn_0x0a43ec(r19, @"tkks.msg.cachedDaily.v1");
    r21 = DYMsg(arg0[0x20], @selector(setActiveLoginUID:), r20);
    r22 = DYMsg(arg0[0x20], @selector(overlayView));
    r23 = DYMsg(r22, @selector(store));
    r24 = DYMsg(r23, @selector(updateWithDailySkylightItems:), r18);
    r25 = DYMsg(r2, @selector(class));
    r26 = DYCallSDK(NSStringFromClass, r25, r18);
    r27 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[Overlay] Created overlay on %@");

label_0x0a7368: ;
    r28 = DYMsg(arg0[0x20], @selector(overlayView));
    r29 = DYMsg(r28, @selector(superview));
    r30 = DYMsg(r2, @selector(view));
    if (r29 == r30) goto label_0x0a7414;
    r31 = DYMsg(r2, @selector(view));
    r32 = DYMsg(r31, @selector(bounds));
    r33 = DYMsg(arg0[0x20], @selector(overlayView));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r35 = DYMsg(r2, @selector(view));
    r36 = DYMsg(arg0[0x20], @selector(overlayView));
    r37 = DYMsg(r35, @selector(addSubview:), r36);
    goto label_0x0a747c;

label_0x0a7414: ;
    r38 = DYMsg(arg0[0x20], @selector(overlayView));
    r39 = DYMsg(r38, @selector(frame));
    r40 = DYMsg(r2, @selector(view));
    r41 = DYMsg(r40, @selector(bounds));
    r42 = DYCallSDK(CGRectEqualToRect, r41);
    if ((r42 & 1)) goto label_0x0a7484;
    r43 = DYMsg(r2, @selector(view));
    r44 = DYMsg(r43, @selector(bounds));
    r45 = DYMsg(arg0[0x20], @selector(overlayView));
    r46 = DYMsg(r45, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r47 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r48 = DYMsg(r47, @selector(enabled));
    r49 = DYMsg(arg0[0x20], @selector(overlayView));
    r50 = DYMsg(r49, @selector(isHidden));
    if (r48 != r50) goto label_0x0a74d8;
    r51 = DYMsg(arg0[0x20], @selector(overlayView));
    r52 = DYMsg(r51, @selector(setHidden:), v2);

label_0x0a74d8: ;
    r53 = DYMsg(arg0[0x20], @selector(overlayView));
    r54 = DYMsg(r53, @selector(isHidden));
    if ((r54 & 1)) goto label_0x0a7794;
    r55 = DYMsg(r2, @selector(view));
    r56 = DYMsg(r55, @selector(subviews));
    r57 = DYMsg(r56, @selector(lastObject));
    r58 = DYMsg(arg0[0x20], @selector(overlayView));
    if (r57 == r58) goto label_0x0a7584;
    r59 = DYMsg(r2, @selector(view));
    r60 = DYMsg(arg0[0x20], @selector(overlayView));
    r61 = DYMsg(r59, @selector(bringSubviewToFront:), r60);

label_0x0a7584: ;
    if (!r4) goto label_0x0a7590;
    if (r29 == r30) goto label_0x0a75b0;

label_0x0a7590: ;
    r62 = DYMsg(arg0[0x20], @selector(overlayView));
    r63 = DYMsg(r62, @selector(reloadAllData));
    r64 = DYMsg(arg0[0x20], @selector(scheduleSyncSkylight));

label_0x0a75b0: ;
    r65 = DYMsg(arg0[0x20], @selector(chatListVC));
    if (r65) goto label_0x0a76cc;
    r66 = DYMsg(arg0[0x20], @selector(messageTabVC));
    if (!r66) goto label_0x0a76d0;
    r67 = DYMsg(arg0[0x20], @selector(messageTabVC));
    r68 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r67);
    r69 = DYMsg(r68, @selector(count));
    if (0 >= r69) goto label_0x0a76c8;
    if (0 > 47) goto label_0x0a76c8;
    r70 = DYMsg(r68, @selector(objectAtIndexedSubscript:), 0);
    r71 = DYMsg(r70, @selector(class));
    r72 = DYCallSDK(NSStringFromClass, r71, 0);
    r73 = DYMsg(r72, @selector(containsString:), @"AWEIMChatListViewController");
    if (r73) goto label_0x0a76bc;
    r74 = DYMsg(r70, @selector(childViewControllers));
    r75 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r75) goto label_0x0a76ac;

label_0x0a767c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a768c;
    r76 = DYCallSDK(objc_enumerationMutation, r74);
    r77 = DYMsg(r68, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r75) goto label_0x0a7680;
    r78 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r78) goto label_0x0a767c;
    goto label_0x0a7614;
    r79 = DYMsg(arg0[0x20], @selector(setChatListVC:), r70);

label_0x0a76c8: ;

label_0x0a76cc: ;

label_0x0a76d0: ;
    r80 = DYMsg(arg0[0x20], @selector(chatListVC));
    if (!r80) goto label_0x0a7778;
    r81 = DYMsg(arg0[0x20], @selector(overlayView));
    r82 = DYMsg(r81, @selector(hasLoadedNativeChatList));
    if (!r82) goto label_0x0a7750;
    r83 = DYMsg(arg0[0x20], @selector(overlayView));
    r84 = DYMsg(r83, @selector(store));
    r85 = DYMsg(r84, @selector(allItems));
    r86 = DYMsg(r85, @selector(count));
    if (!r86) goto label_0x0a7758;
    goto label_0x0a7778;

label_0x0a7758: ;
    r87 = DYMsg(arg0[0x20], @selector(chatListVC));
    r88 = DYMsg(arg0[0x20], @selector(scheduleSyncChatListFromVC:), r87);

label_0x0a7778: ;
    r89 = DYMsg(arg0[0x20], @selector(overlayView));
    r90 = DYMsg(r89, @selector(syncExternalThemeBackgroundIfNeeded));

label_0x0a7794: ;
    r91 = DYMsg(arg0[0x20], @selector(syncNativeSkylightMountState));
    if (stack_chk_guard != v8) goto label_0x0a77b0;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    r3 = DYMsg(arg0[0x20], @selector(overlayView));
    if (!r3) goto label_0x0a7880;
    r4 = DYMsg(arg0[0x20], @selector(overlayView));
    r5 = DYMsg(r4, @selector(setHidden:), r2);
    if ((r2 & 1)) goto label_0x0a78c4;
    r6 = DYMsg(arg0[0x20], @selector(overlayView));
    r7 = DYMsg(r6, @selector(superview));
    r8 = DYMsg(arg0[0x20], @selector(overlayView));
    r9 = DYMsg(r7, @selector(bringSubviewToFront:), r8);
    r10 = DYMsg(arg0[0x20], @selector(overlayView));
    r11 = DYMsg(r10, @selector(applyConfigChanges));
    goto label_0x0a7884;

label_0x0a7880: ;
    if (!r10) goto label_0x0a78c4;

label_0x0a7884: ;
    r12 = DYMsg(arg0[0x20], @selector(attachOverlayIfPossible));
    r13 = DYMsg(arg0[0x20], @selector(chatListVC));
    if (!r13) goto label_0x0a78c4;
    r14 = DYMsg(arg0[0x20], @selector(chatListVC));
    r15 = DYMsg(arg0[0x20], @selector(scheduleSyncChatListFromVC:), r14);

label_0x0a78c4: ;
    return DYMsg(arg0[0x20], @selector(syncNativeSkylightMountState));
}

// [0x0a78d0..0x0a7974]
DYVal hook_or_fn_0x0a78d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setDeepLoadAllManualMode:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setAutoLoadMoreSteps:), 0);
    r3 = DYMsg(arg0[0x20], @selector(setStagnantLoadMoreRounds:), 0);
    r4 = DYMsg(arg0[0x20], @selector(setHasRequestedLoadMore:), 0);
    r5 = DYMsg(arg0[0x20], @selector(setAutoPrefetchCompletedOnce:), 0);
    r6 = DYMsg(arg0[0x20], @selector(chatListVC));
    if (!r6) goto label_0x0a796c;
    r7 = DYMsg(arg0[0x20], @selector(chatListVC));
    r8 = DYMsg(arg0[0x20], @selector(syncChatListFromVC:), r7);
    r9 = DYMsg(arg0[0x20], @selector(chatListVC));
    r10 = DYMsg(arg0[0x20], @selector(triggerNativeLoadMoreIfNeeded:), r9);
    return r9;

label_0x0a796c: ;
    return v0;
}

// [0x0a7974..0x0a7998]
DYVal hook_or_fn_0x0a7974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(restoreNativeSkylightOffsetIfNeeded));
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSMessageCoordinator

@implementation TKKSMessageCoordinator

// [0x091460..0x09167c]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMessageCoordinator")), @selector(init));
    if (!r1) goto label_0x091670;
    r2 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    *(r1 + 0x80) = r2;
    r3 = DYMsg(r1[0x80], @selector(setDateFormat:), @"HH:mm");
    r4 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    *(r1 + 0x88) = r4;
    r5 = DYMsg(r1[0x88], @selector(setDateFormat:), @"MM-dd");
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x168) = r6;
    r7 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x110) = r7;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x118) = r8;
    r9 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x120) = r9;
    r10 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 517);
    *(r1 + 0x130) = r10;
    *(r1 + 0x180) = 0x405c000000000000;
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(addObserver:selector:name:object:), r1, @selector(messageAppWillResignActive:), DYVal(UIApplicationWillResignActiveNotification), 0);
    r13 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r14 = DYMsg(r13, @selector(addObserver:selector:name:object:), r1, @selector(messageAppBecameActive:), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x1b0) = r15;
    r16 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r17 = DYMsg(r16, @selector(addObserver:selector:name:object:), r1, @selector(handleConfigChanged), @"TKKSConfigDidChangeNotification", 0);
    r18 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r19 = DYMsg(r18, @selector(addObserver:selector:name:object:), r1, @selector(refreshExternalDaily), @"TKKSCardRequestDailyRefreshNotification", 0);
    r20 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r21 = DYMsg(r20, @selector(addObserver:selector:name:object:), r1, @selector(handleRequestLoadAllFriends), @"TKKSCardRequestLoadAllFriendsNotification", 0);

label_0x091670: ;
    return r1;
}

// [0x09167c..0x0916c8]
- (void)saveNativeSkylightOffsetIfNeeded {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = DYMsg(self, @selector(nativeSkylightCollectionView));
    if (!r1) goto label_0x0916bc;
    r2 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r2) goto label_0x0916bc;
    r3 = DYMsg(r1, @selector(contentOffset));
    r4 = DYMsg(self, @selector(setNativeSkylightSavedOffsetX:), v2);
    r5 = DYMsg(self, @selector(setNativeSkylightHasSavedOffset:), 1);

label_0x0916bc: ;
    return;
}

// [0x0916c8..0x091760]
- (void)restoreNativeSkylightOffsetIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(nativeSkylightCollectionView));
    if (!r1) goto label_0x091754;
    r2 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r2) goto label_0x091754;
    r3 = DYMsg(self, @selector(nativeSkylightHasSavedOffset));
    if (!r3) goto label_0x091754;
    r4 = DYMsg(r1, @selector(contentSize));
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYMsg(self, @selector(nativeSkylightSavedOffsetX));
    r7 = DYMsg(r1, @selector(contentOffset));
    if ((d8 - d2) <= 1) goto label_0x091754;
    r8 = DYMsg(self, @selector(setNativeSkylightRestoring:), 1);
    r9 = DYMsg(r1, @selector(contentOffset));
    r10 = DYMsg(r1, @selector(setContentOffset:animated:), 0, v3);
    r11 = DYMsg(self, @selector(setNativeSkylightRestoring:), 0);

label_0x091754: ;
    return;
}

// [0x091760..0x0917b0]
- (BOOL)isManagedNativeSkylightCollectionView:(id)isManagedNativeSkylightCollectionView {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!isManagedNativeSkylightCollectionView) goto label_0x0917a0;
    if (!r1) goto label_0x0917a0;
    r2 = DYMsg(self, @selector(nativeSkylightCollectionView));
    return (isManagedNativeSkylightCollectionView == r2);

label_0x0917a0: ;
    return (BOOL)DYVal();
}

// [0x0917b0..0x091880]
- (BOOL)shouldBlockProgrammaticSkylightScroll:(id)shouldBlockProgrammaticSkylightScroll targetOffset:(CGPoint)targetOffset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v2;
    double d0 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(isManagedNativeSkylightCollectionView:), shouldBlockProgrammaticSkylightScroll);
    if (!r1) goto label_0x091818;
    r2 = DYMsg(self, @selector(nativeSkylightRestoring));
    if ((r2 & 1)) goto label_0x091818;
    r3 = DYMsg(self, @selector(nativeSkylightAllowRefresh));
    if ((r3 & 1)) goto label_0x091818;
    r4 = DYMsg(shouldBlockProgrammaticSkylightScroll, @selector(isDragging));
    if ((r4 & 1)) goto label_0x091800;
    r5 = DYMsg(shouldBlockProgrammaticSkylightScroll, @selector(isTracking));
    if ((r5 & 1)) goto label_0x091800;
    r6 = DYMsg(shouldBlockProgrammaticSkylightScroll, @selector(isDecelerating));
    if (!r6) goto label_0x09182c;
    r7 = DYMsg(self, @selector(setNativeSkylightSavedOffsetX:), shouldBlockProgrammaticSkylightScroll);
    r8 = DYMsg(self, @selector(setNativeSkylightHasSavedOffset:), 1);
    r9 = DYMsg(self, @selector(setNativeSkylightLockUntil:), 1);

label_0x091818: ;
    return 0;

label_0x09182c: ;
    r10 = DYCallSDK(CACurrentMediaTime);
    r11 = DYMsg(0, @selector(nativeSkylightLockUntil));
    if (d9 > d0) goto label_0x091864;
    r12 = DYMsg(0, @selector(nativeSkylightHasSavedOffset));
    if (!r12) goto label_0x091864;
    r13 = DYMsg(0, @selector(nativeSkylightSavedOffsetX));
    if (d0 <= 20) goto label_0x091878;
    r14 = DYMsg(0, @selector(setNativeSkylightSavedOffsetX:), v2);
    r15 = DYMsg(0, @selector(setNativeSkylightHasSavedOffset:), 1);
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
    r1 = DYMsg(self, @selector(nativeSkylightView));
    if (shouldSuppressNativeSkylightAutoRefresh != r1) goto label_0x0918c8;
    r2 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r2) goto label_0x0918c8;
    r3 = DYMsg(self, @selector(nativeSkylightAllowRefresh));
    if (!(r3 & 1)) goto label_0x0918dc;

label_0x0918c8: ;
    return 0;

label_0x0918dc: ;
    r4 = DYMsg(0, @selector(nativeSkylightItemCount));
    goto label_0x0918cc;

label_0x0918cc: ;
    return (BOOL)DYVal();
}

// [0x0918f0..0x0918f4]
- (void)messageAppWillResignActive:(id)messageAppWillResignActive {
    DYMsg(self, @selector(saveNativeSkylightOffsetIfNeeded));
    return;
}

// [0x0918f4..0x0919e4]
- (void)messageAppBecameActive:(id)messageAppBecameActive {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(overlayView));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x0919dc;
    r3 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r3) goto label_0x09199c;
    r4 = DYMsg(self, @selector(nativeSkylightItemCount));
    if (r4 < 16) goto label_0x09199c;
    r5 = DYCallSDK(CACurrentMediaTime, r4, messageAppBecameActive);
    r6 = DYMsg(self, @selector(setNativeSkylightLockUntil:), messageAppBecameActive);
    r7 = DYMsg(self, @selector(restoreNativeSkylightOffsetIfNeeded));
    *&local_0x28 = /* weak */ self;
    r8 = DYCallSDK(dispatch_time, 0, 0x8f0d180, messageAppBecameActive);
    r9 = DYCallSDK(dispatch_after, r8, dispatch_main_q, &local_0x0);
    goto label_0x0919a8;

label_0x09199c: ;
    r10 = DYMsg(self, @selector(resetDailyRecovery));
    r11 = DYMsg(self, @selector(scheduleSyncSkylight));

label_0x0919a8: ;
    r12 = DYMsg(self, @selector(chatListVC));
    if (!r12) goto label_0x0919dc;
    r13 = DYMsg(self, @selector(chatListVC));
    r14 = DYMsg(self, @selector(scheduleSyncChatListFromVC:), r13);

label_0x0919dc: ;
    return;
}

// [0x0919e4..0x091b28]
- (void)refreshExternalDaily {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v30, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(overlayView));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x091b04;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(enabled));
    if (!r4) goto label_0x091a8c;
    r5 = DYMsg(self, @selector(nativeSkylightView));
    if (r5) goto label_0x091a64;
    r6 = DYMsg(self, @selector(scanForNativeSkylightView));
    r7 = DYMsg(self, @selector(scheduleSyncSkylight));
    r8 = DYMsg(self, @selector(isNativeSkylightScrolling));
    if ((r8 & 1)) goto label_0x091a8c;
    r9 = DYCallSDK(CACurrentMediaTime, r8, v30);
    r10 = DYMsg(self, @selector(lastNativeSkylightRefreshReq));
    if ((d8 - d0) <= 1) goto label_0x091a94;

label_0x091a8c: ;
    return;

label_0x091a94: ;
    r11 = DYMsg(self, @selector(nativeSkylightView));
    r12 = DYCallSDK(NSSelectorFromString, @"refreshWithIgnoreFrequency:");
    r13 = DYMsg(r11, @selector(methodSignatureForSelector:), r12);
    r14 = DYMsg(r13, @selector(numberOfArguments));
    if (r14 != 3) goto label_0x091b00;
    r15 = DYMsg(r13, @selector(getArgumentTypeAtIndex:), 2);
    r16 = DYCallSDK(memchr, "BcC", (*DYVal(r15)), 4);
    if (!r16) goto label_0x091b00;
    r17 = DYMsg(r13, @selector(methodReturnType));
    if ((*DYVal(r17)) != 0x76) goto label_0x091b00;
    r18 = DYCallSDK(CACurrentMediaTime, r17, (*DYVal(r15)), 4);
    r19 = DYMsg(self, @selector(setLastNativeSkylightRefreshReq:), 4);
    r20 = DYMsg(r11, r12, 1);

label_0x091b04: ;
    return;
    if (w1 != 1) goto label_0x091b24;
    r21 = DYCallSDK(objc_begin_catch, r11);
    r22 = DYCallSDK(objc_end_catch, r21);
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
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x091b54..0x091c48]
- (void)resumePrefetchOnAppearIfNeeded:(id)resumePrefetchOnAppearIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    if (!r2) goto label_0x091c3c;
    if (!resumePrefetchOnAppearIfNeeded) goto label_0x091b9c;
    goto label_0x091bb4;

label_0x091b9c: ;
    r3 = DYMsg(self, @selector(chatListVC));
    if (!r3) goto label_0x091c38;

label_0x091bb4: ;
    r4 = DYCallSDK(CACurrentMediaTime);
    r5 = DYMsg(self, @selector(accumulatedChatsById));
    r6 = DYMsg(r5, @selector(count));
    r7 = DYMsg(self, @selector(lastPrefetchFinishedAt));
    if (d0 <= 0.0) goto label_0x091bf8;
    r8 = DYMsg(self, @selector(lastPrefetchFinishedAt));
    goto label_0x091bfc;

label_0x091bf8: ;

label_0x091bfc: ;
    r9 = DYMsg(self, @selector(hasRequestedLoadMore));
    if (r9) goto label_0x091c38;
    if (!(v8 & 1)) goto label_0x091c38;
    r10 = DYMsg(self, @selector(setAutoLoadMoreSteps:), 0);
    r11 = DYMsg(self, @selector(setStagnantLoadMoreRounds:), 0);
    r12 = DYMsg(self, @selector(setAutoPrefetchCompletedOnce:), 0);
    r13 = DYMsg(self, @selector(triggerNativeLoadMoreIfNeeded:), r3);

label_0x091c3c: ;
    return;

label_0x091c38: ;
    return;
}

// [0x091c48..0x091c74]
- (void)handleConfigChanged {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = DYMsg(loadCachedAvatarsForKey, @selector(isEqualToString:), @"tkks.msg.cachedDaily.v1");
    if (!r1) goto label_0x091cf8;
    r2 = hook_or_fn_0x0a43ec(r1, v30, @"tkks.msg.cachedDaily.v1");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(stringForKey:), @"tkks.msg.cachedDaily.owner");
    r5 = DYMsg(r2, @selector(length));
    if (!r5) goto label_0x0920d8;
    r6 = DYMsg(r2, @selector(isEqualToString:), r4);
    if (!(r6 & 1)) goto label_0x0920d8;

label_0x091cf8: ;
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(arrayForKey:), loadCachedAvatarsForKey);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, loadCachedAvatarsForKey);
    if (!(r10 & 1)) goto label_0x0920c8;
    r11 = DYMsg(r8, @selector(count));
    if (!r11) goto label_0x0920c8;
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r13) goto label_0x0920bc;

label_0x091d80: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x091d94;
    r14 = DYCallSDK(objc_enumerationMutation, r8);

label_0x091d94: ;
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x0920a4;
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURL");
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"avatarURL");
    if (!(r19 & 1)) goto label_0x091de8;
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURL");
    r21 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, @"displayName");
    if (!(r23 & 1)) goto label_0x091e20;
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    goto label_0x091e24;

label_0x091e20: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"isSystemShortcut");
    r26 = DYMsg(r25, @selector(boolValue));
    r27 = DYMsg(0, @selector(length));
    if (!r27) goto label_0x09208c;
    r28 = DYMsg(r20, @selector(length));
    if (((r28 != 0) & 1)) goto label_0x091e70;
    r29 = DYMsg(loadCachedAvatarsForKey, @selector(isEqualToString:), @"tkks.msg.cachedDaily.v1");
    if (!r29) goto label_0x09208c;
    r30 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"identifier");
    r32 = DYMsg(objc_getClass("NSString"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32, @"identifier");
    if (!(r33 & 1)) goto label_0x091ec4;
    r34 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"identifier");

label_0x091ec4: ;
    r35 = DYMsg(r30, @selector(setIdentifier:), v2);
    if (!(r33 & 1)) goto label_0x091ed4;
    r36 = DYMsg(r30, @selector(setDisplayName:), 0);
    r37 = DYMsg(r30, @selector(setAvatarURL:), r20);
    r38 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r39 = DYMsg(objc_getClass("NSString"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r38, r39, @"uid");
    if (!(r40 & 1)) goto label_0x091f2c;
    r41 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x091f30;

label_0x091f2c: ;

label_0x091f30: ;
    r42 = DYMsg(r30, @selector(setUid:), v2);
    if (!(r40 & 1)) goto label_0x091f48;
    r43 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"secUid");
    r44 = DYMsg(objc_getClass("NSString"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r43, r44, @"secUid");
    if (!(r45 & 1)) goto label_0x091f84;
    r46 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"secUid");
    goto label_0x091f88;

label_0x091f84: ;

label_0x091f88: ;
    r47 = DYMsg(r30, @selector(setSecUid:), v2);
    if (!(r45 & 1)) goto label_0x091fa0;
    r48 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"conversationID");
    r49 = DYMsg(objc_getClass("NSString"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r48, r49, @"conversationID");
    if (!(r50 & 1)) goto label_0x091fe0;
    r51 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"conversationID");
    goto label_0x091fe4;

label_0x091fe0: ;

label_0x091fe4: ;
    r52 = DYMsg(r30, @selector(setConversationID:), v2);
    if (!(r50 & 1)) goto label_0x091ff4;
    if (!r26) goto label_0x092064;
    r53 = DYMsg(0, @selector(isEqualToString:), @"状态设置");
    if (!r53) goto label_0x092068;
    r54 = DYMsg(r20, @selector(length));
    if (r54) goto label_0x092070;
    r55 = DYMsg(self, @selector(cachedStatusShortcutIcon));
    if (r55) goto label_0x09204c;
    r56 = DYMsg(self, @selector(defaultStatusShortcutIcon));

label_0x09204c: ;
    r57 = DYMsg(r30, @selector(setFallbackImage:), v2);
    if (r55) goto label_0x09205c;
    goto label_0x092070;

label_0x092064: ;

label_0x092068: ;

label_0x092070: ;
    r58 = DYMsg(r30, @selector(setIsSystemShortcut:), r26);
    r59 = DYMsg(r12, @selector(addObject:), r30);
    if ((0 + 1) < r13) goto label_0x091d88;
    r60 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r60) goto label_0x091d80;
    goto label_0x0920d0;
    goto label_0x0920e8;
    if (stack_chk_guard != NSArray0__struct) goto label_0x092100;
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
    r1 = DYMsg(saveCachedAvatars, @selector(count));
    if (!r1) goto label_0x0924e8;
    r2 = DYMsg(forKey, @selector(isEqualToString:), @"tkks.msg.cachedDaily.v1");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(saveCachedAvatars, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xe0, 16);
    if (!r4) goto label_0x092420;

label_0x09217c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x092190;
    r5 = DYCallSDK(objc_enumerationMutation, saveCachedAvatars);

label_0x092190: ;
    r6 = DYMsg(v8[0], @selector(displayName));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x092408;
    if (!r2) goto label_0x0921fc;
    r8 = DYMsg(v8[0], @selector(identifier));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x092214;
    r10 = DYMsg(v8[0], @selector(identifier));
    r11 = DYMsg(r10, @selector(hasPrefix:), @"vm:");
    if (!(r11 & 1)) goto label_0x092270;
    goto label_0x092408;

label_0x0921fc: ;
    r12 = DYMsg(v0, @selector(displayName));
    r13 = DYMsg(r12, @selector(isEqualToString:), @"抖音会话");
    if (!(r13 & 1)) goto label_0x09221c;
    goto label_0x092408;

label_0x09221c: ;
    r14 = DYMsg(v8[0], @selector(displayName));
    r15 = DYMsg(r14, @selector(isEqualToString:), @"群聊");
    if ((r15 & 1)) goto label_0x092408;
    r16 = DYMsg(v8[0], @selector(avatarURL));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x092260;
    goto label_0x092270;

label_0x092260: ;
    r18 = DYMsg(v8[0], @selector(isSystemShortcut));
    if (!(r18 & 1)) goto label_0x092408;

label_0x092270: ;
    r19 = DYMsg(v8[0], @selector(identifier));
    r20 = DYMsg(v8[0], @selector(displayName));
    r21 = DYMsg(v8[0], @selector(avatarURL));
    r22 = DYMsg(v8[0], @selector(uid));
    r23 = DYMsg(v8[0], @selector(secUid));
    r24 = DYMsg(v8[0], @selector(conversationID));
    r25 = DYMsg(v8[0], @selector(isSystemShortcut));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r25);
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa8, &local_0x70, 7);
    r28 = DYMsg(r3, @selector(addObject:), r27);
    if ((r2 & 1)) goto label_0x092408;
    r29 = DYMsg(r3, @selector(count));
    if (r29 > 13) goto label_0x092420;
    if ((0 + 1) < r4) goto label_0x092184;
    r30 = DYMsg(saveCachedAvatars, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xe0, 16);
    if (r30) goto label_0x09217c;
    r31 = DYMsg(r3, @selector(count));
    if (!r31) goto label_0x0924e4;
    r32 = DYMsg(@selector(iconOnlyMode), @selector(isEqualToString:), @"tkks.msg.cachedDaily.v1");
    if (!r32) goto label_0x0924c4;
    r33 = hook_or_fn_0x0a43ec(r32, @"tkks.msg.cachedDaily.v1", &local_0xe0);
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x0924e0;
    r35 = DYMsg(r2, @selector(activeLoginUID));
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x092498;
    r37 = DYMsg(r2, @selector(activeLoginUID));
    r38 = DYMsg(r37, @selector(isEqualToString:), r33);
    if (r38) goto label_0x09249c;
    goto label_0x0924e0;

label_0x09249c: ;
    r39 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r40 = DYMsg(r39, @selector(setObject:forKey:), r33, @"tkks.msg.cachedDaily.owner");

label_0x0924c4: ;
    r41 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r42 = DYMsg(r41, @selector(setObject:forKey:), r3, @selector(iconOnlyMode));
    if (stack_chk_guard != v8) goto label_0x092500;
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x092544;
    (DYVal(&local_0x8[0x10]))(&local_0x8, _cmd);
    return;
    goto label_0x092548;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = DYMsg(self, @selector(setChatListVC:), scheduleSyncChatListFromVC);
    r2 = DYMsg(self, @selector(syncScheduled));
    if ((r2 & 1)) goto label_0x0925b8;
    r3 = DYMsg(self, @selector(setSyncScheduled:), 1);
    *&local_0x28 = /* weak */ self;
    r4 = DYCallSDK(dispatch_time, 0, 0x7270e00, 1);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x0);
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(tableView, @selector(dataSource));
    if (!r3) goto label_0x09268c;
    r4 = DYMsg(tableView, @selector(dataSource));
    r5 = (DYVal(&local_0x118[0x10]))(&local_0x118, r4, collectPaginationHoldersForVC, tableView);

label_0x09268c: ;
    r6 = DYMsg(tableView, @selector(delegate));
    if (!r6) goto label_0x0926c8;
    r7 = DYMsg(tableView, @selector(delegate));
    r8 = (DYVal(&local_0x118[0x10]))(&local_0x118, r7);

label_0x0926c8: ;
    if (!collectPaginationHoldersForVC) goto label_0x0926d8;
    return (DYVal(&local_0x118[0x10]))(&local_0x118, collectPaginationHoldersForVC);

label_0x0926d8: ;
    r9 = DYMsg(self, @selector(messageTabVC));
    if (!r9) goto label_0x092790;
    r10 = DYMsg(self, @selector(messageTabVC));
    r11 = (DYVal(&local_0x118[0x10]))(&local_0x118, r10);
    r12 = DYMsg(self, @selector(messageTabVC));
    r13 = DYMsg(r12, @selector(childViewControllers));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r14) goto label_0x09278c;

label_0x092754: ;
    if ((*DYVal(v8)) == (*&local_0x118[0x10])) goto label_0x092764;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x092764: ;
    r16 = (DYVal(&local_0x118[0x10]))(&local_0x118, v8[0]);
    if ((0 + 1) < r14) goto label_0x092758;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r17) goto label_0x092754;

label_0x092790: ;
    r18 = DYMsg(r1, @selector(copy));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (!r19) goto label_0x0928e8;

label_0x0927d8: ;

label_0x0927dc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0927ec;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x0927ec: ;
    r21 = DYMsg(@[@"chatListDataController", @"dataController", @"listDataController", @"chatDataSource", @"chatListDataSource", @"officialDataSource", @"viewModel", @"dataManager", @"manager", @"datasource", @"dataSource"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r21) goto label_0x0928cc;

label_0x092810: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x092820;
    r22 = DYCallSDK(objc_enumerationMutation, @[@"chatListDataController", @"dataController", @"listDataController", @"chatDataSource", @"chatListDataSource", @"officialDataSource", @"viewModel", @"dataManager", @"manager", @"datasource", @"dataSource"]);

label_0x092820: ;
    r23 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x148, 1);
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], r23);
    if (!r24) goto label_0x0928b0;
    r25 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, v8[0], r23);
    if ((r26 & 1)) goto label_0x0928b0;
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r24, r27, v8[0], r23);
    if ((r28 & 1)) goto label_0x0928b0;
    r29 = DYMsg(objc_getClass("NSString"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r24, r29, v8[0], r23);
    if ((r30 & 1)) goto label_0x0928b0;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r24, r31, v8[0], r23);
    if ((r32 & 1)) goto label_0x0928b0;
    return (DYVal(&local_0x118[0x10]))(&local_0x118, r24, v8[0], r23);
    if ((0 + 1) < r21) goto label_0x092814;
    r33 = DYMsg(@[@"chatListDataController", @"dataController", @"listDataController", @"chatDataSource", @"chatListDataSource", @"officialDataSource", @"viewModel", @"dataManager", @"manager", @"datasource", @"dataSource"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r33) goto label_0x092810;

label_0x0928cc: ;
    if ((r23 + 1) < v8) goto label_0x0927dc;
    r34 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (r34) goto label_0x0927d8;

label_0x0928e8: ;
    if (stack_chk_guard != v8) goto label_0x09292c;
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), nativeTableViewForVC, @[@"tableView"]);
    r2 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, nativeTableViewForVC, @[@"tableView"]);
    if (!(r3 & 1)) goto label_0x092988;
    goto label_0x092a34;
    r4 = DYMsg(nativeTableViewForVC, @selector(isViewLoaded));
    if (!r4) goto label_0x092a30;
    r5 = DYMsg(nativeTableViewForVC, @selector(view));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r5);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x092a2c;
    r8 = DYMsg(r6, @selector(firstObject));
    r9 = DYMsg(r6, @selector(removeObjectAtIndex:), 0);
    r10 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r8, r10, 0, @[@"tableView"]);
    if (!(r11 & 1)) goto label_0x092a0c;
    r12 = DYMsg(self, @selector(overlayView));
    if (r8 != r12) goto label_0x092a48;

label_0x092a0c: ;
    r13 = DYMsg(r8, @selector(subviews));
    r14 = DYMsg(r6, @selector(addObjectsFromArray:), r13);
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
    r1 = DYMsg(nativeTableTotalRows, @selector(numberOfSections));

label_0x092a74: ;
    if (v22 == 0) goto label_0x092a94;
    r2 = DYMsg(nativeTableTotalRows, @selector(numberOfRowsInSection:), 0);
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
    r1 = DYMsg(self, @selector(nativeTableViewForVC:), nativeHasMoreChatsForVC);
    if (!r1) goto label_0x092b0c;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"mj_footer", @"awe_footer", @"loadMoreFooter"]);
    if (!r2) goto label_0x092b14;
    goto label_0x092b2c;

label_0x092b04: ;
    goto label_0x092be0;

label_0x092b0c: ;
    goto label_0x092b50;

label_0x092b14: ;
    r3 = DYMsg(r1, @selector(tableFooterView));
    if (!r3) goto label_0x092b50;

label_0x092b2c: ;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r3, @[@"state"], 0);
    if (r4 != 5) goto label_0x092b50;
    goto label_0x092bd8;
    r5 = DYMsg(0, @selector(collectPaginationHoldersForVC:tableView:), nativeHasMoreChatsForVC, r1);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x092bb4;

label_0x092b7c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x092b8c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), (*DYVal(v8))[0], @[@"hasMore", @"hasMoreData", @"hasMoreChats", @"canLoadMore", @"canLoadMoreForChatListTarget"], 0);
    if ((r8 & 1)) goto label_0x092bd0;
    if ((0 + 1) < r6) goto label_0x092b80;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x092b7c;
    r10 = DYMsg(0, @selector(autoPrefetchCompletedOnce));
    if (!r10) goto label_0x092bd4;
    r11 = DYMsg(0, @selector(deepLoadAllManualMode));
    goto label_0x092bd8;

label_0x092bd4: ;
    if (stack_chk_guard != v8) goto label_0x092bf8;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    if (!triggerSingleNativePaginationForVC) goto label_0x093324;
    if (!r2) goto label_0x093324;
    r3 = DYMsg(r1, @selector(nativeTableViewForVC:), triggerSingleNativePaginationForVC);
    if (!r3) goto label_0x092f18;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(@[@"mj_footer", @"awe_footer", @"loadMoreFooter", @"footer", @"tableFooterView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, (v29 - 0xf0), 16);
    if (!r5) goto label_0x092d30;

label_0x092ca4: ;

label_0x092ca8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x092cb8;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"mj_footer", @"awe_footer", @"loadMoreFooter", @"footer", @"tableFooterView"]);

label_0x092cb8: ;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 1);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, r7);
    if (!r8) goto label_0x092d10;
    r9 = DYMsg(r4, @selector(containsObject:), r8);
    if ((r9 & 1)) goto label_0x092d10;
    r10 = DYMsg(r4, @selector(addObject:), r8);
    if ((0 + 1) < r5) goto label_0x092ca8;
    r11 = DYMsg(@[@"mj_footer", @"awe_footer", @"loadMoreFooter", @"footer", @"tableFooterView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, (v29 - 0xf0), 16);
    if (r11) goto label_0x092ca4;
    r12 = DYMsg(r3, @selector(subviews));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x4d8, 16);
    if (!r13) goto label_0x092dfc;

label_0x092d7c: ;

label_0x092d80: ;
    if ((*DYVal(v8)) == (*v8[0])) goto label_0x092d90;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x092d90: ;
    r15 = DYMsg(v8[0], @selector(class));
    r16 = DYCallSDK(NSStringFromClass, r15);
    r17 = DYMsg(r16, @selector(containsString:), @"Footer");
    if ((r17 & 1)) goto label_0x092dcc;
    r18 = DYMsg(r16, @selector(containsString:), @"LoadMore");
    if ((r18 & 1)) goto label_0x092dcc;
    r19 = DYMsg(r16, @selector(containsString:), @"Refresh");
    if (!r19) goto label_0x092ddc;

label_0x092dcc: ;
    r20 = DYMsg(r4, @selector(containsObject:), v8[0]);
    if ((r20 & 1)) goto label_0x092ddc;
    r21 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r13) goto label_0x092d80;
    r22 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x4d8, 16);
    if (r22) goto label_0x092d7c;
    r23 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x458, 16);
    if (!r23) goto label_0x092f24;

label_0x092e30: ;

label_0x092e34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x092e44;
    r24 = DYCallSDK(objc_enumerationMutation, r4);

label_0x092e44: ;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"state"], 0);
    if (r25 == 5) goto label_0x092ef8;
    if (r25 == 3) goto label_0x092ef4;
    r26 = DYMsg(@[@"beginRefreshing", @"executeRefreshingCallback", @"startLoading", @"triggerLoadMore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x3d8, 16);
    if (!r26) goto label_0x092ef8;

label_0x092e8c: ;

label_0x092e90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x092ea0;
    r27 = DYCallSDK(objc_enumerationMutation, @[@"beginRefreshing", @"executeRefreshingCallback", @"startLoading", @"triggerLoadMore"]);

label_0x092ea0: ;
    r28 = DYCallSDK(NSSelectorFromString, v8[0]);
    r29 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r28);
    if (!(r29 & 1)) goto label_0x092ecc;
    r30 = DYMsg(v8[0], @selector(class));
    r31 = DYCallSDK(class_getInstanceMethod, r30, r28);
    if (!r31) goto label_0x092ecc;
    r32 = DYCallSDK(method_getNumberOfArguments, r31, r28);
    if (r32 == 2) goto label_0x092eec;
    if ((0 + 1) < r26) goto label_0x092e90;
    r33 = DYMsg(@[@"beginRefreshing", @"executeRefreshingCallback", @"startLoading", @"triggerLoadMore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x3d8, 16);
    if (r33) goto label_0x092e8c;
    goto label_0x092ef8;
    r34 = DYMsg(v8[0], r28, &local_0x130);
    if ((0 + 1) < r23) goto label_0x092e34;
    r35 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x458, 16);
    if (r35) goto label_0x092e30;
    goto label_0x092f28;

label_0x092f18: ;
    goto label_0x092f34;

label_0x092f24: ;

label_0x092f34: ;
    r36 = DYMsg(v0, @selector(collectPaginationHoldersForVC:tableView:), v2, v3);
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x358, 16);
    if (!r37) goto label_0x093190;

label_0x092f84: ;

label_0x092f88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x092f98;
    r38 = DYCallSDK(objc_enumerationMutation, r36);

label_0x092f98: ;
    r39 = DYMsg(@[@"loadMore", @"loadMoreData", @"loadMoreChats", @"loadMoreConversations", @"loadMoreChatList", @"fetchMore", @"fetchMoreData", @"fetchMoreChats", @"loadNextPage", @"triggerLoadMore", @"loadMoreDataIfNeed", @"p_loadMoreData"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2d8, 16);
    if (!r39) goto label_0x093020;

label_0x092fbc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x092fcc;
    r40 = DYCallSDK(objc_enumerationMutation, @[@"loadMore", @"loadMoreData", @"loadMoreChats", @"loadMoreConversations", @"loadMoreChatList", @"fetchMore", @"fetchMoreData", @"fetchMoreChats", @"loadNextPage", @"triggerLoadMore", @"loadMoreDataIfNeed", @"p_loadMoreData"]);
    r41 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r42 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r41);
    if (!(r42 & 1)) goto label_0x092ff4;
    r43 = DYMsg(v8[0], @selector(class));
    r44 = DYCallSDK(class_getInstanceMethod, r43, r41);
    if (!r44) goto label_0x092ff4;
    r45 = DYCallSDK(method_getNumberOfArguments, r44, r41);
    if (r45 == 2) goto label_0x093014;
    if ((0 + 1) < r39) goto label_0x092fc0;
    r46 = DYMsg(@[@"loadMore", @"loadMoreData", @"loadMoreChats", @"loadMoreConversations", @"loadMoreChatList", @"fetchMore", @"fetchMoreData", @"fetchMoreChats", @"loadNextPage", @"triggerLoadMore", @"loadMoreDataIfNeed", @"p_loadMoreData"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2d8, 16);
    if (r46) goto label_0x092fbc;
    goto label_0x093020;
    r47 = DYMsg(v8[0], r41, &local_0xb0);
    r48 = DYMsg(@[@"loadRemainingChatListWithCompletion:", @"loadMoreWithCompletion:", @"loadMoreDataWithCompletion:", @"fetchMoreWithCompletion:", @"loadMoreChatsWithCompletion:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x258, 16);
    if (!r48) goto label_0x093148;

label_0x09303c: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x09304c;
    r49 = DYCallSDK(objc_enumerationMutation, @[@"loadRemainingChatListWithCompletion:", @"loadMoreWithCompletion:", @"loadMoreDataWithCompletion:", @"fetchMoreWithCompletion:", @"loadMoreChatsWithCompletion:"]);
    r50 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r51 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r50);
    if (!(r51 & 1)) goto label_0x0930ac;
    r52 = DYMsg(v8[0], @selector(class));
    r53 = DYCallSDK(class_getInstanceMethod, r52, r50);
    if (!r53) goto label_0x0930ac;
    r54 = DYCallSDK(method_getNumberOfArguments, r53, r50);
    if (r54 != 3) goto label_0x0930ac;
    r55 = DYCallSDK(method_getArgumentType, r53, 2, &local_0x230, 32);
    if ((*DYVal(v8)) != 64) goto label_0x0930ac;
    if ((*DYVal(v8)) == 63) goto label_0x0930cc;
    if ((0 + 1) < r48) goto label_0x093040;
    r56 = DYMsg(@[@"loadRemainingChatListWithCompletion:", @"loadMoreWithCompletion:", @"loadMoreDataWithCompletion:", @"fetchMoreWithCompletion:", @"loadMoreChatsWithCompletion:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x258, 16);
    if (r56) goto label_0x09303c;
    goto label_0x093148;

label_0x0930cc: ;
    *&local_0x68 = /* weak */ self;
    *&local_0x60 = /* weak */ triggerSingleNativePaginationForVC;
    r57 = DYMsg(v8[0], r50, &local_0x30);
    if ((0 + 1) < r37) goto label_0x092f88;
    goto label_0x09317c;
    if (r50 != 1) goto label_0x093348;
    r58 = DYCallSDK(objc_begin_catch, &local_0x68, r50, &local_0x30);
    r59 = DYCallSDK(objc_end_catch, r58, r50, &local_0x30);
    goto label_0x093130;
    if (r50 != 1) goto label_0x093398;
    r60 = DYCallSDK(objc_begin_catch, r59, r50, &local_0x30);
    r61 = DYCallSDK(objc_end_catch, r60, r50, &local_0x30);
    goto label_0x093020;

label_0x09317c: ;
    r62 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x358, 16);
    if (r62) goto label_0x092f84;

label_0x093190: ;
    if (((r3 == 0) & 1)) goto label_0x09331c;
    r63 = DYMsg(r3, @selector(numberOfSections));

label_0x0931ac: ;
    if (r63 <= 0) goto label_0x093200;
    r64 = DYMsg(r3, @selector(numberOfRowsInSection:), (r63 - 1));
    if (r63 < 0) goto label_0x0931ac;
    r65 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), (r64 - 1), (r63 - 1));
    if (!r65) goto label_0x09320c;
    r66 = DYMsg(r3, @selector(scrollToRowAtIndexPath:atScrollPosition:animated:), r65, 3, 0);
    r67 = DYMsg(r3, @selector(layoutIfNeeded));
    goto label_0x093210;

label_0x093200: ;
    goto label_0x093210;

label_0x09320c: ;
    r68 = DYMsg(r3, @selector(contentSize));
    r69 = DYMsg(r3, @selector(bounds));
    r70 = DYMsg(r3, @selector(setContentOffset:animated:), 0, v3);
    r71 = DYMsg(r3, @selector(layoutIfNeeded));
    r72 = DYMsg(r3, @selector(setContentOffset:animated:), 0, v3);
    r73 = DYMsg(r3, @selector(layoutIfNeeded));
    r74 = DYMsg(r3, @selector(delegate));
    if (((r74 == 0) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x0932c0;
    r75 = DYCallSDK(objc_opt_respondsToSelector, r74, @selector(tableView:willDisplayCell:forRowAtIndexPath:), 0);
    if (!(r75 & 1)) goto label_0x0932c4;
    r76 = DYMsg(r3, @selector(cellForRowAtIndexPath:), 0);
    if (!r76) goto label_0x0932b4;
    r77 = DYMsg(r74, @selector(tableView:willDisplayCell:forRowAtIndexPath:), r3, r76, 0);
    goto label_0x0932c4;

label_0x0932c0: ;
    if (!r74) goto label_0x093310;

label_0x0932c4: ;
    r78 = DYCallSDK(objc_opt_respondsToSelector, r74, @selector(scrollViewDidScroll:));
    if (!(r78 & 1)) goto label_0x0932dc;
    r79 = DYMsg(r74, @selector(scrollViewDidScroll:), r3);

label_0x0932dc: ;
    r80 = DYCallSDK(objc_opt_respondsToSelector, r74, @selector(scrollViewDidEndDragging:willDecelerate:));
    if (!(r80 & 1)) goto label_0x0932f8;
    r81 = DYMsg(r74, @selector(scrollViewDidEndDragging:willDecelerate:), r3, 0);

label_0x0932f8: ;
    r82 = DYCallSDK(objc_opt_respondsToSelector, r74, @selector(scrollViewDidEndDecelerating:));
    if (!(r82 & 1)) goto label_0x093310;
    r83 = DYMsg(r74, @selector(scrollViewDidEndDecelerating:), r3);
    if (stack_chk_guard != 1) goto label_0x093344;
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
    r84 = DYCallSDK(objc_begin_catch, &local_0x68);
    r85 = DYCallSDK(objc_end_catch, r84);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    if (!triggerNativeLoadMoreIfNeeded) goto label_0x093548;
    if (!r2) goto label_0x093548;
    r3 = DYMsg(self, @selector(nativeTableViewForVC:), triggerNativeLoadMoreIfNeeded);
    r4 = DYMsg(self, @selector(nativeHasMoreChatsForVC:), triggerNativeLoadMoreIfNeeded);
    r5 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r6 = DYMsg(r5, @selector(setHasMoreFriends:), r4);
    r7 = DYMsg(self, @selector(deepLoadAllManualMode));
    r8 = DYMsg(self, @selector(deepLoadAllManualMode));
    r9 = DYMsg(self, @selector(deepLoadAllManualMode));
    if (!r4) goto label_0x0934e0;
    r10 = DYMsg(self, @selector(hasRequestedLoadMore));
    if ((r10 & 1)) goto label_0x0934e0;
    r11 = DYMsg(self, @selector(autoLoadMoreSteps));
    if (r11 >= ((r7 != 0) ? DYVal(60 ) : DYVal(28))) goto label_0x0934e0;
    r12 = DYMsg(self, @selector(stagnantLoadMoreRounds));
    if (r12 >= ((r8 == 0) ? 4 : (4 + 1))) goto label_0x0934e0;
    r13 = DYMsg(self, @selector(accumulatedChatsById));
    r14 = DYMsg(r13, @selector(count));
    if (r14 >= ((r9 != 0) ? DYVal(0xbb8 ) : DYVal(0x5dc))) goto label_0x0934e0;
    r15 = DYMsg(self, @selector(autoLoadMoreSteps));
    if (r15) goto label_0x093590;
    r16 = DYCallSDK(CACurrentMediaTime, r15, v30, r4);
    r17 = DYMsg(self, @selector(deepLoadAllManualMode));
    if ((r17 & 1)) goto label_0x0934cc;
    r18 = DYMsg(self, @selector(autoPrefetchCompletedOnce));
    if (!r18) goto label_0x0934cc;
    r19 = DYMsg(self, @selector(lastAutoPrefetchStart));
    if ((d8 - triggerNativeLoadMoreIfNeeded) > 12) goto label_0x093544;
    r20 = DYMsg(self, @selector(setLastAutoPrefetchStart:), r4);
    if (!r3) goto label_0x093554;
    r21 = DYMsg(r3, @selector(contentOffset));
    goto label_0x093558;

label_0x0934e0: ;
    r22 = DYMsg(self, @selector(hasRequestedLoadMore));
    if ((r22 & 1)) goto label_0x093544;
    r23 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r24 = DYMsg(r23, @selector(setSyncingFriends:), 0);
    r25 = DYMsg(self, @selector(setAutoPrefetchCompletedOnce:), 1);
    r26 = DYMsg(self, @selector(setDeepLoadAllManualMode:), 0);
    r27 = DYCallSDK(CACurrentMediaTime, r26, 0);
    r28 = DYMsg(self, @selector(setLastPrefetchFinishedAt:), 0);
    if (!r3) goto label_0x093544;
    r29 = DYMsg(r3, @selector(contentOffset));
    if (d1 <= 0.0) goto label_0x093544;
    r30 = DYMsg(self, @selector(savedNativeTableOffset));
    r31 = DYMsg(r3, @selector(setContentOffset:animated:), 0, v3);
    return;

label_0x093558: ;
    r32 = DYMsg(self, @selector(setSavedNativeTableOffset:), v2);
    r33 = DYMsg(self, @selector(nativeTableTotalRows:), r3);
    r34 = DYMsg(self, @selector(setLastLoadMoreNativeRows:), r33);
    r35 = DYMsg(self, @selector(accumulatedChatsById));
    r36 = DYMsg(r35, @selector(count));
    r37 = DYMsg(self, @selector(setLastLoadMoreChatCount:), r36);
    r38 = DYMsg(self, @selector(setHasRequestedLoadMore:), 1);
    r39 = DYMsg(self, @selector(autoLoadMoreSteps));
    r40 = DYMsg(self, @selector(setAutoLoadMoreSteps:), (r39 + 1));
    r41 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r42 = DYMsg(r41, @selector(setSyncingFriends:), 1);
    r43 = DYMsg(self, @selector(nativeTableTotalRows:), r3);
    r44 = DYMsg(self, @selector(accumulatedChatsById));
    r45 = DYMsg(r44, @selector(count));
    r46 = DYMsg(self, @selector(triggerSingleNativePaginationForVC:), triggerNativeLoadMoreIfNeeded);
    r47 = DYMsg(self, @selector(stagnantLoadMoreRounds));
    if (r47 != 1) goto label_0x093600;
    goto label_0x093634;
    r48 = DYMsg(self, @selector(stagnantLoadMoreRounds));
    if (r48 != 2) goto label_0x093618;
    goto label_0x093634;
    r49 = DYMsg(self, @selector(stagnantLoadMoreRounds));

label_0x093634: ;
    *&local_0x58 = /* weak */ self;
    *&local_0x50 = /* weak */ triggerNativeLoadMoreIfNeeded;
    r50 = DYCallSDK(dispatch_time, 0, triggerNativeLoadMoreIfNeeded);
    r51 = DYCallSDK(dispatch_after, r50, dispatch_main_q, &local_0x0);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x093908;
    r2 = DYMsg(self, @selector(setChatListVC:), syncChatListFromVC);
    r3 = hook_or_fn_0x0a43ec(r2, v30, syncChatListFromVC);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x093968;
    r5 = DYMsg(self, @selector(activeLoginUID));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x093964;
    r7 = DYMsg(self, @selector(activeLoginUID));
    r8 = DYMsg(r3, @selector(isEqualToString:), r7);
    if ((r8 & 1)) goto label_0x093968;
    r9 = DYMsg(self, @selector(accumulatedChatsById));
    r10 = DYMsg(r9, @selector(removeAllObjects));
    r11 = DYMsg(self, @selector(accumulatedChatOrder));
    r12 = DYMsg(r11, @selector(removeAllObjects));
    r13 = DYMsg(self, @selector(setReadMarkersLoadedUID:), 0);
    r14 = DYMsg(self, @selector(changedUnreadModels));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    r16 = DYMsg(self, @selector(resetDailyRecovery));
    r17 = DYMsg(self, @selector(dailySnapshotGeneration));
    r18 = DYMsg(self, @selector(setDailySnapshotGeneration:), (r17 + 1));
    r19 = DYMsg(self, @selector(setCachedDailyShortcutIcon:), 0);
    r20 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r21 = DYMsg(r20, @selector(removeObjectForKey:), @"tkks.msg.cachedDaily.v1");
    r22 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r23 = DYMsg(r22, @selector(removeObjectForKey:), @"tkks.msg.cachedDaily.owner");
    r24 = DYMsg(self, @selector(setLastOrbitSnapshotSignature:), 0);
    r25 = DYMsg(self, @selector(setLastDailyTapID:), 0);
    r26 = DYMsg(self, @selector(setLastDailyTapTime:), 0);
    r27 = DYMsg(self, @selector(storyExpiryTimer));
    r28 = DYMsg(r27, @selector(invalidate));
    r29 = DYMsg(self, @selector(setLastDailySnapshotSignature:), 0);
    r30 = DYMsg(self, @selector(overlayView));
    r31 = DYMsg(r30, @selector(store));
    r32 = DYMsg(r31, @selector(updateWithDailySkylightItems:), NSArray0__struct);
    r33 = DYMsg(self, @selector(overlayView));
    r34 = DYMsg(r33, @selector(store));
    r35 = DYMsg(r34, @selector(updateWithSkylightItems:), NSArray0__struct);
    r36 = DYMsg(self, @selector(overlayView));
    r37 = DYMsg(r36, @selector(store));
    r38 = DYMsg(r37, @selector(updateWithChatItems:), NSArray0__struct);
    r39 = DYMsg(self, @selector(overlayView));
    r40 = DYMsg(r39, @selector(reloadAllData));
    r41 = DYMsg(self, @selector(scheduleSyncSkylight));
    r42 = DYMsg(self, @selector(setLastChatSnapshotSignature:), 0);
    r43 = DYMsg(self, @selector(setAutoLoadMoreSteps:), 0);
    r44 = DYMsg(self, @selector(setStagnantLoadMoreRounds:), 0);
    r45 = DYMsg(self, @selector(setAutoPrefetchCompletedOnce:), 0);
    goto label_0x093968;

label_0x093908: ;
    *&local_0x4d0 = /* weak */ syncChatListFromVC;
    r46 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x4a0);
    goto label_0x094c74;

label_0x093968: ;
    r47 = DYMsg(r3, @selector(length));
    if (!r47) goto label_0x09397c;
    r48 = DYMsg(self, @selector(setActiveLoginUID:), r3);

label_0x09397c: ;
    r49 = DYMsg(self, @selector(ensureReadMarkersLoaded));
    r50 = DYMsg(self, @selector(attachOverlayIfPossible));
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), syncChatListFromVC, @[@"chatList"]);
    r52 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), syncChatListFromVC, @[@"chatListDataController", @"viewModel"]);
    r53 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r52, @[@"chatArray", @"chatList"]);
    r54 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54, r52, @[@"chatArray", @"chatList"]);
    if (!(r55 & 1)) goto label_0x093a34;
    r56 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r51, r56, r52, @[@"chatArray", @"chatList"]);
    if (!(r57 & 1)) goto label_0x093a28;
    r58 = DYMsg(r53, @selector(count));
    r59 = DYMsg(r51, @selector(count));
    if (r58 <= r59) goto label_0x093a34;
    r60 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r53, r60, r52, @[@"chatArray", @"chatList"]);
    if (!(r61 & 1)) goto label_0x093a60;
    r62 = DYMsg(r53, @selector(copy));
    r63 = DYMsg(r62, @selector(count));
    if (!r63) goto label_0x093bdc;
    r64 = DYMsg(self, @selector(pendingEmptySyncGeneration));
    r65 = DYMsg(self, @selector(setPendingEmptySyncGeneration:), (r64 + 1));
    r66 = DYMsg(self, @selector(setConfirmedEmptyChatList:), 0);

label_0x093a78: ;
    r67 = DYMsg(r62, @selector(count));
    r68 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), (r67 + 0x80));
    r69 = DYMsg(r62, @selector(count));
    r70 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithCapacity:), (r69 + 0x80));
    r71 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 12);
    r72 = DYMsg(r62, @selector(count));
    r73 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%lu:");
    r74 = DYMsg(r62, @selector(count));
    if (0 >= r74) goto label_0x093b9c;
    r75 = DYMsg(r62, @selector(objectAtIndexedSubscript:), 0);
    (DYVal(&local_0x420[0x10]))(&local_0x420, r75, 0);
    return;
    goto label_0x093b60;

label_0x093b9c: ;
    r76 = DYMsg(self, @selector(nativeTableViewForVC:), syncChatListFromVC);
    if (!r76) goto label_0x093c24;
    r77 = DYMsg(r76, @selector(dataSource));
    goto label_0x093c28;

label_0x093bdc: ;
    r78 = DYMsg(self, @selector(overlayView));
    r79 = DYMsg(r78, @selector(store));
    r80 = DYMsg(r79, @selector(allItems));
    r81 = DYMsg(r80, @selector(count));
    if (!r81) goto label_0x094104;
    goto label_0x094130;

label_0x093c24: ;
    r82 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"snapshot"]);
    r83 = DYCallSDK(NSSelectorFromString, @"itemIdentifiersInSectionWithIdentifier:", 0, @[@"snapshot"]);
    if (!r82) goto label_0x093d6c;
    r84 = DYCallSDK(objc_opt_respondsToSelector, r82, r83, 0, @[@"snapshot"]);
    if (!(r84 & 1)) goto label_0x093d6c;
    r85 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r82, @[@"sectionIdentifiers"]);
    r86 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r85, r86, r82, @[@"sectionIdentifiers"]);
    r88 = DYMsg(((0 != r74) ? DYVal(r85 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x3e0, (v29 - 0x100), 16);
    if (!r88) goto label_0x093d64;

label_0x093cbc: ;

label_0x093cc0: ;
    if ((*DYVal(v8)) == (*DYVal(r85))) goto label_0x093cd0;
    r89 = DYCallSDK(objc_enumerationMutation, ((0 != r74) ? DYVal(r85 ) : DYVal(NSArray0__struct)));

label_0x093cd0: ;
    r90 = DYMsg(r82, r83, v8[0]);
    r91 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r92 = DYCallSDK(objc_opt_isKindOfClass, r90, r91, v8[0]);
    if (!(r92 & 1)) goto label_0x093d44;
    r93 = DYMsg(r90, @selector(count));
    if (0 >= r93) goto label_0x093d44;
    r94 = DYMsg(r90, @selector(objectAtIndexedSubscript:), 0);
    r95 = DYMsg(r68, @selector(count));
    r96 = (DYVal(&local_0x420[0x10]))(&local_0x420, r94, r95);
    goto label_0x093d04;
    if ((0 + 1) < r88) goto label_0x093cc0;
    r97 = DYMsg(((0 != r74) ? DYVal(r85 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x3e0, (v29 - 0x100), 16);
    if (r97) goto label_0x093cbc;

label_0x093d74: ;
    r98 = DYMsg(self, @selector(collectPaginationHoldersForVC:tableView:), syncChatListFromVC, r76);
    r99 = DYMsg(r98, @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, &local_0x9e0, 16);
    if (!r99) goto label_0x094014;

label_0x093dbc: ;

label_0x093dc0: ;
    if ((*DYVal(v8)) == (*DYVal(r99))) goto label_0x093dd4;
    r100 = DYCallSDK(objc_enumerationMutation, r98);

label_0x093dd4: ;
    r101 = DYMsg(@[@"cellViewModels", @"viewModels", @"chatList", @"chatArray", @"dataArray", @"dataSource", @"models", @"chats", @"sectionDataArray", @"allChats", @"conversations", @"recentChats", /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x960, 16);
    if (!r101) goto label_0x093fe8;

label_0x093e18: ;
    if ((*DYVal(v8)) == (*DYVal(r101))) goto label_0x093e40;
    r102 = DYCallSDK(objc_enumerationMutation, @[@"cellViewModels", @"viewModels", @"chatList", @"chatArray", @"dataArray", @"dataSource", @"models", @"chats", @"sectionDataArray", @"allChats", @"conversations", @"recentChats", /* +4 more */]);

label_0x093e40: ;
    r103 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x958, 1);
    r104 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], r103);
    r105 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r106 = DYCallSDK(objc_opt_isKindOfClass, r104, r105, v8[0], r103);
    if (!(r106 & 1)) goto label_0x093fb0;
    r107 = DYMsg(r104, @selector(count));
    if (!r107) goto label_0x093fb0;
    r108 = DYMsg(r104, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x8d8, 16);
    if (!r108) goto label_0x093fac;

label_0x093ed4: ;

label_0x093ed8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x093ee8;
    r109 = DYCallSDK(objc_enumerationMutation, r104);

label_0x093ee8: ;
    r110 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r111 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r110);
    if (!(r111 & 1)) goto label_0x093f7c;
    r112 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x858, 16);
    if (!r112) goto label_0x093f74;

label_0x093f28: ;

label_0x093f2c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x093f3c;
    r113 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x093f3c: ;
    r114 = DYMsg(r68, @selector(count));
    r115 = (DYVal(&local_0x420[0x10]))(&local_0x420, v8[0], r114);
    if ((0 + 1) < r112) goto label_0x093f2c;
    r116 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x858, 16);
    if (r116) goto label_0x093f28;
    goto label_0x093f90;
    r117 = DYMsg(r68, @selector(count));
    r118 = (DYVal(&local_0x420[0x10]))(&local_0x420, v8[0], r117, &local_0x858);
    if ((0 + 1) < r108) goto label_0x093ed8;
    r119 = DYMsg(r104, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x8d8, 16);
    if (r119) goto label_0x093ed4;
    if ((v10 + 1) < r101) goto label_0x093e1c;
    r120 = DYMsg(@[@"cellViewModels", @"viewModels", @"chatList", @"chatArray", @"dataArray", @"dataSource", @"models", @"chats", @"sectionDataArray", @"allChats", @"conversations", @"recentChats", /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x960, 16);
    if (r120) goto label_0x093e18;

label_0x093fe8: ;
    if ((v9 + 1) < v8) goto label_0x093dc0;
    r121 = DYMsg(r98, @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, &local_0x9e0, 16);
    if (r121) goto label_0x093dbc;
    r122 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x7d8, 16);
    if (!r122) goto label_0x0941c8;

label_0x09404c: ;

label_0x094050: ;
    if ((*DYVal(v8)) == (*DYVal(r121))) goto label_0x094060;
    r123 = DYCallSDK(objc_enumerationMutation, r68);

label_0x094060: ;
    r124 = DYMsg(v8[0], @selector(nativeModel));
    if (((r124 == 0) & 1)) goto label_0x0940e4;
    r125 = DYMsg(v8[0], @selector(nativeModel));
    r126 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r125, @[@"updateDate"]);
    r127 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r128 = DYCallSDK(objc_opt_isKindOfClass, r126, r127, r125, @[@"updateDate"]);
    if (!(r128 & 1)) goto label_0x0940e0;
    r129 = DYMsg(r126, @selector(timeIntervalSince1970));
    if ((0 + 1) < r122) goto label_0x094050;
    r130 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x7d8, 16);
    if (r130) goto label_0x09404c;
    goto label_0x0941cc;

label_0x094104: ;
    r131 = DYMsg(r116, @selector(overlayView));
    r132 = DYMsg(r131, @selector(hasLoadedNativeChatList));
    if (!(r132 & 1)) goto label_0x094c5c;

label_0x094130: ;
    r133 = DYMsg(r116, @selector(confirmedEmptyChatList));
    if ((r133 & 1)) goto label_0x093a78;
    r134 = DYMsg(r116, @selector(pendingEmptySyncGeneration));
    r135 = DYMsg(r116, @selector(setPendingEmptySyncGeneration:), (r134 + 1));
    r136 = DYMsg(r116, @selector(pendingEmptySyncGeneration));
    *&local_0x4d0 = /* weak */ r116;
    *&local_0x498 = /* weak */ syncChatListFromVC;
    r137 = DYCallSDK(dispatch_time, 0, 0x14dc9380, (r134 + 1));
    r138 = DYCallSDK(dispatch_after, r137, dispatch_main_q, &local_0x460);
    goto label_0x094c5c;
    r139 = DYMsg(self, @selector(accumulatedChatsById));
    r140 = DYMsg(r139, @selector(count));
    r141 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x758, 16);
    if (!r141) goto label_0x094310;

label_0x094210: ;

label_0x094214: ;
    if ((*DYVal(v8)) == (*9218868437227405311)) goto label_0x094224;
    r142 = DYCallSDK(objc_enumerationMutation, r68);

label_0x094224: ;
    r143 = DYMsg(v8[0], @selector(identifier));
    r144 = DYMsg(r143, @selector(length));
    if (((r144 == 0) & 1)) goto label_0x0942f4;
    r145 = DYMsg(self, @selector(accumulatedChatsById));
    r146 = DYMsg(v8[0], @selector(identifier));
    r147 = DYMsg(r145, @selector(objectForKeyedSubscript:), r146);
    if (!(r147 == 0)) goto label_0x0942c4;
    r148 = DYMsg(self, @selector(accumulatedChatOrder));
    r149 = DYMsg(v8[0], @selector(identifier));
    r150 = DYMsg(r148, @selector(addObject:), r149);

label_0x0942c4: ;
    r151 = DYMsg(self, @selector(accumulatedChatsById));
    r152 = DYMsg(v8[0], @selector(identifier));
    r153 = DYMsg(r151, @selector(setObject:forKeyedSubscript:), v8[0], r152);
    if ((0 + 1) < r141) goto label_0x094214;
    r154 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x758, 16);
    if (r154) goto label_0x094210;
    r155 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r156 = DYMsg(self, @selector(accumulatedChatOrder));
    r157 = DYMsg(r156, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x6d8, 16);
    if (!r157) goto label_0x0945ec;

label_0x09435c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x094370;
    r158 = DYCallSDK(objc_enumerationMutation, r156);

label_0x094370: ;
    r159 = DYMsg(r70, @selector(containsObject:), v8[0]);
    if ((r159 & 1)) goto label_0x094588;
    r160 = DYMsg(self, @selector(accumulatedChatsById));
    r161 = DYMsg(r160, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r161) goto label_0x09442c;
    r162 = DYMsg(r161, @selector(nativeModel));
    if (((r162 == 0) & 1)) goto label_0x094438;
    r163 = DYMsg(r161, @selector(nativeModel));
    r164 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r163, @[@"conversation"]);
    r165 = DYMsg(r161, @selector(nativeModel));
    r166 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r165, @[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved", @"shouldHide"], 0);
    if (!(r166 & 1)) goto label_0x094444;
    goto label_0x094474;

label_0x09442c: ;
    r167 = DYMsg(r155, @selector(addObject:), v8[0]);
    goto label_0x094584;
    r168 = DYMsg(r62, @selector(count));
    if (r168) goto label_0x094478;
    goto label_0x0944ec;
    r169 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r164, @[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved"], 0);
    if ((r169 & 1)) goto label_0x094474;
    r170 = DYMsg(r62, @selector(count));
    if (!r170) goto label_0x0944e8;
    r171 = DYMsg(r161, @selector(isPinned));
    if (!(r171 & 1)) goto label_0x094484;

label_0x094478: ;
    r172 = DYMsg(r155, @selector(addObject:), v8[0]);
    goto label_0x094584;

label_0x094484: ;
    if (d9 <= 1.79769e+308) goto label_0x0944e8;
    r173 = DYMsg(r161, @selector(nativeModel));
    r174 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r173, @[@"updateDate"]);
    r175 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r176 = DYCallSDK(objc_opt_isKindOfClass, r174, r175, r173, @[@"updateDate"]);
    if (!(r176 & 1)) goto label_0x0944e4;
    r177 = DYMsg(r174, @selector(timeIntervalSince1970));
    if (1.79769e+308 >= d9) goto label_0x094424;

label_0x0944ec: ;
    r178 = DYMsg(r70, @selector(addObject:), v8[0]);
    r179 = DYMsg(r161, @selector(nativeModel));
    if (!r179) goto label_0x09457c;
    r180 = DYMsg(r161, @selector(unreadCount));
    if (r180 > 0) goto label_0x094550;
    r181 = DYMsg(r161, @selector(hasUnreadDot));
    if ((r181 & 1)) goto label_0x094550;
    r182 = DYMsg(self, @selector(readMarkers));
    r183 = DYMsg(r182, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r183) goto label_0x094594;

label_0x094554: ;
    r184 = DYMsg(r161, @selector(nativeModel));
    r185 = DYMsg(self, @selector(updateUnreadForItem:fromModel:debugLog:), r161, r184, 0);

label_0x09457c: ;
    r186 = DYMsg(r68, @selector(addObject:), r161);
    if ((0 + 1) < r157) goto label_0x094360;
    goto label_0x0945d8;

label_0x094594: ;
    r187 = DYMsg(self, @selector(changedUnreadModels));
    r188 = DYMsg(r161, @selector(nativeModel));
    r189 = DYMsg(r187, @selector(containsObject:), r188);
    if ((r189 & 1)) goto label_0x094554;
    goto label_0x09457c;

label_0x0945d8: ;
    r190 = DYMsg(r156, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x6d8, 16);
    if (r190) goto label_0x09435c;
    r191 = DYMsg(r155, @selector(count));
    if (!r191) goto label_0x0946b8;
    r192 = DYMsg(r155, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x658, 16);
    if (!r192) goto label_0x094694;

label_0x094624: ;

label_0x094628: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x094638;
    r193 = DYCallSDK(objc_enumerationMutation, r155);

label_0x094638: ;
    r194 = DYMsg(self, @selector(accumulatedChatsById));
    r195 = DYMsg(r194, @selector(removeObjectForKey:), v8[0]);
    r196 = DYMsg(self, @selector(readMarkers));
    r197 = DYMsg(r196, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r192) goto label_0x094628;
    r198 = DYMsg(r155, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x658, 16);
    if (r198) goto label_0x094624;
    r199 = DYMsg(self, @selector(accumulatedChatOrder));
    r200 = DYMsg(r199, @selector(removeObjectsInArray:), r155);

label_0x0946b8: ;
    r201 = DYMsg(self, @selector(changedUnreadModels));
    r202 = DYMsg(r201, @selector(removeAllObjects));
    r203 = DYMsg(self, @selector(accumulatedChatsById));
    r204 = DYMsg(r203, @selector(count));
    if (!(r204 > r140)) goto label_0x094738;
    r205 = DYMsg(self, @selector(setStagnantLoadMoreRounds:), 0);
    r206 = DYMsg(self, @selector(lastLoadMoreChatCount));
    r207 = DYMsg(self, @selector(accumulatedChatsById));
    r208 = DYMsg(r207, @selector(count));
    r209 = DYMsg(self, @selector(setLastLoadMoreChatCount:), ((r206 > r208) ? DYVal(r206 ) : DYVal(r208)));
    r210 = DYMsg(r68, @selector(count));
    if (!r210) goto label_0x094a50;
    r211 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x5d8, 16);
    if (!r211) goto label_0x0948b8;

label_0x094768: ;
    if ((*DYVal(v8)) == (*DYVal(r211))) goto label_0x094788;
    r212 = DYCallSDK(objc_enumerationMutation, r68);

label_0x094788: ;
    r213 = DYMsg(self, @selector(readMarkers));
    r214 = DYMsg(v8[v10], @selector(identifier));
    r215 = DYMsg(r213, @selector(objectForKeyedSubscript:), r214);
    if (!r215) goto label_0x0947e0;
    r216 = DYMsg(self, @selector(reconcileDisplayedChat:), v8[v10]);

label_0x0947e0: ;
    r217 = DYMsg(v8[v10], @selector(identifier));
    r218 = DYMsg(v8[v10], @selector(title));
    r219 = DYMsg(v8[v10], @selector(subtitle));
    r220 = DYMsg(v8[v10], @selector(unreadCount));
    r221 = DYMsg(v8[v10], @selector(hasUnreadDot));
    r222 = DYMsg(v8[v10], @selector(isPinned));
    r223 = DYMsg(v8[v10], @selector(isMuted));
    r224 = DYMsg(v8[v10], @selector(category));
    r225 = DYMsg(v8[v10], @selector(streakDisplaySignature));
    r226 = DYMsg(r73, @selector(appendFormat:), @"%@|%@|%@|%ld|%d|%d|%d|%ld|%@;");
    if ((v10 + 1) < r211) goto label_0x09476c;
    r227 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x5d8, 16);
    if (r227) goto label_0x094768;
    r228 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x558, 16);
    if (!r228) goto label_0x0949b0;

label_0x0948e0: ;
    if ((*DYVal(v8)) == (*DYVal(r227))) goto label_0x0948f4;
    r229 = DYCallSDK(objc_enumerationMutation, r68);

label_0x0948f4: ;
    r230 = DYMsg(v8[0], @selector(title));
    r231 = DYMsg(r230, @selector(isEqualToString:), @"抖音会话");
    if ((r231 & 1)) goto label_0x094938;
    r232 = DYMsg(v8[0], @selector(title));
    r233 = DYMsg(r232, @selector(isEqualToString:), @"群聊");
    if (!r233) goto label_0x094980;

label_0x094938: ;
    r234 = DYMsg(v8[0], @selector(avatarURL));
    r235 = DYMsg(r234, @selector(length));
    if (!r235) goto label_0x094958;
    goto label_0x094974;

label_0x094958: ;
    r236 = DYMsg(0, @selector(placeholderAvatar));
    if (!(r231 & 1)) goto label_0x094984;
    goto label_0x094988;

label_0x094980: ;
    if ((0 + 1) < r228) goto label_0x0948e4;
    r237 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x558, 16);
    if (r237) goto label_0x0948e0;
    r238 = DYMsg(r68, @selector(count));
    if (!r238) goto label_0x0949f0;
    r239 = DYMsg(r68, @selector(count));
    if (r237 < ((r239 + (r239 << 1)) << 1)) goto label_0x0949f0;
    r240 = DYMsg(self, @selector(lastChatSnapshotSignature));
    r241 = DYMsg(r240, @selector(length));
    if ((r241 == 0)) goto label_0x094c8c;

label_0x0949f0: ;
    r242 = DYMsg(self, @selector(lastChatSnapshotSignature));
    r243 = DYMsg(r73, @selector(isEqualToString:), r242);
    if (!(r243 & 1)) goto label_0x094a58;
    r244 = DYMsg(self, @selector(overlayView));
    if (((r244 == 0) & 1)) goto label_0x094a5c;
    r245 = DYMsg(self, @selector(autoPrefetchCompletedOnce));
    if (!r245) goto label_0x094a48;
    r246 = DYMsg(self, @selector(deepLoadAllManualMode));
    if (!r246) goto label_0x094c20;
    r247 = DYMsg(self, @selector(triggerNativeLoadMoreIfNeeded:), syncChatListFromVC);
    goto label_0x094c20;
    r248 = DYMsg(self, @selector(triggerNativeLoadMoreIfNeeded:), syncChatListFromVC);
    goto label_0x094c20;

label_0x094a5c: ;
    r249 = DYMsg(self, @selector(setLastChatSnapshotSignature:), r73);
    r250 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x4d8, 16);
    if (!r250) goto label_0x094adc;

label_0x094a90: ;

label_0x094a94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x094aa4;
    r251 = DYCallSDK(objc_enumerationMutation, r71);

label_0x094aa4: ;
    r252 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"%@");
    if ((0 + 1) < r250) goto label_0x094a94;
    r253 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x4d8, 16);
    if (r253) goto label_0x094a90;
    r254 = DYMsg(r68, @selector(count));
    r255 = DYMsg(syncChatListFromVC, @selector(class));
    r256 = DYCallSDK(NSStringFromClass, r255, &local_0xf0, &local_0x4d8);
    r257 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[SyncChat] Updated %lu chats from %@");
    r258 = DYMsg(self, @selector(attachOverlayIfPossible));
    r259 = DYMsg(self, @selector(overlayView));
    r260 = DYMsg(r259, @selector(setHasLoadedNativeChatList:), 1);
    r261 = DYMsg(self, @selector(overlayView));
    r262 = DYMsg(r261, @selector(store));
    r263 = DYMsg(r262, @selector(updateWithChatItems:), r68);
    r264 = DYMsg(self, @selector(overlayView));
    r265 = DYMsg(r264, @selector(store));
    r266 = DYMsg(r265, @selector(dailySkylightItems));
    r267 = DYMsg(r266, @selector(count));
    if (!r267) goto label_0x094bbc;
    r268 = DYMsg(self, @selector(scheduleSyncSkylight));

label_0x094bbc: ;
    r269 = DYMsg(self, @selector(overlayView));
    r270 = DYMsg(r269, @selector(store));
    r271 = DYMsg(r270, @selector(saveSnapshotCacheFromItems:), r68);
    r272 = DYMsg(self, @selector(buildOrbitAvatarsFromChats:), r68);
    r273 = DYMsg(self, @selector(refreshInteractEntryBadgeFromChats:), r68);
    r274 = DYMsg(self, @selector(overlayView));
    r275 = DYMsg(r274, @selector(reloadAllData));
    r276 = DYMsg(self, @selector(triggerNativeLoadMoreIfNeeded:), syncChatListFromVC);
    if (stack_chk_guard != v8) goto label_0x094cec;
    return;
    r277 = DYCallSDK(dispatch_time, 0, 0xaba9500, syncChatListFromVC);
    r278 = DYCallSDK(dispatch_after, r277, dispatch_main_q, &local_0x130);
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
    r279 = DYCallSDK(objc_begin_catch);
    r280 = DYCallSDK(objc_end_catch, r279);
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
    r1 = DYMsg(isInteractNoticeChatItem, @selector(title));
    r2 = DYMsg(r1, @selector(isEqualToString:), @"互动消息");
    if (!(r2 & 1)) goto label_0x094d80;
    goto label_0x094e68;

label_0x094d78: ;
    goto label_0x094e6c;

label_0x094d80: ;
    r3 = DYMsg(isInteractNoticeChatItem, @selector(title));
    r4 = DYMsg(r3, @selector(containsString:), @"互动消息");
    if (!(r4 & 1)) goto label_0x094db4;
    goto label_0x094e6c;

label_0x094db4: ;
    r5 = DYMsg(isInteractNoticeChatItem, @selector(nativeModel));
    if (!r5) goto label_0x094e54;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"interactNoticeTrackerParams"]);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, r5, @[@"interactNoticeTrackerParams"]);
    if (!(r8 & 1)) goto label_0x094e08;
    r9 = DYMsg(r6, @selector(count));
    if (!r9) goto label_0x094e08;
    goto label_0x094e64;

label_0x094e08: ;
    r10 = DYMsg(DYVal(1)[0xf60], @selector(safeStringFrom:selectors:), r5, @[@"sessionId", @"sessionID"]);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x094e5c;
    r12 = DYMsg(r10, @selector(containsString:), @"interact_notice");
    if ((r12 & 1)) goto label_0x094e4c;
    r13 = DYMsg(r10, @selector(containsString:), @"interaction_notice");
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
    r1 = DYMsg(self, @selector(overlayView));
    r2 = DYMsg(r1, @selector(store));
    r3 = DYMsg(r2, @selector(allItems));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x094f24;

label_0x094ef0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x094f00;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(self, @selector(isInteractNoticeChatItem:), (*DYVal(v8))[0]);
    if ((r6 & 1)) goto label_0x094f34;
    if ((0 + 1) < r4) goto label_0x094ef4;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r7) goto label_0x094ef0;
    goto label_0x094f6c;
    if (!0) goto label_0x094f68;
    r8 = DYMsg(self, @selector(setCachedInteractChatItem:), 0);
    r9 = DYMsg(0, @selector(unreadCount));
    r10 = DYMsg(0, @selector(hasUnreadDot));
    if (r9 > 0) goto label_0x09511c;
    goto label_0x094f6c;

label_0x094f6c: ;
    r11 = DYMsg(self, @selector(interactComponent));
    if (!r11) goto label_0x09505c;
    r12 = DYMsg(self, @selector(interactComponent));
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r12, @[@"interactListVC", @"interactListViewController"]);
    if (!r13) goto label_0x095064;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r13, @[@"newFansCount"], 0);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r13, @[@"likeMeCount"], 0);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r13, @[@"atMeCount"], 0);
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r13, @[@"commentForwardAndVoteCount"], 0);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r13, @[@"danmakuCount"], 0);
    goto label_0x095068;

label_0x09505c: ;
    goto label_0x09506c;

label_0x095064: ;

label_0x09506c: ;
    if ((((0 == 0) ? 0 : (0 + 1)) & 1)) goto label_0x09511c;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEInteractUnreadCountManager"), @[@"sharedInstance", @"sharedManager"]);
    if (!r19) goto label_0x095114;
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r19, @[@"getNewFansNoticeUnreadCount"], 0);
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r19, @[@"getDiggNoticeUnreadCount"], 0);
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r19, @[@"getCommentNoticeUnreadCount"], 0);
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r19, @[@"getAtNoticeUnreadCount"], 0);
    goto label_0x095118;

label_0x095114: ;

label_0x09511c: ;
    r24 = DYMsg(self, @selector(overlayView));
    r25 = DYMsg(r24, @selector(updateInteractUnreadCount:hasDot:), 0, 0);
    if (stack_chk_guard != v8) goto label_0x095158;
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
    r1 = DYMsg(buildOrbitAvatarsFromChats, @selector(count));
    if (!r1) goto label_0x09592c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(buildOrbitAvatarsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, (v29 - 0xe0), 16);
    if (!r6) goto label_0x095270;

label_0x0951fc: ;

label_0x095200: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x095210;
    r7 = DYCallSDK(objc_enumerationMutation, buildOrbitAvatarsFromChats);

label_0x095210: ;
    r8 = DYMsg(v8[0], @selector(category));
    if (!r8) goto label_0x095244;
    r9 = DYMsg(v8[0], @selector(category));
    if (r9 != 1) goto label_0x095258;
    r10 = DYMsg(v8[0], @selector(isPinned));
    goto label_0x095254;

label_0x095244: ;
    r11 = DYMsg(v8[0], @selector(isPinned));
    r12 = DYMsg(((r11 != 0) ? DYVal(r2 ) : DYVal(r3)), @selector(addObject:), v8[0]);
    if ((0 + 1) < r6) goto label_0x095200;
    r13 = DYMsg(buildOrbitAvatarsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, (v29 - 0xe0), 16);
    if (r13) goto label_0x0951fc;

label_0x095270: ;
    r14 = DYMsg(r2, @selector(count));
    r15 = DYMsg(r3, @selector(count));
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), (r15 + r14));
    r17 = DYMsg(r16, @selector(addObjectsFromArray:), r2);
    r18 = DYMsg(r16, @selector(addObjectsFromArray:), r3);
    r19 = DYMsg(r4, @selector(count));
    r20 = DYMsg(r5, @selector(count));
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), (r20 + r19));
    r22 = DYMsg(r21, @selector(addObjectsFromArray:), r4);
    r23 = DYMsg(r21, @selector(addObjectsFromArray:), r5);
    r24 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x370, 16);
    if (!r24) goto label_0x095404;

label_0x095338: ;

label_0x09533c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09534c;
    r25 = DYCallSDK(objc_enumerationMutation, r16);

label_0x09534c: ;
    r26 = DYMsg(v8[0], @selector(title));
    r27 = DYMsg(r26, @selector(isEqualToString:), @"抖音会话");
    if (!r27) goto label_0x095374;
    goto label_0x0953e4;

label_0x095374: ;
    r28 = DYMsg(v8[0], @selector(title));
    r29 = DYMsg(r28, @selector(isEqualToString:), @"群聊");
    if ((r29 & 1)) goto label_0x0953e4;
    r30 = DYMsg(v8[0], @selector(avatarURL));
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x0953c4;
    goto label_0x0953e4;

label_0x0953c4: ;
    r32 = DYMsg(v8[0], @selector(placeholderAvatar));
    if ((0 + 1) < r24) goto label_0x09533c;
    r33 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x370, 16);
    if (r33) goto label_0x095338;
    goto label_0x095408;
    r34 = DYMsg(self, @selector(overlayView));
    r35 = DYMsg(r34, @selector(store));
    r36 = DYMsg(r35, @selector(skylightItems));
    r37 = DYMsg(r36, @selector(count));
    if (r37 < 4) goto label_0x09547c;
    if (!0) goto label_0x09547c;
    if (0 >= ((0 < 4) ? DYVal(0 ) : DYVal(4))) goto label_0x095494;
    goto label_0x095914;
    r38 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r39 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    (DYVal(&local_0x138[0x10]))(&local_0x138, r16, 1, &local_0x370);
    return;
    r40 = DYMsg(r38, @selector(count));
    if (r40 > 7) goto label_0x095528;
    (DYVal(&local_0x138[0x10]))(&local_0x138, r21, 1, &local_0x370);
    return;
    r41 = DYMsg(r38, @selector(count));
    if (r41) goto label_0x09558c;
    r42 = DYMsg(self, @selector(overlayView));
    r43 = DYMsg(r42, @selector(store));
    r44 = DYMsg(r43, @selector(skylightItems));
    r45 = DYMsg(r44, @selector(count));
    if (r45) goto label_0x095900;
    r46 = DYMsg(r38, @selector(count));
    if (r46 > 7) goto label_0x095668;
    r47 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r48 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2f0, 16);
    if (!r48) goto label_0x095648;

label_0x0955cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0955dc;
    r49 = DYCallSDK(objc_enumerationMutation, r16);

label_0x0955dc: ;
    r50 = DYMsg(v8[0], @selector(title));
    r51 = DYMsg(r50, @selector(isEqualToString:), @"抖音会话");
    if (!r51) goto label_0x095604;
    goto label_0x095630;

label_0x095604: ;
    r52 = DYMsg(v8[0], @selector(title));
    r53 = DYMsg(r52, @selector(isEqualToString:), @"群聊");
    if ((r53 & 1)) goto label_0x095630;
    r54 = DYMsg(r47, @selector(addObject:), v8[0]);
    if ((0 + 1) < r48) goto label_0x0955d0;
    r55 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2f0, 16);
    if (r55) goto label_0x0955cc;
    (DYVal(&local_0x138[0x10]))(&local_0x138, r47, 0, &local_0x2f0);
    return;
    r56 = DYMsg(r38, @selector(count));
    if (r56 > 7) goto label_0x095744;
    r57 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r58 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x270, 16);
    if (!r58) goto label_0x095724;

label_0x0956a8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0956b8;
    r59 = DYCallSDK(objc_enumerationMutation, r21);

label_0x0956b8: ;
    r60 = DYMsg(v8[0], @selector(title));
    r61 = DYMsg(r60, @selector(isEqualToString:), @"抖音会话");
    if (!r61) goto label_0x0956e0;
    goto label_0x09570c;

label_0x0956e0: ;
    r62 = DYMsg(v8[0], @selector(title));
    r63 = DYMsg(r62, @selector(isEqualToString:), @"群聊");
    if ((r63 & 1)) goto label_0x09570c;
    r64 = DYMsg(r57, @selector(addObject:), v8[0]);
    if ((0 + 1) < r58) goto label_0x0956ac;
    r65 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x270, 16);
    if (r65) goto label_0x0956a8;
    (DYVal(&local_0x138[0x10]))(&local_0x138, r57, 0, &local_0x270);
    return;
    r66 = DYMsg(r38, @selector(count));
    if (!r66) goto label_0x095900;
    r67 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r68 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1f0, 16);
    if (!r68) goto label_0x09582c;

label_0x095794: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0957a4;
    r69 = DYCallSDK(objc_enumerationMutation, r38);

label_0x0957a4: ;
    r70 = DYMsg(v8[0], @selector(avatarURL));
    r71 = DYMsg(r70, @selector(length));
    r72 = DYMsg(v8[0], @selector(identifier));
    r73 = DYMsg(v8[0], @selector(avatarURL));
    r74 = DYMsg(r67, @selector(appendFormat:), @"%@|%@;");
    if ((0 + 1) < r68) goto label_0x095798;
    r75 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1f0, 16);
    if (r75) goto label_0x095794;
    goto label_0x095830;

label_0x09582c: ;

label_0x095830: ;
    r76 = DYMsg(self, @selector(lastOrbitSnapshotSignature));
    r77 = DYMsg(r67, @selector(isEqualToString:), r76);
    if ((r77 & 1)) goto label_0x095894;
    r78 = DYMsg(self, @selector(setLastOrbitSnapshotSignature:), r67);
    r79 = DYMsg(r38, @selector(count));
    r80 = DYMsg(r16, @selector(count));
    r81 = DYMsg(r21, @selector(count));
    r82 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[OrbitSource] Built %lu orbit avatars (friends=%lu, groups=%lu)");

label_0x095894: ;
    r83 = DYMsg(self, @selector(overlayView));
    r84 = DYMsg(r83, @selector(store));
    r85 = DYMsg(r84, @selector(updateWithSkylightItems:), r38);
    r86 = DYMsg(r38, @selector(count));
    if (0 < ((r86 < 4) ? DYVal(r86 ) : DYVal(4))) goto label_0x0958f4;
    r87 = DYMsg(self, @selector(saveCachedAvatars:forKey:), r38, @"tkks.msg.cachedOrbit.v1");
    if (stack_chk_guard != ((r86 < 4) ? DYVal(r86 ) : DYVal(4))) goto label_0x095944;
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
    r1 = DYMsg(latestMessageKeyForItem, @selector(nativeModel));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"conversation"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"lastMessage", @"latestMessage"]);
    if (!r3) goto label_0x0959d0;
    goto label_0x0959f0;

label_0x0959d0: ;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"lastMessage", @"latestMessage"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r4, @[@"serverMessageID", @"serverMessageId", @"messageID", @"messageId", @"clientMessageID", @"clientMessageId"]);
    if (!r5) goto label_0x095a24;
    goto label_0x095a44;

label_0x095a24: ;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r2, @[@"lastMessageID", @"lastMessageId"]);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x095a60;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"0");
    if (!(r8 & 1)) goto label_0x095ab0;

label_0x095a60: ;
    r9 = DYMsg(latestMessageKeyForItem, @selector(subtitle));
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 2);
    goto label_0x095acc;

label_0x095ab0: ;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x095af4;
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
    r1 = DYMsg(self, @selector(activeLoginUID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x095b34;
    r3 = DYMsg(self, @selector(activeLoginUID));
    goto label_0x095b40;

label_0x095b34: ;
    r4 = hook_or_fn_0x0a43ec();
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x095b70;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"tkks.readMarkers.v1.%@");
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
    r1 = DYMsg(self, @selector(activeLoginUID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x095bc8;
    r3 = DYMsg(self, @selector(activeLoginUID));
    goto label_0x095bd4;

label_0x095bc8: ;
    r4 = hook_or_fn_0x0a43ec();
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x095d90;
    r6 = DYMsg(self, @selector(readMarkersLoadedUID));
    r7 = DYMsg(r4, @selector(isEqualToString:), r6);
    if ((r7 & 1)) goto label_0x095d90;
    r8 = DYMsg(self, @selector(setReadMarkersLoadedUID:), r4);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(self, @selector(readMarkersDefaultsKey));
    r11 = DYMsg(r9, @selector(dictionaryForKey:), r10);
    r12 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r13 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r14 = DYMsg(r13, @selector(timeIntervalSince1970));
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r15) goto label_0x095d54;

label_0x095c98: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x095ca8;
    r16 = DYCallSDK(objc_enumerationMutation, r11);

label_0x095ca8: ;
    r17 = DYMsg(r11, @selector(objectForKeyedSubscript:), v8[0]);
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x095d3c;
    r20 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"message");
    r21 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, @"message");
    if (!(r22 & 1)) goto label_0x095d3c;
    r23 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"ts");
    r24 = DYMsg(r23, @selector(doubleValue));
    if ((d8 - d0) > d9) goto label_0x095d3c;
    r25 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r17, v8[0]);
    if ((0 + 1) < r15) goto label_0x095c9c;
    r26 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r26) goto label_0x095c98;
    r27 = DYMsg(self, @selector(readMarkers));
    r28 = DYMsg(r12, @selector(addEntriesFromDictionary:), r27);
    r29 = DYMsg(self, @selector(setReadMarkers:), r12);
    if (stack_chk_guard != v8) goto label_0x095da4;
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
    r1 = DYMsg(self, @selector(readMarkersDefaultsKey));
    if (!r1) goto label_0x095ec4;
    r2 = DYMsg(self, @selector(readMarkers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 < 0x1f5) goto label_0x095e94;
    r4 = DYMsg(self, @selector(readMarkers));
    r5 = DYMsg(r4, @selector(keysSortedByValueUsingComparator:), __global_block_0x0a6a10);
    r6 = DYMsg(r5, @selector(count));
    r7 = DYMsg(r5, @selector(subarrayWithRange:), 500);
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x095e8c;

label_0x095e4c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x095e5c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg(self, @selector(readMarkers));
    r11 = DYMsg(r10, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x095e50;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x095e4c;
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(self, @selector(readMarkers));
    r15 = DYMsg(r13, @selector(setObject:forKey:), r14, r1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x095ed8;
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
    r1 = DYMsg(recordReadMarkerForItem, @selector(identifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x096148;
    r3 = DYMsg(recordReadMarkerForItem, @selector(hasUnreadDot));
    if ((r3 & 1)) goto label_0x095f24;
    r4 = DYMsg(recordReadMarkerForItem, @selector(unreadCount));
    if (r4 < 1) goto label_0x096148;

label_0x095f24: ;
    r5 = DYMsg(self, @selector(ensureReadMarkersLoaded));
    r6 = DYMsg(self, @selector(latestMessageKeyForItem:), recordReadMarkerForItem);
    r7 = DYMsg(recordReadMarkerForItem, @selector(unreadCount));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((r7 > 1) ? r7 : (0 + 1)));
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r9, @selector(timeIntervalSince1970));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x90), 3);
    r13 = DYMsg(self, @selector(readMarkers));
    r14 = DYMsg(recordReadMarkerForItem, @selector(identifier));
    r15 = DYMsg(r13, @selector(setObject:forKeyedSubscript:), r12, r14);
    r16 = DYMsg(self, @selector(saveReadMarkers));
    r17 = DYMsg(recordReadMarkerForItem, @selector(setUnreadCount:), 0);
    r18 = DYMsg(recordReadMarkerForItem, @selector(setHasUnreadDot:), 0);
    r19 = DYMsg(self, @selector(overlayView));
    r20 = DYMsg(r19, @selector(store));
    r21 = DYMsg(r20, @selector(allItems));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r22) goto label_0x0960dc;

label_0x096074: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x096084;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r25 = DYMsg(recordReadMarkerForItem, @selector(identifier));
    r26 = DYMsg(r24, @selector(isEqualToString:), r25);
    if (!r26) goto label_0x0960c8;
    r27 = DYMsg((*DYVal(v8))[0], @selector(setUnreadCount:), 0);
    r28 = DYMsg((*DYVal(v8))[0], @selector(setHasUnreadDot:), 0);
    if ((0 + 1) < r22) goto label_0x096078;
    r29 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r29) goto label_0x096074;
    r30 = DYMsg(self, @selector(accumulatedChatsById));
    r31 = DYMsg(recordReadMarkerForItem, @selector(identifier));
    r32 = DYMsg(r30, @selector(objectForKeyedSubscript:), r31);
    if (!r32) goto label_0x09612c;
    r33 = DYMsg(r32, @selector(setUnreadCount:), 0);
    r34 = DYMsg(r32, @selector(setHasUnreadDot:), 0);

label_0x09612c: ;
    r35 = DYMsg(self, @selector(overlayView));
    r36 = DYMsg(r35, @selector(reloadAllData));
    if (stack_chk_guard != v8) goto label_0x09615c;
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, recordDisplayedConversation, r1, recordDisplayedConversation);
    if (!(r2 & 1)) goto label_0x096190;
    goto label_0x0961b0;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), recordDisplayedConversation, @[@"identifier", @"conversationID", @"conversationId", @"sessionID", @"sessionId", @"trackSameChatIdentifier", @"groupID"]);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x096214;
    r5 = DYMsg(self, @selector(accumulatedChatsById));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), r3);
    if (!r6) goto label_0x096210;
    r7 = DYMsg(self, @selector(recordReadMarkerForItem:), r6);
    r8 = DYMsg(self, @selector(setLastChatSnapshotSignature:), @"");
    r9 = DYMsg(self, @selector(chatListVC));
    r10 = DYMsg(self, @selector(scheduleSyncChatListFromVC:), r9);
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
    r1 = DYMsg(self, @selector(readMarkers));
    r2 = DYMsg(reconcileDisplayedChat, @selector(identifier));
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), r2);
    if (!r3) goto label_0x0963b4;
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"message");
    r5 = DYMsg(self, @selector(latestMessageKeyForItem:), reconcileDisplayedChat);
    r6 = DYMsg(r4, @selector(isEqualToArray:), r5);
    r7 = DYMsg(reconcileDisplayedChat, @selector(unreadCount));
    if (r7 > 0) goto label_0x0962c8;
    r8 = DYMsg(reconcileDisplayedChat, @selector(hasUnreadDot));
    if (!(r8 & 1)) goto label_0x09634c;

label_0x0962c8: ;
    if (!r6) goto label_0x0962fc;
    r9 = DYMsg(reconcileDisplayedChat, @selector(unreadCount));
    r10 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"count");
    r11 = DYMsg(r10, @selector(integerValue));
    if (r9 <= r11) goto label_0x096338;

label_0x0962fc: ;
    r12 = DYMsg(self, @selector(readMarkers));
    r13 = DYMsg(reconcileDisplayedChat, @selector(identifier));
    r14 = DYMsg(r12, @selector(removeObjectForKey:), r13);
    r15 = DYMsg(self, @selector(saveReadMarkers));
    goto label_0x0963b4;
    r16 = DYMsg(reconcileDisplayedChat, @selector(setUnreadCount:), 0);
    r17 = DYMsg(reconcileDisplayedChat, @selector(setHasUnreadDot:), 0);
    goto label_0x0963b4;

label_0x09634c: ;
    if ((r12 & 1)) goto label_0x0963b4;
    r18 = DYMsg(r3, @selector(mutableCopy));
    r19 = DYMsg(self, @selector(latestMessageKeyForItem:), reconcileDisplayedChat);
    r20 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r19, @"message");
    r21 = DYMsg(self, @selector(readMarkers));
    r22 = DYMsg(reconcileDisplayedChat, @selector(identifier));
    r23 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r18, r22);
    r24 = DYMsg(self, @selector(saveReadMarkers));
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), fromModel, @[@"conversation"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), fromModel, @[@"chatCellDisplayUnreadCount"], -1);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), fromModel, @[@"chatCellDisplayDotUnreadCount"], -1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), fromModel, @[@"unreadCount"], 0);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), fromModel, @[@"realUnreadCount"], -1);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r1, @[@"processedUnreadCount", @"ss_processedUnreadCount"], -1);
    if (!((r6 >> 63) & 1)) goto label_0x096488;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), fromModel, @[@"processedUnreadCount", @"displayUnreadCount"], -1);

label_0x096488: ;
    if (r3 <= 0) goto label_0x096498;
    if (!r7) goto label_0x0964b4;
    goto label_0x0964bc;

label_0x096498: ;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), fromModel, @[@"dotUnreadCount"], 0);
    if (r7) goto label_0x0964bc;

label_0x0964b4: ;
    if (r5 < 1) goto label_0x0964cc;

label_0x0964bc: ;
    if (r7 != 1) goto label_0x0964d0;

label_0x0964cc: ;

label_0x0964d0: ;
    tmp9 = ((r7 != 0) ? ((r2 == 0) ? r5 : ((r2 > 0) ? ((r4 == 0) ? DYVal(0 ) : DYVal(r2)) : v9)) : ((r7 == 0) ? DYVal(v9 ) : DYVal(r7)));
    r10 = DYMsg(updateUnreadForItem, @selector(setUnreadCount:), tmp9);
    r11 = DYMsg(updateUnreadForItem, @selector(isMuted));
    if (!r11) goto label_0x096528;
    r12 = DYMsg(updateUnreadForItem, @selector(unreadCount));
    if (0 < 1) goto label_0x096528;
    if (r12) goto label_0x096528;
    r13 = DYMsg(updateUnreadForItem, @selector(setUnreadCount:), 0);
    r14 = DYMsg(updateUnreadForItem, @selector(isMuted));
    r15 = DYMsg(updateUnreadForItem, @selector(unreadCount));
    r16 = DYMsg(updateUnreadForItem, @selector(setHasUnreadDot:), ((r14 == 0) ? (0 == 0) : (0 > 0)));
    if (!debugLog) goto label_0x09658c;
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"d=%ld,dot=%ld,real=%ld,proc=%ld,r=%ld");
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), convertChatModel, @[@"conversation"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved", @"shouldHide"], 0);
    if ((r2 & 1)) goto label_0x096610;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r1, @[@"isDeleted", @"deleted", @"isHidden", @"isHide", @"isRemoved"], 0);
    if (!(r3 & 1)) goto label_0x096620;

label_0x096610: ;
    goto label_0x096da0;

label_0x096618: ;
    goto label_0x096da4;

label_0x096620: ;
    r4 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r5 = DYMsg(r4, @selector(setNativeModel:), convertChatModel);
    r6 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), index, 0);
    r7 = DYMsg(r4, @selector(setNativeIndexPath:), r6);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"sessionId", @"trackSameChatIdentifier", @"groupID"]);
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x0966a8;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"chat_%lu");
    r11 = DYMsg(r4, @selector(setIdentifier:), r10);
    if (r9) goto label_0x0966b8;

label_0x0966b8: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"name", @"groupName", @"nameForKVO", @"liveCustomServiceConName"]);
    r13 = DYMsg(r12, @selector(length));
    r14 = DYMsg(r4, @selector(setTitle:), ((r13 == 0) ? DYVal(@"抖音会话" ) : DYVal(r12)));
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"displayText", @"displayAttributedText", @"hintOptDisplayText", @"dsMessageHint"]);
    r16 = DYMsg(r4, @selector(setSubtitle:), ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)));
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), convertChatModel, @[@"conversation"]);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"stickOnTop"], 0);
    r19 = DYMsg(r4, @selector(setIsPinned:), r18);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isMute", @"mute", @"isMuted", @"shouldMute"], 0);
    if (!(r20 & 1)) goto label_0x09677c;
    goto label_0x096794;

label_0x09677c: ;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r17, @[@"mute", @"isMute", @"muted", @"shouldMute", @"isMuted"], 0);

label_0x096794: ;
    r22 = DYMsg(r4, @selector(setIsMuted:), v2);
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isFromIMSDK"], 1);
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isOfficialAccount", @"shouldBeConsideredAsNoticeWhenSorting", @"isEcomBox", @"isEcomBoxSession", @"isHiHiBox", @"isHiHiBoxSession", @"isAuthorService", @"isFormatAssistant", @"isAIAssistantInIM"], 0);
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), convertChatModel, @[@"boxType"], 0);
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"officialRoleTag"]);
    if ((r24 & 1)) goto label_0x096820;
    if (r25 > 0) goto label_0x096820;
    r27 = DYMsg(r26, @selector(length));

label_0x096820: ;
    r28 = DYMsg(self, @selector(updateUnreadForItem:fromModel:debugLog:), r4, convertChatModel, ((debugLog != 0) ? (v29 - 0x60) : 0));
    r29 = DYMsg(self, @selector(extractAvatarURLFromModel:), convertChatModel);
    r30 = DYMsg(r4, @selector(setAvatarURL:), r29);
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), convertChatModel, @[@"avatarImage", @"dsAvatarImage"]);
    r32 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32, convertChatModel, @[@"avatarImage", @"dsAvatarImage"]);
    if (!(r33 & 1)) goto label_0x0968a0;
    r34 = DYMsg(r4, @selector(setPlaceholderAvatar:), convertChatModel);

label_0x0968a0: ;
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), convertChatModel, @[@"updateDate"]);
    r36 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36, convertChatModel, @[@"updateDate"]);
    if (!(r37 & 1)) goto label_0x096914;
    r38 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r39 = DYMsg(r38, @selector(isDateInToday:), r35);
    if (!r39) goto label_0x096924;
    r40 = DYMsg(r38, @selector(todayFormatter));
    goto label_0x096934;
    r41 = DYMsg(r4, @selector(setTimeText:), @"");
    goto label_0x096958;

label_0x096924: ;
    r42 = DYMsg(v0, @selector(dayFormatter));
    r43 = DYMsg(r42, @selector(stringFromDate:), r35);
    r44 = DYMsg(r4, @selector(setTimeText:), r43);

label_0x096958: ;
    r45 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), convertChatModel, @[@"type"], 0);
    r46 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), convertChatModel, @[@"type", @"conversationType"], 0);
    r47 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), convertChatModel, @[@"participantsCount"], 0);
    r48 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isFansGroup", @"isLiveFansGroupOrContentCreatorFansGroup"], 0);
    r49 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"groupName", @"groupID"]);
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"ownerUid", @"creatorUid"]);
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"peerID", @"secPeerID"]);
    r52 = DYMsg(r4, @selector(identifier));
    r53 = DYMsg(r52, @selector(hasPrefix:), @"0:1:");
    r54 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), convertChatModel, @[@"peerUser", @"user", @"chatUser", @"peerIMUser"]);
    r55 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), convertChatModel, @[@"liveCustomServiceConName"]);
    r56 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r54, @[@"enterpriseVerifyReason"]);
    r57 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isEcommerceKefuIM", @"isEcommerceKefuNotice", @"isBusinessAccount", @"isEnterpriseUser", @"isMerchantUser", @"isLiveCustomService", @"isCustomerService", @"isPigeonChat"], 0);
    if (!(r57 & 1)) goto label_0x096aac;
    goto label_0x096aec;

label_0x096aac: ;
    r58 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r54, @[@"isEnterpriseUser", @"isBusinessAccount", @"isMerchantUser", @"isEcommerceKefuIM", @"isBlueVerify"], 0);
    if ((r58 & 1)) goto label_0x096aec;
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r54, @[@"isEcommerceKefuIM", @"isBusinessAccount", @"isCustomerService"], 0);
    if ((r59 & 1)) goto label_0x096aec;
    r60 = DYMsg(r59, @selector(length));
    if (!r60) goto label_0x096e10;

label_0x096aec: ;

label_0x096af0: ;
    if (((v8 == 0x64) & 1)) goto label_0x096b18;
    if (r46 == 2) goto label_0x096b18;
    r61 = DYMsg(v0, @selector(length));
    if (!r61) goto label_0x096c74;

label_0x096b18: ;

label_0x096b28: ;
    r62 = DYMsg(r4, @selector(setCategory:), v2);
    r63 = DYMsg(r4, @selector(category));
    if (!r63) goto label_0x096b50;
    r64 = DYMsg(r4, @selector(category));
    if (r64 != 1) goto label_0x096b78;

label_0x096b50: ;
    r65 = DYMsg(v0, @selector(populateStreakForModel:conversation:peerUser:intoItem:nativeState:), convertChatModel, v3, r54, r4, (v29 - 0x68));
    goto label_0x096b80;

label_0x096b78: ;
    r66 = DYMsg(r4, @selector(category));
    if (r66) goto label_0x096c18;
    r67 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r54, @[@"followStatus", @"relationType", @"followState"], -1);
    r68 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r54, @[@"followerStatus"], -1);
    if (!((r67 >> 63) & 1)) goto label_0x096bc8;
    r69 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), convertChatModel, @[@"followStatus", @"relationType"], -1);

label_0x096bc8: ;
    if (r69 == 2) goto label_0x096c0c;
    if (r69 == 1) goto label_0x096c0c;
    r70 = DYMsg(objc_getClass("TKKSRuntime"), @selector(strictBoolFrom:selectors:defaultValue:), r54, @[@"isMutualFollow", @"isFriend", @"isFamiliar"], 0);
    if ((r70 & 1)) goto label_0x096c0c;
    r71 = DYMsg(objc_getClass("TKKSRuntime"), @selector(strictBoolFrom:selectors:defaultValue:), convertChatModel, @[@"isMutualFollow", @"isFriend", @"isFamiliar"], 0);
    if (!(r71 & 1)) goto label_0x096e50;

label_0x096c0c: ;

label_0x096c10: ;
    r72 = DYMsg(r4, @selector(setIsMutualFriend:), v2);

label_0x096c18: ;
    if (1 > 11) goto label_0x096d60;
    if (!1) goto label_0x096d60;
    r73 = DYMsg(r4, @selector(streakDays));
    if (r73 < 1) goto label_0x096c98;
    r74 = DYMsg(r4, @selector(streakDimmed));
    r75 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" gray=%d state=%ld via=%@");
    goto label_0x096ca4;

label_0x096c74: ;
    r76 = DYMsg(v0, @selector(length));
    if (!(v9 & 1)) goto label_0x096db4;
    if (((r76 > 0) & 1)) goto label_0x096b18;
    goto label_0x096dcc;

label_0x096c98: ;

label_0x096ca4: ;
    r77 = DYMsg(r4, @selector(title));
    r78 = DYMsg(r4, @selector(isMuted));
    r79 = DYMsg(r4, @selector(unreadCount));
    r80 = DYMsg(r4, @selector(streakDays));
    r81 = DYMsg(r4, @selector(streakText));
    r82 = DYMsg(r4, @selector(category));
    r83 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[Chat#%lu] %@ | type=%ld imsdk=%d mute=%d merch=%d u=%ld(%@) spark=%ld(%@)%@ -> cat=%ld");
    *r23 = r83;
    return r4;

label_0x096db4: ;
    r84 = DYMsg(v0, @selector(length));
    if (r84) goto label_0x096dcc;
    if ((v8 - 1) < 2) goto label_0x096b18;

label_0x096dcc: ;
    r85 = DYMsg(r4, @selector(title));
    r86 = DYMsg(r85, @selector(length));
    if (!r86) goto label_0x096e1c;
    r87 = DYMsg(r4, @selector(title));
    r88 = DYMsg(r87, @selector(hasSuffix:), @"旗舰店");
    if (!(r88 & 1)) goto label_0x096e24;
    goto label_0x096f80;
    r89 = DYMsg(r56, @selector(length));
    goto label_0x096af0;

label_0x096e1c: ;
    goto label_0x096f84;

label_0x096e24: ;
    r90 = DYMsg(r4, @selector(title));
    r91 = DYMsg(r90, @selector(hasSuffix:), @"专卖店");
    if (!(r91 & 1)) goto label_0x096e5c;
    goto label_0x096f7c;
    r92 = DYMsg(r4, @selector(streakDays));
    goto label_0x096c10;

label_0x096e5c: ;
    r93 = DYMsg(r4, @selector(title));
    r94 = DYMsg(r93, @selector(hasSuffix:), @"专营店");
    if (!(r94 & 1)) goto label_0x096e8c;
    goto label_0x096f74;

label_0x096e8c: ;
    r95 = DYMsg(r4, @selector(title));
    r96 = DYMsg(r95, @selector(hasSuffix:), @"自营店");
    if (!(r96 & 1)) goto label_0x096eb8;
    goto label_0x096f70;

label_0x096eb8: ;
    r97 = DYMsg(r4, @selector(title));
    r98 = DYMsg(r97, @selector(hasSuffix:), @"官方店");
    if (!(r98 & 1)) goto label_0x096ee4;
    goto label_0x096f6c;

label_0x096ee4: ;
    r99 = DYMsg(r4, @selector(title));
    r100 = DYMsg(r99, @selector(hasSuffix:), @"官方客服");
    if (!(r100 & 1)) goto label_0x096f10;
    goto label_0x096f68;

label_0x096f10: ;
    r101 = DYMsg(r4, @selector(title));
    r102 = DYMsg(r101, @selector(hasSuffix:), @"客服");
    if (!(r102 & 1)) goto label_0x096f3c;
    goto label_0x096f64;

label_0x096f3c: ;
    r103 = DYMsg(r4, @selector(title));
    r104 = DYMsg(r103, @selector(containsString:), @"旗舰店");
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), manager, @[@"conversation"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r1, @[@"identifier", @"conversationID", @"conversationId"]);
    r3 = DYMsg(r2, @selector(length));
    if (r3) goto label_0x097038;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), recordStreakFromTagComponent, @[@"conversationID"]);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x097608;
    if (!viewConfig) goto label_0x097168;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), manager, @[@"currentStreakFlameInfo"]);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"days"], 0);
    if (r7 > 0) goto label_0x097094;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"realDays"], 0);

label_0x097094: ;
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r6, @[@"level"]);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r6, @[@"state"], -1);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), viewConfig, @[@"streakDefaultIconImageName"]);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), viewConfig, @[@"streakText"]);
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), viewConfig, @[@"streakAttributedText"]);
    r14 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, viewConfig, @[@"streakAttributedText"]);
    if (!(r15 & 1)) goto label_0x097228;
    r16 = DYMsg(r12, @selector(length));
    if (!r16) goto label_0x097238;
    goto label_0x097250;

label_0x097168: ;
    r17 = DYMsg(0, @selector(length));
    if (!r17) goto label_0x097230;
    r18 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), 0);
    r19 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r20 = DYMsg(r19, @selector(invertedSet));
    r21 = DYMsg(r18, @selector(scanCharactersFromSet:intoString:), r20, 0);
    r22 = DYMsg(r18, @selector(scanInteger:), (v29 - 0x60));
    goto label_0x09753c;

label_0x097228: ;
    goto label_0x0972e0;

label_0x097230: ;
    goto label_0x09753c;

label_0x097238: ;
    r23 = DYMsg(r20, @selector(string));

label_0x097250: ;
    r24 = DYMsg(r20, @selector(string));
    r25 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r26 = DYMsg(r24, @selector(rangeOfCharacterFromSet:), r25);
    if (r26 != 9223372036854775807) goto label_0x097294;
    goto label_0x0972d4;
    r27 = DYMsg(r20, @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), r26, 0);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, DYVal(NSForegroundColorAttributeName), r26);
    if (!(r29 & 1)) goto label_0x0972cc;

label_0x0972cc: ;

label_0x0972d4: ;

label_0x0972e0: ;
    r30 = DYMsg(r20[0xf60], @selector(safeStringFrom:selectors:), viewConfig, @[@"streakIconURL"]);
    r31 = DYMsg(r20[0xf60], @selector(safeObjectFrom:selectors:), viewConfig, @[@"streakIconImage"]);
    if (r31) goto label_0x097354;
    r32 = DYMsg(r30, @selector(length));
    if (!r32) goto label_0x097334;
    goto label_0x097354;

label_0x097334: ;
    r33 = DYMsg(r20[0xf60], @selector(safeObjectFrom:selectors:), viewConfig, @[@"streakDefaultIconImage"]);
    r34 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34, viewConfig, @[@"streakDefaultIconImage"]);
    if (!(r35 & 1)) goto label_0x097374;
    goto label_0x097378;

label_0x097374: ;

label_0x097378: ;
    r36 = DYMsg(r20[0xf60], @selector(safeObjectFrom:selectors:), viewConfig, @[@"streakTextColor"]);
    if (v8) goto label_0x0973c0;
    r37 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37, viewConfig, @[@"streakTextColor"]);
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
    r41 = DYMsg(r30, @selector(lowercaseString));
    r42 = DYMsg(r41, @selector(containsString:), @"chat_days_disable");
    if (!(r42 & 1)) goto label_0x097414;
    goto label_0x0974b4;
    if (r10 <= 0) goto label_0x097424;
    goto label_0x0974b4;

label_0x097424: ;
    r43 = DYMsg(0, @selector(getRed:green:blue:alpha:), (v29 - 0x60), (v29 - 0x68), (v29 - 0x70), (v29 - 0x78));
    if (!r43) goto label_0x0974b0;
    if (d0 <= 0.0) goto label_0x0974b0;
    if (d0 <= 0.15) goto label_0x0974b0;
    if (d1 <= 0.9) goto label_0x0974b0;

label_0x0974b0: ;
    if (v0 <= 0) goto label_0x0974e0;
    goto label_0x09753c;

label_0x0974e0: ;
    r44 = DYMsg(v0[0xf60], @selector(safeObjectFrom:selectors:), recordStreakFromTagComponent, @[@"consecutiveChatModel"]);
    r45 = DYMsg(v0[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), r44, @[@"shouldRender"], 1);
    r46 = DYMsg(v0[0xf60], @selector(safeIntegerFrom:selectors:defaultValue:), r44, @[@"chatDays"], 0);
    if (!r45) goto label_0x097624;
    if (r46 <= 0) goto label_0x097184;
    r47 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r47) goto label_0x0975cc;
    (DYVal(&local_0x68[0x10]))(&local_0x68, r44, @[@"chatDays"]);
    return;
    goto label_0x0975d8;
    r48 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x68, r44, @[@"chatDays"]);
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
    r1 = DYMsg(nativeStreakIconForLevel, @selector(length));
    if (!r1) goto label_0x0976a0;
    if (!DYCallSDK(NSClassFromString, @"AWEIMConsecutiveChatIcon")) goto label_0x0976a4;
    r2 = DYCallSDK(NSSelectorFromString, @"iconImageWithLevel:flamePetElfIconName:", nativeStreakIconForLevel);
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEIMConsecutiveChatIcon"), r2, nativeStreakIconForLevel);
    if (!(r3 & 1)) goto label_0x0976a0;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMConsecutiveChatIcon"), r2, nativeStreakIconForLevel);
    r5 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, nativeStreakIconForLevel, 0);
    if ((r6 & 1)) goto label_0x0976a4;

label_0x0976a0: ;
    return 0;
    if (w1 != 1) goto label_0x0976c8;
    r7 = DYCallSDK(objc_begin_catch, 0);
    r8 = DYCallSDK(objc_end_catch, r7);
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
    r1 = DYCallSDK(NSSelectorFromString, @"didConsecutiveChatTodayOnConversation:peerUser:", didRenewLegacyStreakForConversation, peerUser);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEIMChatListConsecutiveChatDaysHintProvider"), @[@"sharedInstance"]);
    r3 = DYMsg(r2, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x097788;
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != 4) goto label_0x097788;
    r5 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r5)) != 0x42) goto label_0x097788;
    r6 = DYMsg(r2, r1, didRenewLegacyStreakForConversation);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    goto label_0x09778c;

label_0x097788: ;
    goto label_0x0977b4;
    goto label_0x0977a0;
    goto label_0x0977a0;

label_0x0977a0: ;
    if (w1 != 1) goto label_0x0977c8;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);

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
    r1 = DYMsg(intoItem, @selector(identifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x0978c0;
    r3 = DYMsg(self, @selector(streakCacheBySessionId));
    r4 = DYMsg(intoItem, @selector(identifier));
    r5 = DYMsg(r3, @selector(objectForKeyedSubscript:), r4);
    if (!r5) goto label_0x0978cc;
    r6 = DYMsg(r5, @selector(days));
    if (r6 > 0) goto label_0x097888;
    r7 = DYMsg(r5, @selector(text));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x0979f4;
    r9 = DYMsg(r5, @selector(days));
    r10 = DYMsg(intoItem, @selector(setStreakDays:), r9);
    r11 = DYMsg(r5, @selector(text));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x097920;
    r13 = DYMsg(r5, @selector(text));
    goto label_0x097944;

label_0x0978c0: ;
    goto label_0x098340;

label_0x0978cc: ;
    r14 = DYMsg(v8[0xf60], @selector(safeStringFrom:selectors:), conversation, @[@"identifier", @"conversationID", @"conversationId"]);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x0979ec;
    r16 = DYMsg(self, @selector(streakCacheBySessionId));
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), r14);
    if (r17) goto label_0x097860;
    goto label_0x0979f4;

label_0x097920: ;
    r18 = DYMsg(r17, @selector(days));
    r19 = DYMsg(g_data_0x765790, @selector(stringWithFormat:), @"%ld");
    r20 = DYMsg(intoItem, @selector(setStreakText:), r19);
    r21 = DYMsg(r17, @selector(iconURL));
    r22 = DYMsg(intoItem, @selector(setStreakIconURL:), r21);
    r23 = DYMsg(r17, @selector(iconImage));
    r24 = DYMsg(intoItem, @selector(setStreakIconImage:), r23);
    r25 = DYMsg(r17, @selector(textColor));
    r26 = DYMsg(intoItem, @selector(setStreakTextColor:), r25);
    r27 = DYMsg(r17, @selector(level));
    r28 = DYMsg(intoItem, @selector(setStreakLevel:), r27);
    r29 = DYMsg(r17, @selector(dimmed));
    r30 = DYMsg(intoItem, @selector(setStreakDimmed:), r29);
    r31 = DYMsg(r17, @selector(nativeState));
    *nativeState = r31;
    goto label_0x0979fc;

label_0x0979f4: ;

label_0x0979fc: ;
    r32 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), conversation, @[@"sharedSyncedExt", @"syncedExt"]);
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, conversation, @[@"sharedSyncedExt", @"syncedExt"]);
    if ((r34 & 1)) goto label_0x097a58;
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), populateStreakForModel, @[@"sharedSyncedExt", @"syncedExt"]);

label_0x097a58: ;
    r36 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r35, r36);
    if (!(r37 & 1)) goto label_0x098338;
    r38 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"a:consecutive_conv_switch_off");
    r39 = DYMsg(objc_getClass("NSString"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r38, r39, @"a:consecutive_conv_switch_off");
    if (!(r40 & 1)) goto label_0x097ae8;
    r41 = DYMsg(r38, @selector(isEqualToString:), @"1");
    if ((r41 & 1)) goto label_0x098330;
    r42 = DYMsg(r38, @selector(lowercaseString));
    r43 = DYMsg(r42, @selector(isEqualToString:), @"true");
    if (!(r43 & 1)) goto label_0x097ae8;
    goto label_0x098330;

label_0x097ae8: ;
    r44 = DYMsg(intoItem, @selector(streakDays));
    r45 = DYMsg(intoItem, @selector(streakLevel));
    r46 = DYMsg(intoItem, @selector(streakText));
    r47 = DYMsg(intoItem, @selector(streakDimmed));
    r48 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"a:consecutive_chat");
    r49 = DYMsg(r38[0xb88], @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r48, r49, @"a:consecutive_chat");
    if (!(r50 & 1)) goto label_0x097b98;
    r51 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r52 = DYMsg(r48, @selector(stringByTrimmingCharactersInSet:), r51);
    goto label_0x097b9c;

label_0x097b98: ;

label_0x097b9c: ;
    r53 = DYMsg(0, @selector(hasPrefix:), @"{");
    if (!(r53 & 1)) goto label_0x097bbc;
    goto label_0x097bd8;

label_0x097bbc: ;
    r54 = DYMsg(0, @selector(componentsSeparatedByString:), @":");

label_0x097bd8: ;
    r55 = DYCallSDK(NSSelectorFromString, @"currentStreakInfoModelWithSharedSyncedExt:");
    r56 = DYMsg(r54, @selector(count));
    if (r56 > 2) goto label_0x097d18;
    if (!DYCallSDK(NSClassFromString, @"AWEIMConsecutiveChatDaysUtils")) goto label_0x097d18;
    r57 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEIMConsecutiveChatDaysUtils"), r55);
    if (!(r57 & 1)) goto label_0x097d20;
    r58 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMConsecutiveChatDaysUtils"), r55, r35);
    if (!r58) goto label_0x097d28;
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r58, @[@"days"], 0);
    if (r59 > 0) goto label_0x097c6c;
    r60 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r58, @[@"realDays"], 0);

label_0x097c6c: ;
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r58, @[@"state"], 0);
    r62 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r58, @[@"level"]);
    r63 = hook_or_fn_0x0a6610(r61, r62, r58, @[@"level"]);
    if (@selector(iconOnlyMode) != 1) goto label_0x097df8;
    if (r47 == r63) goto label_0x097d30;

label_0x097cf0: ;
    r64 = DYMsg(intoItem, @selector(setStreakIconImage:), 0);
    r65 = DYMsg(intoItem, @selector(setStreakIconURL:), 0);
    r66 = DYMsg(intoItem, @selector(setStreakTextColor:), 0);
    goto label_0x097d60;

label_0x097d18: ;
    goto label_0x097e08;

label_0x097d20: ;
    goto label_0x097e08;

label_0x097d28: ;
    goto label_0x097e00;

label_0x097d30: ;
    r67 = DYMsg(v0, @selector(length));
    if (!r67) goto label_0x097d60;
    r68 = DYMsg(r62, @selector(length));
    if (!r68) goto label_0x097d60;
    r69 = DYMsg(r68, @selector(isEqualToString:), r62);
    if (!(r69 & 1)) goto label_0x097cf0;

label_0x097d60: ;
    if (r44 == v0) goto label_0x097d7c;

label_0x097d7c: ;
    *v8 = r61;
    r70 = DYMsg(r62, @selector(length));
    if (!r70) goto label_0x097db4;
    r71 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r58, @[@"simplifyText", @"text"]);
    r72 = DYMsg(r71, @selector(length));
    if (!r72) goto label_0x097df0;
    r73 = DYMsg(r71, @selector(length));
    if (r73 > 8) goto label_0x097df0;
    r74 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r75 = DYMsg(r74, @selector(timeIntervalSince1970));
    if ((0 & 1)) goto label_0x097f00;
    r76 = DYMsg(r54, @selector(count));
    if (r76 < 3) goto label_0x097f00;
    r77 = DYMsg(r54, @selector(objectAtIndexedSubscript:), 0);
    r78 = DYMsg(r77, @selector(integerValue));
    r79 = DYMsg(r54, @selector(objectAtIndexedSubscript:), 1);
    r80 = DYMsg(r79, @selector(integerValue));
    r81 = DYMsg(r54, @selector(objectAtIndexedSubscript:), 2);
    r82 = DYMsg(r81, @selector(integerValue));
    if (r78 < 1) goto label_0x097fb4;
    if (r82 <= 1) goto label_0x097f60;
    if (r80 < 1) goto label_0x097ef8;
    if (!(((*DYVal(r80)) > 0) & 1)) goto label_0x0980f4;

label_0x097ef8: ;
    goto label_0x098188;

label_0x097f00: ;
    if ((v0 < 1) != 1) goto label_0x097f60;
    r83 = DYMsg(0, @selector(dataUsingEncoding:), 4);
    if (!r83) goto label_0x097f6c;
    r84 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r83, 0, 0);
    goto label_0x097f70;

label_0x097f60: ;
    goto label_0x098180;

label_0x097f6c: ;
    r85 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, 0, r85);
    if (!(r86 & 1)) goto label_0x097fac;
    r87 = DYMsg(0, @selector(objectForKeyedSubscript:), @"days");
    if (!r87) goto label_0x097fbc;
    goto label_0x097fd8;

label_0x097fac: ;
    goto label_0x098170;

label_0x097fb4: ;
    goto label_0x098178;

label_0x097fbc: ;
    r88 = DYMsg(0, @selector(objectForKeyedSubscript:), @"chat_days");
    r89 = DYMsg(0, @selector(objectForKeyedSubscript:), @"end");
    if (!r89) goto label_0x098010;
    goto label_0x09802c;

label_0x098010: ;
    r90 = DYMsg(0, @selector(objectForKeyedSubscript:), @"expire_time");
    r91 = DYCallSDK(objc_opt_respondsToSelector, r90, @selector(integerValue), @"expire_time");
    if (!(r91 & 1)) goto label_0x098058;
    r92 = DYMsg(r90, @selector(integerValue));
    goto label_0x09805c;

label_0x098058: ;

label_0x09805c: ;
    r93 = DYCallSDK(objc_opt_respondsToSelector, r88, @selector(integerValue));
    if (!(r93 & 1)) goto label_0x0980e0;
    r94 = DYMsg(r88, @selector(integerValue));
    if (r94 < 1) goto label_0x0980ec;
    if (0 <= 1) goto label_0x098160;
    r95 = DYMsg(r88, @selector(integerValue));
    r96 = DYMsg(0, @selector(objectForKeyedSubscript:), @"state");
    r97 = DYCallSDK(objc_opt_respondsToSelector, r96, @selector(integerValue), @"state");
    if (!(r97 & 1)) goto label_0x098140;
    r98 = DYMsg(r96, @selector(integerValue));
    *(r78 + -43200) = r98;
    goto label_0x098148;

label_0x0980e0: ;
    goto label_0x098160;

label_0x0980ec: ;
    goto label_0x098160;

label_0x0980f4: ;
    if (peerUser) goto label_0x098104;
    r99 = DYMsg(intoItem, @selector(category));
    if (r99 != 1) goto label_0x098388;

label_0x098104: ;
    r100 = DYMsg(self, @selector(didRenewLegacyStreakForConversation:peerUser:), conversation, peerUser);
    if (!r100) goto label_0x09837c;
    r101 = DYMsg(r100, @selector(boolValue));
    goto label_0x098380;

label_0x098140: ;

label_0x098148: ;
    r102 = hook_or_fn_0x0a6610(0);

label_0x098178: ;

label_0x098180: ;
    if (r95 < 1) goto label_0x09831c;
    r103 = DYMsg(intoItem, @selector(setStreakDays:), r95);
    r104 = DYMsg(r100, @selector(length));
    if (r104) goto label_0x0981c4;
    r105 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");

label_0x0981c4: ;
    r106 = DYMsg(intoItem, @selector(setStreakText:), r105);
    r107 = DYMsg(r106, @selector(length));
    if (r107) goto label_0x098278;
    r108 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"a:consecutive_chat_level_new");
    if (!r108) goto label_0x09820c;
    goto label_0x098228;

label_0x09820c: ;
    r109 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"a:consecutive_chat_level");
    r110 = DYMsg(objc_getClass("NSString"), @selector(class));
    r111 = DYCallSDK(objc_opt_isKindOfClass, r109, r110, @"a:consecutive_chat_level");
    if (!(r111 & 1)) goto label_0x098244;
    goto label_0x098268;

label_0x098244: ;
    r112 = DYCallSDK(objc_opt_respondsToSelector, r109, @selector(stringValue));
    if (!(r112 & 1)) goto label_0x098270;
    r113 = DYMsg(r109, @selector(stringValue));

label_0x098278: ;
    r114 = DYMsg(intoItem, @selector(setStreakLevel:), v2);
    if (((r100 != 0) & 1)) goto label_0x0982a0;
    r115 = hook_or_fn_0x0a6610((*(r100 != 0)));
    r116 = DYMsg(intoItem, @selector(setStreakDimmed:), r115);
    r117 = DYMsg(intoItem, @selector(streakDimmed));
    if ((r117 & 1)) goto label_0x098318;
    r118 = DYMsg(intoItem, @selector(streakIconImage));
    if (r118) goto label_0x098314;
    r119 = DYMsg(intoItem, @selector(streakIconURL));
    r120 = DYMsg(r119, @selector(length));
    if (r120) goto label_0x098314;
    r121 = DYMsg(r95, @selector(length));
    if (!r121) goto label_0x098374;
    r122 = DYMsg(self, @selector(nativeStreakIconForLevel:), r95);
    r123 = DYMsg(intoItem, @selector(setStreakIconImage:), r122);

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
    r124 = DYCallSDK(objc_begin_catch);
    r125 = DYCallSDK(objc_end_catch, r124);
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
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), extractAvatarURLFromModel, @[@"avatarURLModel", @"avatarIconURLModel", @"secondaryAvatarURLModel"]);
    r2 = DYMsg(self, @selector(urlStringFromAWEURLModel:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x09843c;
    goto label_0x0984ec;

label_0x09843c: ;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), extractAvatarURLFromModel, @[@"avatar", @"avatarForKVO", @"liveCustomServiceConAvatar"]);
    r5 = DYMsg(r4, @selector(hasPrefix:), @"http");
    if (!r5) goto label_0x098478;
    goto label_0x0984e8;

label_0x098478: ;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), extractAvatarURLFromModel, @[@"peerUser"]);
    if (!r6) goto label_0x0984e0;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"avatarThumb", @"avatarMedium", @"avatarURL"]);
    r8 = DYMsg(r4, @selector(urlStringFromAWEURLModel:), r7);
    r9 = DYMsg(r8, @selector(length));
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r1, urlStringFromAWEURLModel);
    if (!(r2 & 1)) goto label_0x098544;
    goto label_0x098648;

label_0x09853c: ;
    goto label_0x098648;

label_0x098544: ;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r3);
    if (!(r4 & 1)) goto label_0x098570;
    r5 = DYMsg(urlStringFromAWEURLModel, @selector(absoluteString));
    goto label_0x098648;

label_0x098570: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, urlStringFromAWEURLModel, r6);
    if (!(r7 & 1)) goto label_0x0985ac;
    r8 = DYMsg(urlStringFromAWEURLModel, @selector(firstObject));
    r9 = DYMsg(r5[0xb88], @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    goto label_0x098644;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r13 & 1)) goto label_0x09860c;
    r14 = DYMsg(r11, @selector(count));
    if (!r14) goto label_0x09860c;
    r15 = DYMsg(r11, @selector(firstObject));
    r16 = DYMsg(((cond != 0) ? DYVal(r8 ) : DYVal(0))[0xb88], @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, urlStringFromAWEURLModel, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r17 & 1)) goto label_0x098614;
    goto label_0x098640;

label_0x09860c: ;
    goto label_0x098644;

label_0x098614: ;
    r18 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r15, r18);
    if (!(r19 & 1)) goto label_0x09863c;
    r20 = DYMsg(r15, @selector(absoluteString));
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x0986cc;
    r2 = DYMsg(self, @selector(skylightSyncScheduled));
    if ((r2 & 1)) goto label_0x0986f0;
    r3 = DYMsg(self, @selector(overlayView));
    if (!r3) goto label_0x0986f0;
    r4 = DYMsg(self, @selector(setSkylightSyncScheduled:), 1);
    r5 = DYCallSDK(dispatch_time, 0, 0x7270e00, 1);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0);
    goto label_0x0986f0;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28, &local_0x0);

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
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), v2);
    r2 = DYMsg(r1, @selector(imageWithActions:), &local_0x0);
    return r2;
}

// [0x098764..0x098840]
- (BOOL)wantNativeSkylightHosted {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    if (!r2) goto label_0x0987e8;
    r3 = DYMsg(r1, @selector(headerMode));
    if (r3 != 2) goto label_0x0987e8;
    r4 = DYMsg(r1, @selector(showDailySkylightCard));
    if (!r4) goto label_0x0987e8;
    r5 = DYMsg(self, @selector(overlayView));
    if (!r5) goto label_0x0987fc;
    r6 = DYMsg(self, @selector(overlayView));
    r7 = DYMsg(r6, @selector(isHidden));
    if (!(r7 & 1)) goto label_0x098804;
    goto label_0x098834;

label_0x0987e8: ;
    return 0;

label_0x0987fc: ;
    goto label_0x098838;

label_0x098804: ;
    r8 = DYMsg(0, @selector(overlayView));
    r9 = DYMsg(r8, @selector(dailyCard));
    r10 = DYMsg(r9, @selector(isHidden));
    goto label_0x0987ec;

label_0x0987ec: ;
label_0x098834: ;
label_0x098838: ;
    return (BOOL)DYVal();
}

// [0x098840..0x0988b8]
- (BOOL)isNativeSkylightScrolling {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(nativeSkylightCollectionView));
    if (!r1) goto label_0x098868;
    goto label_0x098880;

label_0x098868: ;
    r2 = DYMsg(self, @selector(resolveSkylightCollectionView));
    if (!r2) goto label_0x0988a4;
    r3 = DYMsg(r2, @selector(isTracking));
    if ((r3 & 1)) goto label_0x098890;
    r4 = DYMsg(r2, @selector(isDragging));
    if (!(r4 & 1)) goto label_0x098898;

label_0x098890: ;
    goto label_0x0988a8;
    r5 = DYMsg(r2, @selector(isDecelerating));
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
    r1 = DYMsg(self, @selector(nativeSkylightCollectionView));
    if (!r1) goto label_0x0988e8;
    goto label_0x098900;

label_0x0988e8: ;
    r2 = DYMsg(self, @selector(resolveSkylightCollectionView));
    if (!r2) goto label_0x09892c;
    r3 = DYMsg(r2, @selector(numberOfSections));

label_0x09890c: ;
    if (v23 == 0) goto label_0x098928;
    r4 = DYMsg(r2, @selector(numberOfItemsInSection:), 0);
    goto label_0x09890c;

label_0x098928: ;
    if ((r4 + 0)) goto label_0x0989f8;
    r5 = DYMsg(self, @selector(resolveSkylightDataSourceForCollectionView:), r2);
    if (!r5) goto label_0x0989f0;
    r6 = DYCallSDK(NSSelectorFromString, @"snapshot", r2);
    r7 = DYCallSDK(objc_opt_respondsToSelector, r5, r6, r2);
    if (!(r7 & 1)) goto label_0x0989f0;
    r8 = DYMsg(r5, @selector(valueForKey:), @"snapshot");
    if (!r8) goto label_0x0989c4;
    r9 = DYCallSDK(NSSelectorFromString, @"itemIdentifiers", r6, @"snapshot");
    r10 = DYCallSDK(objc_opt_respondsToSelector, r8, r9, @"snapshot");
    if (!(r10 & 1)) goto label_0x0989c4;
    r11 = DYMsg(r8, @selector(valueForKey:), @"itemIdentifiers");
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"itemIdentifiers");
    if (!(r13 & 1)) goto label_0x0989cc;
    r14 = DYMsg(r11, @selector(count));
    goto label_0x0989d0;

label_0x0989c4: ;
    goto label_0x0989d4;

label_0x0989cc: ;
    goto label_0x0989f4;
    goto label_0x0989e0;

label_0x0989e0: ;
    if (w1 != 1) goto label_0x098a08;
    r15 = DYCallSDK(objc_begin_catch);
    r16 = DYCallSDK(objc_end_catch, r15);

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
    r1 = DYMsg(self, @selector(nativeSkylightView));
    if (r1) goto label_0x098cc4;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(chatListVC));
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x098ac0;
    r5 = DYMsg(self, @selector(chatListVC));
    r6 = DYMsg(r5, @selector(view));
    if (!r6) goto label_0x098ac4;
    r7 = DYMsg(self, @selector(chatListVC));
    r8 = DYMsg(r7, @selector(view));
    r9 = DYMsg(r2, @selector(addObject:), r8);

label_0x098ac4: ;
    r10 = DYMsg(self, @selector(messageTabVC));
    r11 = DYMsg(r10, @selector(isViewLoaded));
    if (!r11) goto label_0x098b68;
    r12 = DYMsg(self, @selector(messageTabVC));
    r13 = DYMsg(r12, @selector(view));
    if (!r13) goto label_0x098b64;
    r14 = DYMsg(self, @selector(messageTabVC));
    r15 = DYMsg(r14, @selector(view));
    r16 = DYMsg(r2, @selector(containsObject:), r15);
    if ((r16 & 1)) goto label_0x098b6c;
    r17 = DYMsg(self, @selector(messageTabVC));
    r18 = DYMsg(r17, @selector(view));
    r19 = DYMsg(r2, @selector(addObject:), r18);

label_0x098b6c: ;
    r20 = DYMsg(self, @selector(chatListVC));
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r20, @[@"tableView"]);
    r22 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, r20, @[@"tableView"]);
    if (!(r23 & 1)) goto label_0x098bd8;
    r24 = DYMsg(r21, @selector(tableHeaderView));
    if (!r24) goto label_0x098bd4;
    r25 = DYMsg(r2, @selector(containsObject:), r24);
    if ((r25 & 1)) goto label_0x098bd4;
    r26 = DYMsg(r2, @selector(addObject:), r24);

label_0x098bd8: ;
    r27 = DYMsg(r2, @selector(count));
    if (!r27) goto label_0x098cbc;
    r28 = DYMsg(r2, @selector(firstObject));
    r29 = DYMsg(r2, @selector(removeObjectAtIndex:), 0);
    r30 = DYMsg(self, @selector(overlayView));
    if (r28 == r30) goto label_0x098ca8;
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightListView")) goto label_0x098c2c;
    r31 = DYCallSDK(objc_opt_isKindOfClass, r28, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), 0);
    if ((r31 & 1)) goto label_0x098cb0;
    r32 = DYMsg(r28, @selector(class));
    r33 = DYCallSDK(NSStringFromClass, r32, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), 0);
    r34 = DYMsg(r33, @selector(containsString:), @"AWEIMSkylightListView");
    if (r34) goto label_0x098cb0;
    r35 = DYMsg(r28, @selector(subviews));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r36) goto label_0x098ca4;

label_0x098c74: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x098c84;
    r37 = DYCallSDK(objc_enumerationMutation, r35);
    r38 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r36) goto label_0x098c78;
    r39 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r39) goto label_0x098c74;
    goto label_0x098be0;
    r40 = DYMsg(self, @selector(handleNativeSkylightView:), r28);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x098cd4;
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
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x098d50;
    r2 = DYMsg(self, @selector(wantNativeSkylightHosted));
    if (!r2) goto label_0x098d50;
    r3 = DYMsg(self, @selector(nativeSkylightView));
    if (!r3) goto label_0x098d58;
    r4 = DYMsg(self, @selector(nativeSkylightView));
    r5 = DYMsg(styleHostedSkylightCell, @selector(isDescendantOfView:), r4);
    goto label_0x098d5c;

label_0x098d50: ;
    goto label_0x098d60;

label_0x098d58: ;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(self, @selector(overlayView));
    r8 = DYMsg(r7, @selector(traitCollection));
    r9 = DYMsg(r6, @selector(isDarkActiveForTraitCollection:), r8);
    r10 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d_%d_%.0f_%.0.0f");
    if ((force & 1)) goto label_0x098e14;
    r13 = DYCallSDK(objc_getAssociatedObject, styleHostedSkylightCell, 0x88bde1, @"%d_%d_%.0f_%.0.0f");
    r14 = DYMsg(r12, @selector(isEqualToString:), r13);
    if ((r14 & 1)) goto label_0x099470;

label_0x098e14: ;
    r15 = DYCallSDK(objc_setAssociatedObject, styleHostedSkylightCell, 0x88bde1, r12, 3);
    if (!(0 & 1)) goto label_0x09936c;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r17 = DYMsg(styleHostedSkylightCell, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(styleHostedSkylightCell, @selector(setOpaque:), 0);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r21 = DYMsg(r20, @selector(setBackgroundColor:), r19);
    r22 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r23 = DYMsg(r22, @selector(setOpaque:), 0);
    r24 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r27 = DYMsg(r26, @selector(bounds));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r29 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r29);
    r31 = DYMsg(r30, @selector(count));
    if (!r31) goto label_0x099464;
    r32 = DYMsg(r30, @selector(firstObject));
    r33 = DYMsg(r30, @selector(removeObjectAtIndex:), 0);
    r34 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    if (r32 == r34) goto label_0x098fc0;
    r35 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r32, r35, 0, 3);
    if ((r36 & 1)) goto label_0x098fc0;
    r37 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r32, r37, 0, 3);
    if (!(r38 & 1)) goto label_0x099188;
    r39 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r32, r39, 0, 3);
    if (!(r40 & 1)) goto label_0x099304;
    r41 = DYMsg(r32, @selector(isHidden));
    if ((r41 & 1)) goto label_0x099304;
    r42 = DYMsg(r32, @selector(alpha));
    if (0.15 <= 0.05) goto label_0x099304;
    r43 = DYMsg(r32, @selector(bounds));
    r44 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r45 = DYMsg(r32, @selector(convertRect:toView:), r44, 3);
    r46 = DYMsg(r32, @selector(backgroundColor));
    if (!r46) goto label_0x099058;
    r47 = DYMsg(r32, @selector(backgroundColor));
    r48 = DYMsg(r47, @selector(getWhite:alpha:), 0, &local_0xa8);

label_0x099058: ;
    r49 = DYMsg(r32, @selector(superview));
    if (!r49) goto label_0x099234;
    r50 = DYMsg(r32, @selector(superview));
    r51 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    if (r50 == r51) goto label_0x099228;
    r52 = DYMsg(r32, @selector(superview));
    r53 = DYMsg(r52, @selector(bounds));
    if (d14 <= d0) goto label_0x09923c;
    r54 = DYMsg(r32, @selector(superview));
    r55 = DYMsg(r54, @selector(backgroundColor));
    if (!r55) goto label_0x09913c;
    r56 = DYMsg(r32, @selector(superview));
    r57 = DYMsg(r56, @selector(backgroundColor));
    r58 = DYMsg(r57, @selector(getWhite:alpha:), 0, &local_0xa0);

label_0x09913c: ;
    if (d0 > d1) goto label_0x09924c;
    r59 = DYMsg(r32, @selector(superview));
    r60 = DYMsg(r59, @selector(layer));
    r61 = DYMsg(r60, @selector(cornerRadius));
    goto label_0x099250;
    r62 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r32, r62);
    if ((r63 & 1)) goto label_0x098fc4;
    if (d8 <= 30) goto label_0x098fc4;
    r64 = DYMsg(r32, @selector(bounds));
    if (d2 < d14) goto label_0x098fc4;
    r65 = DYMsg(r32, @selector(bounds));
    if (d3 < 30) goto label_0x098fc4;
    r66 = DYMsg(r32, @selector(layer));
    r67 = DYMsg(r66, @selector(cornerRadius));
    if (30 <= 4) goto label_0x098fc0;
    r68 = DYMsg(r32, @selector(layer));
    r69 = DYMsg(r68, @selector(borderWidth));
    if (d10 <= 0.5) goto label_0x098fc4;
    r70 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r71 = DYMsg(r32, @selector(setBackgroundColor:), r70);
    r72 = DYMsg(r32, @selector(setOpaque:), 0);
    goto label_0x098fc4;

label_0x099234: ;
    goto label_0x099258;

label_0x09923c: ;
    goto label_0x099250;

label_0x09924c: ;

label_0x099250: ;
    if (d9 <= 40) goto label_0x099300;
    r73 = DYCallSDK(CGRectGetMidY);
    if ((((20 > d1) ? ((d10 >= 20) ? (40 <= d4) : (0 + 1)) : (0 + 1)) & 1)) goto label_0x099300;
    r74 = DYCallSDK(objc_getAssociatedObject, r32, 0x88bde2);
    if (r74) goto label_0x0992f4;
    r75 = DYMsg(r32, @selector(textColor));
    if (!r75) goto label_0x0992f8;
    r76 = DYMsg(r32, @selector(textColor));
    r77 = DYCallSDK(objc_setAssociatedObject, r32, 0x88bde2, r76, 1);

label_0x0992f8: ;
    r78 = DYMsg(r32, @selector(setTextColor:), r28);
    r79 = DYMsg(r32, @selector(subviews));
    r80 = DYMsg(r79, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf0, 16);
    if (!r80) goto label_0x099360;

label_0x09932c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09933c;
    r81 = DYCallSDK(objc_enumerationMutation, r79);

label_0x09933c: ;
    r82 = DYMsg(r30, @selector(addObject:), v8[0]);
    if ((0 + 1) < r80) goto label_0x099330;
    r83 = DYMsg(r79, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf0, 16);
    if (r83) goto label_0x09932c;
    goto label_0x098f6c;

label_0x09936c: ;
    r84 = DYMsg(styleHostedSkylightCell, @selector(contentView));
    r85 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r84);
    r86 = DYMsg(r85, @selector(count));
    if (!r86) goto label_0x099468;
    r87 = DYMsg(r85, @selector(firstObject));
    r88 = DYMsg(r85, @selector(removeObjectAtIndex:), 0);
    r89 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r90 = DYCallSDK(objc_opt_isKindOfClass, r87, r89, 0);
    if (!(r90 & 1)) goto label_0x0993f4;
    r91 = DYCallSDK(objc_getAssociatedObject, r87, 0x88bde2, 0);
    if (!r91) goto label_0x0993f0;
    r92 = DYMsg(r87, @selector(setTextColor:), r91);
    r93 = DYCallSDK(objc_setAssociatedObject, r87, 0x88bde2, 0, 1);
    r94 = DYMsg(r87, @selector(subviews));
    r95 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (!r95) goto label_0x099458;

label_0x099420: ;

label_0x099424: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x099434;
    r96 = DYCallSDK(objc_enumerationMutation, r94);

label_0x099434: ;
    r97 = DYMsg(r85, @selector(addObject:), v8[0]);
    if ((0 + 1) < r95) goto label_0x099424;
    r98 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (r98) goto label_0x099420;
    goto label_0x09939c;
    if (stack_chk_guard != v8) goto label_0x09948c;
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
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x099914;
    r2 = DYMsg(enforceMountedSkylightCollectionViewBounds, @selector(bounds));
    if (d2 > 60) goto label_0x099914;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), enforceMountedSkylightCollectionViewBounds);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x099910;
    r5 = DYMsg(r3, @selector(firstObject));
    r6 = DYMsg(r3, @selector(removeObjectAtIndex:), 0);
    r7 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, 0);
    if ((r8 & 1)) goto label_0x09981c;
    r9 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r5, r9, 0);
    if (!(r10 & 1)) goto label_0x099778;
    r11 = DYMsg(self, @selector(setNativeSkylightCollectionView:), r5);
    r12 = DYMsg(r5, @selector(superview));
    if (!r12) goto label_0x09976c;
    r13 = DYMsg(r12, @selector(bounds));
    if (d2 <= 60) goto label_0x09976c;
    r14 = DYMsg(r12, @selector(bounds));
    if (d3 <= 60) goto label_0x09976c;
    r15 = DYMsg(r12, @selector(bounds));
    r16 = DYMsg(r5, @selector(frame));
    if (60 > 1) goto label_0x0995e0;
    r17 = DYMsg(r5, @selector(frame));
    if (60 > 1) goto label_0x0995e0;
    r18 = DYMsg(r5, @selector(frame));
    if (60 > 1) goto label_0x0995e0;
    r19 = DYMsg(r5, @selector(frame));
    if (60 <= 1) goto label_0x09976c;
    r20 = DYMsg(r5, @selector(constraints));
    r21 = DYMsg(r20, @selector(copy));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b0, 16);
    if (!r22) goto label_0x099674;

label_0x099610: ;

label_0x099614: ;
    if ((*DYVal(v8)) == ((*DYVal(0x404e000000000000)))) goto label_0x099624;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x099624: ;
    r24 = DYMsg(v8[0], @selector(isActive));
    if (!r24) goto label_0x09965c;
    r25 = DYMsg(v8[0], @selector(firstAttribute));
    if (r25 == 7) goto label_0x099654;
    r26 = DYMsg(v8[0], @selector(firstAttribute));
    if (r26 != 8) goto label_0x09965c;
    r27 = DYMsg(v8[0], @selector(setActive:), 0);
    if ((0 + 1) < r22) goto label_0x099614;
    r28 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b0, 16);
    if (r28) goto label_0x099610;
    r29 = DYMsg(r12, @selector(constraints));
    r30 = DYMsg(r29, @selector(copy));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r31) goto label_0x09972c;

label_0x0996a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0996b8;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x0996b8: ;
    r33 = DYMsg(v8[0], @selector(isActive));
    if (!r33) goto label_0x099714;
    r34 = DYMsg(v8[0], @selector(firstItem));
    if (r34 == r5) goto label_0x099708;
    r35 = DYMsg(v8[0], @selector(secondItem));
    if (r35 == r5) goto label_0x09970c;
    goto label_0x099714;
    r36 = DYMsg(v8[0], @selector(setActive:), 0);
    if ((0 + 1) < r31) goto label_0x0996ac;
    r37 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r37) goto label_0x0996a8;
    r38 = DYMsg(r5, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 1);
    r39 = DYMsg(r5, @selector(setAutoresizingMask:), 18);
    r40 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r41 = DYMsg(r5, @selector(collectionViewLayout));
    r42 = DYMsg(r41, @selector(invalidateLayout));
    goto label_0x099818;

label_0x099778: ;
    if (r5 == v8[0]) goto label_0x0997b4;
    r43 = DYMsg(r5, @selector(superview));
    if (r43 != v8[0]) goto label_0x0997b0;
    r44 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r5, r44);
    if ((r45 & 1)) goto label_0x0997b0;
    r46 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r47 = DYCallSDK(objc_opt_isKindOfClass, r5, r46);
    if (!(r47 & 1)) goto label_0x099824;
    r48 = DYMsg(r5, @selector(subviews));
    r49 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r49) goto label_0x099818;

label_0x0997e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0997f0;
    r50 = DYCallSDK(objc_enumerationMutation, r48);

label_0x0997f0: ;
    r51 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r49) goto label_0x0997e4;
    r52 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r52) goto label_0x0997e0;
    goto label_0x099518;
    r53 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r5, r53, &local_0x30, &local_0x130);
    if ((r54 & 1)) goto label_0x0997b4;
    r55 = DYMsg(r5, @selector(frame));
    if (d2 > d0) goto label_0x099854;
    r56 = DYMsg(r5, @selector(frame));
    if (d3 <= d0) goto label_0x0997b4;

label_0x099854: ;
    r57 = DYMsg(r5, @selector(constraints));
    r58 = DYMsg(r57, @selector(copy));
    r59 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r59) goto label_0x0998e8;

label_0x099888: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x099898;
    r60 = DYCallSDK(objc_enumerationMutation, r58);

label_0x099898: ;
    r61 = DYMsg(v8[0], @selector(isActive));
    if (!r61) goto label_0x0998d0;
    r62 = DYMsg(v8[0], @selector(firstAttribute));
    if (r62 == 7) goto label_0x0998c8;
    r63 = DYMsg(v8[0], @selector(firstAttribute));
    if (r63 != 8) goto label_0x0998d0;
    r64 = DYMsg(v8[0], @selector(setActive:), 0);
    if ((0 + 1) < r59) goto label_0x09988c;
    r65 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r65) goto label_0x099888;
    r66 = DYMsg(r5, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 1);
    r67 = DYMsg(r5, @selector(setAutoresizingMask:), 18);
    r68 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x0997b4;
    if (stack_chk_guard != v8) goto label_0x09992c;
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
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x099cbc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(styleMountedNativeSkylightView, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(styleMountedNativeSkylightView, @selector(setOpaque:), 0);
    r5 = DYMsg(self, @selector(enforceMountedSkylightCollectionViewBounds:), styleMountedNativeSkylightView);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), styleMountedNativeSkylightView);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x099cb8;
    r8 = DYMsg(r6, @selector(firstObject));
    r9 = DYMsg(r6, @selector(removeObjectAtIndex:), 0);
    r10 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r8, r10, 0);
    if ((r11 & 1)) goto label_0x099cb0;
    r12 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r8, r12, 0);
    if (!(r13 & 1)) goto label_0x099b4c;
    r14 = DYMsg(self, @selector(setNativeSkylightCollectionView:), r8);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r8, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(r8, @selector(setOpaque:), 0);
    r18 = DYMsg(r8, @selector(setBackgroundView:), 0);
    r19 = DYMsg(r8, @selector(setShowsHorizontalScrollIndicator:), 0);
    r20 = DYMsg(r8, @selector(setUserInteractionEnabled:), 1);
    r21 = DYMsg(r8, @selector(setScrollEnabled:), 1);
    r22 = DYMsg(r8, @selector(setHidden:), 0);
    r23 = DYMsg(r8, @selector(setAlpha:), 1);
    r24 = DYMsg(r8, @selector(collectionViewLayout));
    r25 = DYMsg(r24, @selector(collectionViewContentSize));
    if (d8 > 96) goto label_0x099ae0;
    r26 = DYMsg(self, @selector(nativeSkylightNaturalHeight));
    if (d8 <= (160 + 6)) goto label_0x099ae0;
    r27 = DYMsg(self, @selector(setNativeSkylightNaturalHeight:), 0);
    *&local_0xb8 = /* weak */ self;
    r28 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x88, 0);
    r29 = DYMsg(r8, @selector(visibleCells));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (!r30) goto label_0x099b40;

label_0x099b08: ;
    if ((*DYVal(v8)) == g_data_0x7516b0) goto label_0x099b18;
    r31 = DYCallSDK(objc_enumerationMutation, r29);
    r32 = DYMsg(self, @selector(styleHostedSkylightCell:force:), (*DYVal(v8))[0], 1);
    if ((0 + 1) < r30) goto label_0x099b0c;
    r33 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (r33) goto label_0x099b08;
    goto label_0x099cac;

label_0x099b4c: ;
    if (r8 == styleMountedNativeSkylightView) goto label_0x099c4c;
    r34 = DYMsg(r8, @selector(bounds));
    if (d2 < 100) goto label_0x099b78;
    r35 = DYMsg(r8, @selector(bounds));
    if (d3 <= 0.0) goto label_0x099b78;
    r36 = DYMsg(r8, @selector(bounds));
    if (d3 <= d12) goto label_0x099c28;
    r37 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r8, r37);
    if ((r38 & 1)) goto label_0x099c4c;
    r39 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r8, r39);
    if ((r40 & 1)) goto label_0x099c4c;
    r41 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r8, r41);
    if ((r42 & 1)) goto label_0x099c4c;
    r43 = DYMsg(r8, @selector(bounds));
    if (d2 < 100) goto label_0x099c4c;
    r44 = DYMsg(r8, @selector(bounds));
    if (d3 < 40) goto label_0x099c4c;
    r45 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r46 = DYMsg(r8, @selector(setBackgroundColor:), r45);
    r47 = DYMsg(r8, @selector(setOpaque:), 0);
    r48 = DYMsg(r8, @selector(superview));
    if (r48 != styleMountedNativeSkylightView) goto label_0x099c48;
    r49 = DYMsg(styleMountedNativeSkylightView, @selector(bounds));
    if (d2 <= 60) goto label_0x099c48;
    r50 = DYMsg(r8, @selector(frame));
    r51 = DYMsg(styleMountedNativeSkylightView, @selector(bounds));
    if (d8 <= (d2 + d11)) goto label_0x099c4c;
    r52 = DYMsg(styleMountedNativeSkylightView, @selector(bounds));
    r53 = DYMsg(r8, @selector(setFrame:), CGRectMake(60, d1, d2, d3));
    goto label_0x099c4c;
    r54 = DYMsg(r8, @selector(isHidden));
    if ((r54 & 1)) goto label_0x099cb0;
    r55 = DYCallSDK(objc_setAssociatedObject, r8, 0x88b972, kCFBooleanTrue, 1);
    r56 = DYMsg(r8, @selector(setHidden:), 1);
    goto label_0x099cb0;
    r57 = DYMsg(r8, @selector(subviews));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (!r58) goto label_0x099ca8;

label_0x099c78: ;
    if ((*DYVal(v8)) == ((*DYVal(0x404e000000000000)))) goto label_0x099c88;
    r59 = DYCallSDK(objc_enumerationMutation, r57);
    r60 = DYMsg(r6, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r58) goto label_0x099c7c;
    r61 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (r61) goto label_0x099c78;

label_0x099ca8: ;

label_0x099cac: ;
    goto label_0x0999b4;
    if (stack_chk_guard != v8) goto label_0x099cd4;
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
    r1 = DYMsg(self, @selector(nativeSkylightView));
    r2 = DYMsg(self, @selector(overlayView));
    r3 = DYMsg(r2, @selector(dailyCard));
    if (!r1) goto label_0x09a1ac;
    if (!r3) goto label_0x09a1ac;
    r4 = DYMsg(self, @selector(wantNativeSkylightHosted));
    if (!r4) goto label_0x09a1ac;
    r5 = DYMsg(self, @selector(nativeSkylightRestoring));
    if ((r5 & 1)) goto label_0x09a1ac;
    r6 = DYMsg(r3, @selector(nativeHostView));
    r7 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r7) goto label_0x099d98;
    r8 = DYMsg(r1, @selector(superview));
    if (r8 == r6) goto label_0x099d88;
    goto label_0x099d98;

label_0x099d88: ;
    r9 = DYMsg(self, @selector(isNativeSkylightScrolling));
    if ((r9 & 1)) goto label_0x09a1a8;
    r10 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r10) goto label_0x099dc0;
    r11 = DYMsg(r1, @selector(superview));
    if (r11 == r6) goto label_0x09a0f0;
    r12 = DYMsg(self, @selector(nativeSkylightMounted));
    if ((r12 & 1)) goto label_0x09a07c;
    r13 = DYMsg(r1, @selector(bounds));
    if (d3 < 88) goto label_0x099df4;
    if (d3 > 164) goto label_0x099df4;
    r14 = DYMsg(self, @selector(setNativeSkylightNaturalHeight:), v2);
    r15 = DYMsg(r1, @selector(frame));
    r16 = DYMsg(self, @selector(setNativeSkylightOrigFrame:), v2);
    r17 = DYMsg(r1, @selector(translatesAutoresizingMaskIntoConstraints));
    r18 = DYMsg(self, @selector(setNativeSkylightOrigTranslatesMask:), r17);
    r19 = DYMsg(r1, @selector(autoresizingMask));
    r20 = DYMsg(self, @selector(setNativeSkylightOrigAutoresizing:), r19);
    r21 = DYMsg(r1, @selector(backgroundColor));
    r22 = DYMsg(self, @selector(setNativeSkylightOrigBgColor:), r21);
    r23 = DYMsg(self, @selector(chatListVC));
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r23, @[@"tableView"]);
    r25 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, r23, @[@"tableView"]);
    if (!((d3 != 164) ? DYVal(r24 ) : DYVal(0))) goto label_0x099ea8;
    r27 = DYMsg(r24, @selector(tableHeaderView));
    goto label_0x099eac;

label_0x099ea8: ;

label_0x099eac: ;
    r28 = DYMsg(self, @selector(setNativeSkylightWasTableHeader:), v2);
    if (!((d3 != 164) ? DYVal(r24 ) : DYVal(0))) goto label_0x099ec0;

label_0x099ec0: ;
    r29 = DYMsg(self, @selector(nativeSkylightWasTableHeader));
    if (!r29) goto label_0x099f38;
    r30 = DYMsg(self, @selector(setNativeSkylightOrigTable:), ((d3 != 164) ? DYVal(r24 ) : DYVal(0)));
    r31 = DYMsg(self, @selector(setNativeSkylightOrigSuperview:), 0);
    r32 = DYMsg(r1, @selector(bounds));
    r33 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r34 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r35 = DYMsg(r33, @selector(setBackgroundColor:), r34);
    r36 = DYMsg(r33, @selector(setUserInteractionEnabled:), 0);
    r37 = DYMsg(self, @selector(setNativeSkylightHeaderPlaceholder:), r33);
    r38 = DYMsg(((d3 != 164) ? DYVal(r24 ) : DYVal(0)), @selector(setTableHeaderView:), r33);
    goto label_0x099f64;

label_0x099f38: ;
    r39 = DYMsg(r1, @selector(superview));
    r40 = DYMsg(self, @selector(setNativeSkylightOrigSuperview:), r39);
    r41 = DYMsg(self, @selector(setNativeSkylightOrigTable:), 0);
    r42 = DYMsg(self, @selector(setNativeSkylightHeaderPlaceholder:), 0);

label_0x099f64: ;
    r43 = DYMsg(self, @selector(nativeSkylightPausedConstraints));
    r44 = DYMsg(r43, @selector(removeAllObjects));
    r45 = DYMsg(r1, @selector(constraints));
    r46 = DYMsg(r45, @selector(copy));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r47) goto label_0x09a070;

label_0x099fb0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x099fc0;
    r48 = DYCallSDK(objc_enumerationMutation, r46);

label_0x099fc0: ;
    r49 = DYMsg(v8[0], @selector(isActive));
    if (!r49) goto label_0x09a058;
    r50 = DYMsg(v8[0], @selector(firstItem));
    if (r50 != r1) goto label_0x09a054;
    r51 = DYMsg(v8[0], @selector(secondItem));
    if (!r51) goto label_0x09a00c;
    goto label_0x09a054;
    r52 = DYMsg(v8[0], @selector(firstAttribute));
    if (r52 != 7) goto label_0x09a020;
    goto label_0x09a034;
    r53 = DYMsg(v8[0], @selector(firstAttribute));
    if (!((r53 == 8) & 1)) goto label_0x09a058;
    r54 = DYMsg(v8[0], @selector(setActive:), 0);
    r55 = DYMsg(self, @selector(nativeSkylightPausedConstraints));
    r56 = DYMsg(r55, @selector(addObject:), v8[0]);
    if ((0 + 1) < r47) goto label_0x099fb4;
    r57 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r57) goto label_0x099fb0;
    r58 = DYMsg(r1, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 1);
    r59 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r60 = DYMsg(r1, @selector(superview));
    if (((r60 == r6) & 1)) goto label_0x09a0b4;
    r61 = DYMsg(r6, @selector(addSubview:), r1);
    r62 = DYMsg(r3, @selector(setHostedNativeView:), r1);
    r63 = DYMsg(self, @selector(nativeSkylightNaturalHeight));
    r64 = DYMsg(r3, @selector(setNativeContentHeight:), r1);
    r65 = DYMsg(self, @selector(setNativeSkylightMounted:), 1);
    r66 = DYMsg(self, @selector(overlayView));
    r67 = DYMsg(r66, @selector(relayoutHeaderAnimated:), 0);
    r68 = DYMsg(r1, @selector(setHidden:), 0);
    r69 = DYMsg(r1, @selector(setAlpha:), 1);
    r70 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r71 = DYMsg(r6, @selector(bounds));
    if (d2 <= 40) goto label_0x09a13c;
    r72 = DYMsg(r6, @selector(bounds));
    if (d3 <= 40) goto label_0x09a13c;
    r73 = DYMsg(r1, @selector(frame));
    r74 = DYMsg(r6, @selector(bounds));
    r75 = DYCallSDK(CGRectEqualToRect, r74, 1, &local_0x60);
    if ((r75 & 1)) goto label_0x09a13c;
    r76 = DYMsg(r6, @selector(bounds));
    r77 = DYMsg(r1, @selector(setFrame:), CGRectMake(40, d1, d2, d3));
    r78 = DYMsg(r1, @selector(setNeedsLayout));
    r79 = DYMsg(r1, @selector(layoutIfNeeded));
    r80 = DYMsg(self, @selector(styleMountedNativeSkylightView:), r1);
    r81 = DYMsg(self, @selector(nativeSkylightItemCount));
    r82 = DYMsg(r3, @selector(updateHostedStateWithItemCount:hasNativeView:), r81, 1);
    if (r81 > 8) goto label_0x09a1a8;
    r83 = DYCallSDK(CACurrentMediaTime, r82, r81, 1);
    r84 = DYCallSDK(NSSelectorFromString, @"refreshWithIgnoreFrequency:", r81, 1);
    r85 = DYMsg(self, @selector(lastNativeSkylightRefreshReq));
    if ((d8 - 40) <= 5) goto label_0x09a1a8;
    r86 = DYCallSDK(objc_opt_respondsToSelector, r1, r84, r81, 1);
    if (!(r86 & 1)) goto label_0x09a1a8;
    r87 = DYMsg(self, @selector(setLastNativeSkylightRefreshReq:), r81);
    r88 = DYMsg(self, @selector(setNativeSkylightAllowRefresh:), 1);
    r89 = DYMsg(r1, r84, 1);
    r90 = DYMsg(self, @selector(setNativeSkylightAllowRefresh:), 0);
    if (stack_chk_guard != 0x4044000000000000) goto label_0x09a1c4;
    return;

label_0x09a1c4: ;
    if (w1 != 1) goto label_0x09a1dc;
    r91 = DYCallSDK(objc_begin_catch);
    r92 = DYCallSDK(objc_end_catch, r91);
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
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x09a50c;
    r2 = DYMsg(self, @selector(nativeSkylightRestoring));
    if ((r2 & 1)) goto label_0x09a50c;
    r3 = DYMsg(self, @selector(setNativeSkylightRestoring:), 1);
    r4 = DYMsg(self, @selector(nativeSkylightView));
    r5 = DYMsg(self, @selector(overlayView));
    r6 = DYMsg(r5, @selector(dailyCard));
    if (!r6) goto label_0x09a2b4;
    r7 = DYMsg(self, @selector(overlayView));
    r8 = DYMsg(r7, @selector(dailyCard));
    r9 = DYMsg(r8, @selector(setHostedNativeView:), 0);
    r10 = DYMsg(self, @selector(overlayView));
    r11 = DYMsg(r10, @selector(dailyCard));
    r12 = DYMsg(r11, @selector(updateHostedStateWithItemCount:hasNativeView:), 0, 0);
    r13 = DYMsg(self, @selector(setNativeSkylightMounted:), 0);
    if (!r4) goto label_0x09a4f0;
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r4);
    r15 = DYMsg(r14, @selector(count));
    if (!r15) goto label_0x09a3b0;
    r16 = DYMsg(r14, @selector(firstObject));
    r17 = DYMsg(r14, @selector(removeObjectAtIndex:), 0);
    r18 = DYCallSDK(objc_getAssociatedObject, r16, 0x88b972, 0, 0);
    r19 = DYMsg(r18, @selector(boolValue));
    if (!r19) goto label_0x09a32c;
    r20 = DYMsg(r16, @selector(setHidden:), 0);
    r21 = DYCallSDK(objc_setAssociatedObject, r16, 0x88b972, 0, 1);

label_0x09a32c: ;
    r22 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r16, r22);
    if (!(r23 & 1)) goto label_0x09a34c;
    r24 = DYMsg(self, @selector(styleHostedSkylightCell:force:), r16, 1);
    goto label_0x09a3a8;
    r25 = DYMsg(r16, @selector(subviews));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r26) goto label_0x09a3a4;

label_0x09a374: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09a384;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = DYMsg(r14, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r26) goto label_0x09a378;
    r29 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r29) goto label_0x09a374;
    goto label_0x09a2e4;

label_0x09a3b0: ;
    r30 = DYMsg(self, @selector(nativeSkylightOrigBgColor));
    r31 = DYMsg(r4, @selector(setBackgroundColor:), r30);
    r32 = DYMsg(self, @selector(nativeSkylightOrigTranslatesMask));
    r33 = DYMsg(r4, @selector(setTranslatesAutoresizingMaskIntoConstraints:), r32);
    r34 = DYMsg(self, @selector(nativeSkylightOrigAutoresizing));
    r35 = DYMsg(r4, @selector(setAutoresizingMask:), r34);
    r36 = DYMsg(self, @selector(nativeSkylightPausedConstraints));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r37) goto label_0x09a434;

label_0x09a408: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09a418;
    r38 = DYCallSDK(objc_enumerationMutation, r36);
    r39 = DYMsg((*DYVal(v8))[0], @selector(setActive:), 1);
    if ((0 + 1) < r37) goto label_0x09a40c;
    r40 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r40) goto label_0x09a408;
    r41 = DYMsg(self, @selector(nativeSkylightPausedConstraints));
    r42 = DYMsg(r41, @selector(removeAllObjects));
    r43 = DYMsg(self, @selector(nativeSkylightWasTableHeader));
    if (!r43) goto label_0x09a4a0;
    r44 = DYMsg(self, @selector(nativeSkylightOrigTable));
    if (!r44) goto label_0x09a4a0;
    r45 = DYMsg(self, @selector(nativeSkylightOrigFrame));
    r46 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r47 = DYMsg(self, @selector(nativeSkylightOrigTable));
    r48 = DYMsg(r47, @selector(setTableHeaderView:), r4);
    goto label_0x09a4e8;

label_0x09a4a0: ;
    r49 = DYMsg(self, @selector(nativeSkylightOrigSuperview));
    if (!r49) goto label_0x09a4e4;
    r50 = DYMsg(self, @selector(nativeSkylightOrigSuperview));
    r51 = DYMsg(r50, @selector(addSubview:), r4);
    r52 = DYMsg(self, @selector(nativeSkylightOrigFrame));
    r53 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x09a4e8;
    r54 = DYMsg(r4, @selector(removeFromSuperview));
    r55 = DYMsg(r4, @selector(setNeedsLayout));
    r56 = DYMsg(self, @selector(setNativeSkylightWasTableHeader:), 0);
    r57 = DYMsg(self, @selector(setNativeSkylightHeaderPlaceholder:), 0);
    r58 = DYMsg(self, @selector(setNativeSkylightRestoring:), 0);
    if (stack_chk_guard != v8) goto label_0x09a51c;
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
    r1 = DYMsg(self, @selector(wantNativeSkylightHosted));
    if (!r1) goto label_0x09a568;
    r2 = DYMsg(self, @selector(nativeSkylightView));
    if (r2) goto label_0x09a558;
    r3 = DYMsg(self, @selector(scanForNativeSkylightView));

label_0x09a558: ;
    DYMsg(self, @selector(mountNativeSkylightViewIfNeeded));
    return;

label_0x09a568: ;
    DYMsg(self, @selector(unmountNativeSkylightViewAndRestore));
    return;
}

// [0x09a578..0x09a674]
- (void)handleNativeSkylightView:(id)handleNativeSkylightView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!handleNativeSkylightView) goto label_0x09a668;
    r1 = DYMsg(self, @selector(nativeSkylightView));
    if (!r1) goto label_0x09a5e4;
    r2 = DYMsg(self, @selector(nativeSkylightView));
    if (r2 == handleNativeSkylightView) goto label_0x09a5dc;
    r3 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r3) goto label_0x09a5e4;
    r4 = DYMsg(self, @selector(unmountNativeSkylightViewAndRestore));
    goto label_0x09a5e4;

label_0x09a5e4: ;
    r5 = DYMsg(self, @selector(nativeSkylightView));
    if (r5 == handleNativeSkylightView) goto label_0x09a620;
    r6 = DYMsg(self, @selector(dailySnapshotGeneration));
    r7 = DYMsg(self, @selector(setDailySnapshotGeneration:), (r6 + 1));
    r8 = DYMsg(self, @selector(setNativeSkylightCollectionView:), 0);
    r9 = DYMsg(self, @selector(resetDailyRecovery));
    r10 = DYMsg(self, @selector(setNativeSkylightView:), handleNativeSkylightView);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), handleNativeSkylightView, @[@"skylightInterface"]);
    if (!r11) goto label_0x09a654;
    r12 = DYMsg(self, @selector(setSkylightViewComponent:), r11);

label_0x09a654: ;
    r13 = DYMsg(self, @selector(scheduleSyncSkylight));
    r14 = DYMsg(self, @selector(syncNativeSkylightMountState));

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
    r1 = DYMsg(self, @selector(nativeSkylightView));
    if (nativeSkylightViewDidMoveToSuperview == r1) goto label_0x09a6b0;
    goto label_0x09a77c;
    r2 = DYMsg(self, @selector(nativeSkylightRestoring));
    if ((r2 & 1)) goto label_0x09a77c;
    r3 = DYMsg(self, @selector(wantNativeSkylightHosted));
    if (!r3) goto label_0x09a77c;
    r4 = DYMsg(self, @selector(overlayView));
    r5 = DYMsg(r4, @selector(dailyCard));
    if (!r5) goto label_0x09a6a8;
    r6 = DYMsg(nativeSkylightViewDidMoveToSuperview, @selector(superview));
    r7 = DYMsg(self, @selector(overlayView));
    r8 = DYMsg(r7, @selector(dailyCard));
    r9 = DYMsg(r8, @selector(nativeHostView));
    if (r6 == r9) goto label_0x09a77c;
    r10 = DYMsg(self, @selector(setNativeSkylightMounted:), 0);
    *&local_0x28 = /* weak */ self;
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 0);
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
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x09a7c8;
    r2 = DYMsg(self, @selector(nativeSkylightView));
    if (adjustedFrameForNativeSkylightView == r2) goto label_0x09a7d8;
    return CGRectMake(adjustedFrameForNativeSkylightView, proposed, d2, d3);
    r3 = DYMsg(self, @selector(nativeSkylightRestoring));
    if ((r3 & 1)) goto label_0x09a7c8;
    r4 = DYMsg(self, @selector(overlayView));
    r5 = DYMsg(r4, @selector(dailyCard));
    r6 = DYMsg(r5, @selector(nativeHostView));
    if (!r6) goto label_0x09a7c4;
    r7 = DYMsg(adjustedFrameForNativeSkylightView, @selector(superview));
    if (r7 != r6) goto label_0x09a86c;
    r8 = DYMsg(r6, @selector(bounds));
    if (d2 <= 40) goto label_0x09a86c;
    r9 = DYMsg(r6, @selector(bounds));
    if (d12 <= 40) goto label_0x09a7c4;
    r10 = DYMsg(r6, @selector(bounds));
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
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x09a8bc;
    r2 = DYMsg(self, @selector(nativeSkylightView));
    if (shouldKeepNativeSkylightVisible != r2) goto label_0x09a8b0;
    r3 = DYMsg(self, @selector(nativeSkylightRestoring));
    if (!(r3 & 1)) goto label_0x09a8d0;

label_0x09a8b0: ;
    goto label_0x09a8c0;

label_0x09a8bc: ;
    return 0;

label_0x09a8d0: ;
    r4 = DYMsg(0, @selector(wantNativeSkylightHosted));
    goto label_0x09a8b4;

label_0x09a8b4: ;
label_0x09a8c0: ;
    return (BOOL)DYVal();
}

// [0x09a8e0..0x09aa28]
- (void)layoutMountedNativeSkylightView:(id)layoutMountedNativeSkylightView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(self, @selector(nativeSkylightMounted));
    if (!r1) goto label_0x09a940;
    r2 = DYMsg(self, @selector(nativeSkylightView));
    if (layoutMountedNativeSkylightView == r2) goto label_0x09a920;
    goto label_0x09a940;
    r3 = DYMsg(self, @selector(nativeSkylightRestoring));
    if ((r3 & 1)) goto label_0x09a940;
    r4 = DYMsg(self, @selector(enforceMountedSkylightCollectionViewBounds:), layoutMountedNativeSkylightView);
    r5 = DYMsg(self, @selector(isNativeSkylightScrolling));
    if (!(r5 & 1)) goto label_0x09a94c;

label_0x09a940: ;
    return;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(self, @selector(overlayView));
    r8 = DYMsg(r7, @selector(traitCollection));
    r9 = DYMsg(r6, @selector(isDarkActiveForTraitCollection:), r8);
    r10 = DYMsg(layoutMountedNativeSkylightView, @selector(bounds));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d_%.0f_%.0.0f");
    r12 = DYMsg(self, @selector(lastSkylightStyleStamp));
    r13 = DYMsg(r11, @selector(isEqualToString:), r12);
    if ((r13 & 1)) goto label_0x09a9e8;
    r14 = DYMsg(self, @selector(setLastSkylightStyleStamp:), r11);
    r15 = DYMsg(self, @selector(styleMountedNativeSkylightView:), layoutMountedNativeSkylightView);

label_0x09a9e8: ;
    r16 = DYMsg(self, @selector(nativeSkylightItemCount));
    r17 = DYMsg(self, @selector(overlayView));
    r18 = DYMsg(r17, @selector(dailyCard));
    r19 = DYMsg(r18, @selector(updateHostedStateWithItemCount:hasNativeView:), r16, 1);
    goto label_0x09a918;

label_0x09a918: ;
label_0x09a920: ;
label_0x09a94c: ;
    return;
}

// [0x09aa28..0x09aa2c]
- (void)overlayDidUpdateDailyCardVisibility {
    DYMsg(self, @selector(syncNativeSkylightMountState));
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
    r1 = DYMsg(self, @selector(nativeSkylightView));
    r2 = DYMsg(self, @selector(nativeSkylightCollectionView));
    if (!r2) goto label_0x09aa90;
    if (!r1) goto label_0x09aa90;
    r3 = DYMsg(r2, @selector(isDescendantOfView:), r1);
    if (!r3) goto label_0x09aa94;
    goto label_0x09aef8;

label_0x09aa90: ;
    if (!r1) goto label_0x09ab0c;

label_0x09aa94: ;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r1);
    r5 = DYMsg(r4, @selector(count));
    if (0 >= r5) goto label_0x09ab04;
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, 0);
    if ((r8 & 1)) goto label_0x09ac3c;
    r9 = DYMsg(r6, @selector(subviews));
    r10 = DYMsg(r4, @selector(addObjectsFromArray:), r9);
    goto label_0x09aab0;

label_0x09ab0c: ;
    r11 = DYMsg(self, @selector(skylightViewComponent));
    if (!r11) goto label_0x09ac64;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"collectionView"]);
    r13 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, r11, @[@"collectionView"]);
    if ((r14 & 1)) goto label_0x09aef0;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r11, @[@"view", @"skylightView", @"containerView"]);
    r16 = DYMsg(objc_getClass("UIView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, r11, @[@"view", @"skylightView", @"containerView"]);
    if (!(r17 & 1)) goto label_0x09ac68;
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r15);
    r19 = DYMsg(r18, @selector(count));
    if (!r19) goto label_0x09ac70;
    r20 = DYMsg(r18, @selector(firstObject));
    r21 = DYMsg(r18, @selector(removeObjectAtIndex:), 0);
    r22 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r20, r22, 0, @[@"view", @"skylightView", @"containerView"]);
    if ((r23 & 1)) goto label_0x09ac70;
    r24 = DYMsg(r20, @selector(subviews));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r25) goto label_0x09ac30;

label_0x09abfc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09ac0c;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x09ac0c: ;
    r27 = DYMsg(r18, @selector(addObject:), v8[0]);
    if ((0 + 1) < r25) goto label_0x09ac00;
    r28 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r28) goto label_0x09abfc;
    goto label_0x09aba4;
    r29 = DYMsg(self, @selector(setNativeSkylightCollectionView:), (0 + 1));
    r30 = DYMsg(self, @selector(nativeSkylightCollectionView));
    goto label_0x09aef8;

label_0x09ac64: ;
    goto label_0x09ac88;

label_0x09ac68: ;
    goto label_0x09ac78;
    if (!1) goto label_0x09aef0;

label_0x09ac88: ;
    r31 = DYMsg(self, @selector(chatListVC));
    r32 = DYMsg(r31, @selector(view));
    if (!r32) goto label_0x09acbc;
    goto label_0x09ace0;

label_0x09acbc: ;
    r33 = DYMsg(self, @selector(messageTabVC));
    r34 = DYMsg(r33, @selector(view));
    if (!r34) goto label_0x09aed4;
    r35 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r34);
    r36 = DYMsg(r35, @selector(count));
    if (!r36) goto label_0x09aecc;
    r37 = DYMsg(r35, @selector(firstObject));
    r38 = DYMsg(r35, @selector(removeObjectAtIndex:), 0);
    r39 = DYMsg(self, @selector(overlayView));
    if (r37 == r39) goto label_0x09aebc;
    r40 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r37, r40, 0);
    if (!(r41 & 1)) goto label_0x09ae58;
    r42 = DYMsg(r37, @selector(dataSource));
    if (!r42) goto label_0x09ad9c;
    r43 = DYMsg(r37, @selector(dataSource));
    r44 = DYMsg(r43, @selector(class));
    r45 = DYCallSDK(NSStringFromClass, r44, r40, 0);
    goto label_0x09ada4;

label_0x09ad9c: ;
    r46 = DYMsg(r37, @selector(delegate));
    if (!r46) goto label_0x09adf8;
    r47 = DYMsg(r37, @selector(delegate));
    r48 = DYMsg(r47, @selector(class));
    r49 = DYCallSDK(NSStringFromClass, r48);
    goto label_0x09ae00;

label_0x09adf8: ;
    r50 = DYMsg(r37, @selector(class));
    r51 = DYCallSDK(NSStringFromClass, r50);
    r52 = DYMsg(@"", @selector(containsString:), @"Skylight");
    if ((r52 & 1)) goto label_0x09ae38;
    r53 = DYMsg(@"", @selector(containsString:), @"Skylight");
    if ((r53 & 1)) goto label_0x09ae38;
    r54 = DYMsg(r51, @selector(containsString:), @"Skylight");
    if (!r54) goto label_0x09aec4;
    if (!0) goto label_0x09aedc;
    r55 = DYMsg(r37, @selector(subviews));
    r56 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r56) goto label_0x09aeb0;

label_0x09ae80: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09ae90;
    r57 = DYCallSDK(objc_enumerationMutation, r55);

label_0x09ae90: ;
    r58 = DYMsg(r35, @selector(addObject:), v8[0]);
    if ((0 + 1) < r56) goto label_0x09ae84;
    r59 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r59) goto label_0x09ae80;
    goto label_0x09ad10;

label_0x09aec4: ;
    goto label_0x09ae44;

label_0x09aecc: ;
    goto label_0x09aee0;

label_0x09aed4: ;
    goto label_0x09aee8;
    if (stack_chk_guard != v8) goto label_0x09af14;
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
    r1 = DYMsg(resolveSkylightDataSourceForCollectionView, @selector(dataSource));
    r2 = DYCallSDK(NSSelectorFromString, @"snapshot", resolveSkylightDataSourceForCollectionView);
    r3 = DYCallSDK(objc_opt_respondsToSelector, r1, r2, resolveSkylightDataSourceForCollectionView);
    if (!(r3 & 1)) goto label_0x09af6c;
    r4 = DYMsg(resolveSkylightDataSourceForCollectionView, @selector(dataSource));
    goto label_0x09b04c;

label_0x09af6c: ;
    r5 = DYMsg(self, @selector(nativeSkylightView));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"skylightInterface"]);
    if (!r6) goto label_0x09afb4;
    goto label_0x09afc8;

label_0x09afb4: ;
    r7 = DYMsg(self, @selector(skylightViewComponent));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"collectionView"]);
    if (!resolveSkylightDataSourceForCollectionView) goto label_0x09b020;
    if (!r8) goto label_0x09b020;
    if (resolveSkylightDataSourceForCollectionView == r8) goto label_0x09b020;

label_0x09b008: ;
    r9 = DYMsg(resolveSkylightDataSourceForCollectionView, @selector(dataSource));
    goto label_0x09b044;

label_0x09b020: ;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"dataSource"]);
    if (!r10) goto label_0x09b05c;
    return r10;

label_0x09b05c: ;
    if (resolveSkylightDataSourceForCollectionView) goto label_0x09b000;
    r11 = DYMsg(resolveSkylightDataSourceForCollectionView, @selector(resolveSkylightCollectionView));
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
    r1 = DYMsg(self, @selector(skylightViewComponent));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"momentInterface"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"momentController"]);
    if (!r3) goto label_0x09b0f4;
    goto label_0x09b128;

label_0x09b0f4: ;
    r4 = DYMsg(r3, @selector(skylightMomentComponent));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"momentController"]);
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
    r1 = DYMsg(readStoryStateForItem, @selector(setHasStory:), 0);
    r2 = DYMsg(readStoryStateForItem, @selector(setStoryUnread:), 0);
    r3 = DYMsg(readStoryStateForItem, @selector(setStoryExpiresAt:), 0);
    r4 = DYMsg(readStoryStateForItem, @selector(setStoryID:), 0);
    r5 = DYMsg(readStoryStateForItem, @selector(nativeModel));
    r6 = DYMsg(readStoryStateForItem, @selector(isSystemShortcut));
    if ((r6 & 1)) goto label_0x09b7a0;
    if (!r5) goto label_0x09b7a0;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"momentColorRingInfo"]);
    r8 = hook_or_fn_0x0a48b4(r7, readStoryStateForItem, r5, @[@"momentColorRingInfo"]);
    if ((r8 & 1)) goto label_0x09b1d8;

label_0x09b1d8: ;
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"friendInfoModel"]);
    r10 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r11 = DYMsg(r10, @selector(timeIntervalSince1970));
    r12 = hook_or_fn_0x0a4ce4(r5, @[@"storyExpireTime", @"momentExpireTime"], r5, @[@"friendInfoModel"]);
    r13 = hook_or_fn_0x0a4bb0(r5, @[@"isStoryExpired", @"isMomentExpired"], r5, @[@"friendInfoModel"]);
    r14 = DYMsg(r13, @selector(boolValue));
    if (!(r14 & 1)) goto label_0x09b250;
    goto label_0x09b794;
    if (d9 <= 0.0) goto label_0x09b798;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"storyCoverInfos"]);
    r16 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, r5, @[@"storyCoverInfos"]);
    if (!(r17 & 1)) goto label_0x09b4c0;
    r18 = DYMsg(r15, @selector(count));
    if (!r18) goto label_0x09b4c0;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (!r19) goto label_0x09b56c;

label_0x09b2dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09b2ec;
    r20 = DYCallSDK(objc_enumerationMutation, r15);

label_0x09b2ec: ;
    r21 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r21) goto label_0x09b47c;
    r22 = hook_or_fn_0x0a4bb0(v8[0], @[@"isExpired", @"expired"]);
    r23 = DYMsg(r22, @selector(boolValue));
    if ((r23 & 1)) goto label_0x09b480;
    r24 = hook_or_fn_0x0a4708(v8[0], @[@"authorUID", @"authorUid", @"author_id", @"uid"]);
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x09b3a0;
    r26 = DYMsg(r23, @selector(uid));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x09b39c;
    r28 = DYMsg(r23, @selector(uid));
    r29 = DYMsg(r24, @selector(isEqualToString:), r28);
    if (r29) goto label_0x09b3a0;
    goto label_0x09b450;

label_0x09b3a0: ;
    r30 = hook_or_fn_0x0a4ce4(v8[0], @[@"expireTime", @"expireAt", @"expirationTime", @"expireTimestamp"]);
    if (d0 <= 0.0) goto label_0x09b450;
    r31 = hook_or_fn_0x0a4bb0(v8[0], @[@"isRead", @"hasRead", @"isViewed"]);
    r32 = hook_or_fn_0x0a4814(v8[0], @[@"isRead", @"hasRead", @"isViewed"]);
    if (v8) goto label_0x09b408;

label_0x09b408: ;
    r33 = DYMsg(r31, @selector(isEqual:), kCFBooleanFalse);
    if ((r33 & 1)) goto label_0x09b440;
    r34 = hook_or_fn_0x0a4bb0(v8[0], @[@"isUnread"], kCFBooleanFalse);
    r35 = DYMsg(r34, @selector(boolValue));
    if (!r35) goto label_0x09b464;

label_0x09b440: ;
    if (!v8) goto label_0x09b458;
    goto label_0x09b464;

label_0x09b450: ;
    goto label_0x09b474;

label_0x09b464: ;

label_0x09b474: ;
    if ((0 + 1) < r19) goto label_0x09b2e0;
    r36 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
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
    r40 = DYMsg(@[@"isExpired", @"expired"], @selector(nativeCellVM));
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
    r46 = DYMsg(self, @selector(dailyMomentController));
    r47 = hook_or_fn_0x0a4a1c(r46, 0);
    r48 = hook_or_fn_0x0a4bb0(0, @[@"hasColorRing", @"canShowColorRing", @"canEnterOthersMomentFeed"]);
    r49 = DYMsg(r48, @selector(boolValue));
    if (!(r49 & 1)) goto label_0x09b6b0;
    goto label_0x09b6e0;

label_0x09b6b0: ;
    r50 = hook_or_fn_0x0a4bb0(r5, @[@"showStoryRing", @"hasRing"]);
    r51 = DYMsg(r50, @selector(boolValue));
    if ((0 & 1)) goto label_0x09b710;
    if (!r41) goto label_0x09b704;
    r52 = DYMsg(r41, @selector(boolValue));
    if ((r52 & 1)) goto label_0x09b710;
    goto label_0x09b778;

label_0x09b704: ;
    if ((r51 & 1)) goto label_0x09b710;
    r53 = DYMsg(r44, @selector(boolValue));
    if (!r53) goto label_0x09b778;
    r54 = DYMsg(@[@"isExpired", @"expired"], @selector(setHasStory:), 1);
    if (0) goto label_0x09b728;
    if (!0) goto label_0x09b7c8;

label_0x09b728: ;
    r55 = DYMsg(@[@"isExpired", @"expired"], @selector(setStoryID:), 0);
    if (!0) goto label_0x09b73c;

label_0x09b73c: ;
    if (!r44) goto label_0x09b748;
    r56 = DYMsg(r44, @selector(boolValue));
    goto label_0x09b760;

label_0x09b748: ;
    if (!(0 & 1)) goto label_0x09b758;
    goto label_0x09b764;
    r57 = DYMsg(r45, @selector(isEqual:), kCFBooleanFalse);

label_0x09b760: ;

label_0x09b764: ;
    r58 = DYMsg(@[@"isExpired", @"expired"], @selector(setStoryUnread:), v2);
    r59 = DYMsg(@[@"isExpired", @"expired"], @selector(setStoryExpiresAt:), v2);

label_0x09b794: ;
    if (stack_chk_guard != v8) goto label_0x09b7e4;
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
    r1 = DYMsg(self, @selector(dailyRecoveryTimer));
    if (r1) goto label_0x09b894;
    r2 = DYMsg(self, @selector(dailyRecoveryAttempt));
    if (r2 <= 3) goto label_0x09b824;
    goto label_0x09b894;

label_0x09b824: ;
    r3 = DYMsg(self, @selector(overlayView));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x09b8a0;
    r5 = DYMsg(self, @selector(dailyRecoveryAttempt));
    r6 = DYMsg(self, @selector(setDailyRecoveryAttempt:), (r5 + 1));
    r7 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, __global_block_0x0a62ac, v4);
    r8 = DYMsg(self, @selector(setDailyRecoveryTimer:), r7);

label_0x09b894: ;
    return;

label_0x09b8a0: ;
    return;
}

// [0x09b8a8..0x09b8ec]
- (void)resetDailyRecovery {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(dailyRecoveryTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setDailyRecoveryTimer:), 0);
    r4 = DYMsg(self, @selector(setDailyRecoveryAttempt:), 0);
    DYMsg(self, @selector(setPendingDailyOwners:), 0);
    return;
}

// [0x09b8ec..0x09b8f4]
- (BOOL)syncSkylightFromComponent:(id)syncSkylightFromComponent {
    return DYMsg(self, @selector(syncSkylightFromComponent:currentItems:), syncSkylightFromComponent, 0);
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
    r1 = DYMsg(self, @selector(overlayView));
    if (!r1) goto label_0x09ed80;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(enabled));
    if (!r3) goto label_0x09b9f0;
    r4 = hook_or_fn_0x0a43ec(r1, v30, syncSkylightFromComponent, currentItems);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x09ba00;
    r6 = DYMsg(self, @selector(activeLoginUID));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x09b9f8;
    r8 = DYMsg(self, @selector(activeLoginUID));
    r9 = DYMsg(r4, @selector(isEqualToString:), r8);
    if ((r9 & 1)) goto label_0x09ba00;
    r10 = DYMsg(self, @selector(chatListVC));
    if (!r10) goto label_0x09ed78;
    r11 = DYMsg(self, @selector(chatListVC));
    r12 = DYMsg(self, @selector(scheduleSyncChatListFromVC:), r11);
    goto label_0x09ed78;

label_0x09b9f0: ;
    goto label_0x09ed80;
    r13 = DYMsg(r4, @selector(length));
    if (!r13) goto label_0x09ba10;
    r14 = DYMsg(self, @selector(setActiveLoginUID:), r4);

label_0x09ba10: ;
    r15 = DYMsg(self, @selector(nativeSkylightView));
    if (!r15) goto label_0x09ba2c;
    goto label_0x09ba4c;

label_0x09ba2c: ;
    r16 = DYMsg(self, @selector(skylightViewComponent));
    if (r16) goto label_0x09ba4c;
    r17 = DYMsg(self, @selector(scanForNativeSkylightView));

label_0x09ba4c: ;
    r18 = DYMsg(self, @selector(resolveSkylightCollectionView));
    r19 = DYMsg(self, @selector(resolveSkylightDataSourceForCollectionView:), r18);
    r20 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r19, @[@"snapshot"]);
    r22 = hook_or_fn_0x0a5ec0(r21, @"sectionIdentifiers", r19, @[@"snapshot"]);
    r23 = hook_or_fn_0x0a5ec0(r21, @"itemIdentifiers", r19, @[@"snapshot"]);
    r24 = DYCallSDK(NSSelectorFromString, @"itemIdentifiersInSectionWithIdentifier:", @"itemIdentifiers", r19, @[@"snapshot"]);
    r25 = DYCallSDK(NSSelectorFromString, @"indexPathForItemIdentifier:", @"itemIdentifiers", r19, @[@"snapshot"]);
    r26 = DYCallSDK(NSSelectorFromString, @"itemIdentifierForIndexPath:", @"itemIdentifiers", r19, @[@"snapshot"]);
    if (!r22) goto label_0x09bb38;
    r27 = DYMsg(r22, @selector(count));
    if (!r27) goto label_0x09bb40;
    r28 = DYCallSDK(objc_opt_respondsToSelector, r21, r24, r19, @[@"snapshot"]);
    goto label_0x09bb48;

label_0x09bb38: ;
    goto label_0x09bb48;

label_0x09bb40: ;

label_0x09bb48: ;
    r29 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r30 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r31 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r32 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r33 = DYMsg(r22, @selector(count));
    if (0 >= r33) goto label_0x09bcd4;
    r34 = DYMsg(r22, @selector(objectAtIndexedSubscript:), 0);
    r35 = DYMsg(r34, @selector(description));
    r36 = DYMsg(r35, @selector(containsString:), @"Setting");
    if (!r36) goto label_0x09bc00;
    r37 = DYMsg(r29, @selector(addIndex:), 0);

label_0x09bc00: ;
    if (!(1 & 1)) goto label_0x09bcb0;
    r38 = hook_or_fn_0x0a5f6c(r21, r24, r34);
    r39 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r38, r39, r34);
    if (!(r40 & 1)) goto label_0x09bcb8;
    r41 = DYMsg(r38, @selector(count));
    if (0 >= r41) goto label_0x09bcc0;
    r42 = DYMsg(r38, @selector(objectAtIndexedSubscript:), 0);
    r43 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r42 == r43) goto label_0x09bc9c;
    r44 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r45 = DYMsg(r30, @selector(setObject:forKeyedSubscript:), r42, r44);
    r46 = DYMsg(r31, @selector(addObject:), r42);
    goto label_0x09bca4;

label_0x09bc9c: ;
    goto label_0x09bc34;

label_0x09bcb0: ;
    goto label_0x09bcc8;

label_0x09bcb8: ;

label_0x09bcc0: ;
    goto label_0x09bbb8;

label_0x09bcd4: ;
    r47 = DYMsg(r18, @selector(visibleCells));
    r48 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x550, &local_0xdb0, 16);
    if (!r48) goto label_0x09bd6c;

label_0x09bd0c: ;

label_0x09bd10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09bd20;
    r49 = DYCallSDK(objc_enumerationMutation, r47);

label_0x09bd20: ;
    r50 = DYMsg(r18, @selector(indexPathForCell:), v8[0]);
    if (!r50) goto label_0x09bd4c;
    r51 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), v8[0], r50);
    if ((0 + 1) < r48) goto label_0x09bd10;
    r52 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x550, &local_0xdb0, 16);
    if (r52) goto label_0x09bd0c;
    r53 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r54 = DYMsg(r18, @selector(numberOfSections));

label_0x09bd9c: ;
    if (0 == r44) goto label_0x09be68;
    r55 = DYMsg(r18, @selector(numberOfItemsInSection:), 0);
    r56 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r55);
    r57 = DYMsg(r53, @selector(addObject:), r56);

label_0x09bde0: ;
    if ((*DYVal(v8)) == 0) goto label_0x09be58;
    r58 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r59 = DYMsg(r30, @selector(objectForKeyedSubscript:), r58);
    if (r59) goto label_0x09be4c;
    r60 = hook_or_fn_0x0a5f6c(r19, r26, r58, 0);
    if (!r60) goto label_0x09be48;
    r61 = DYMsg(r30, @selector(setObject:forKeyedSubscript:), r60, r58);
    r62 = DYMsg(r31, @selector(addObject:), r60);
    goto label_0x09bde0;

label_0x09be58: ;
    goto label_0x09bd9c;

label_0x09be68: ;
    r63 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r64 = DYMsg(r30, @selector(count));
    r65 = DYMsg(r23, @selector(count));
    if (r64 >= r65) goto label_0x09bf14;
    r66 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x510, &local_0xd30, 16);
    if (!r66) goto label_0x09bf10;

label_0x09bed0: ;

label_0x09bed4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09bee4;
    r67 = DYCallSDK(objc_enumerationMutation, r23);

label_0x09bee4: ;
    r68 = DYMsg(r63, @selector(addObject:), v8[0]);
    if ((0 + 1) < r66) goto label_0x09bed4;
    r69 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x510, &local_0xd30, 16);
    if (r69) goto label_0x09bed0;

label_0x09bf14: ;
    r70 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x4d0, &local_0xcb0, 16);
    if (!r70) goto label_0x09c070;

label_0x09bf58: ;

label_0x09bf5c: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x09bf70;
    r71 = DYCallSDK(objc_enumerationMutation, r20);

label_0x09bf70: ;
    r72 = DYMsg(r30, @selector(objectForKeyedSubscript:), v8[0]);
    if (r72) goto label_0x09c050;
    r73 = DYMsg(r20, @selector(objectForKeyedSubscript:), v8[0]);
    r74 = hook_or_fn_0x0a56dc(r73, v8[0]);
    if (!r74) goto label_0x09c050;
    r75 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r74, @[@"model"]);
    if (!r75) goto label_0x09bff4;
    r76 = DYMsg(r63, @selector(containsObject:), r75);
    if (!r76) goto label_0x09bff4;

label_0x09bff4: ;
    r77 = DYMsg(r31, @selector(containsObject:), r75);
    if ((r77 & 1)) goto label_0x09c048;
    if (!(1 & 1)) goto label_0x09c038;
    r78 = DYMsg(r63, @selector(containsObject:), r75);
    if ((r78 & 1)) goto label_0x09c038;
    r79 = hook_or_fn_0x0a5f6c(r78, r75);
    r80 = DYMsg(v8[0], @selector(isEqual:), r79);
    if (!r80) goto label_0x09c048;

label_0x09c038: ;
    r81 = DYMsg(r30, @selector(setObject:forKeyedSubscript:), r75, v8[0]);
    r82 = DYMsg(r31, @selector(addObject:), r75);
    if ((0 + 1) < r70) goto label_0x09bf5c;
    r83 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x4d0, &local_0xcb0, 16);
    if (r83) goto label_0x09bf58;
    r84 = hook_or_fn_0x0a5ec0(syncSkylightFromComponent, @"allCellViewModel", &local_0x4d0, &local_0xcb0);
    r85 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), syncSkylightFromComponent, @[@"cellVMDict"]);
    r86 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r85, r86, syncSkylightFromComponent, @[@"cellVMDict"]);
    if (!(r87 & 1)) goto label_0x09c0e4;
    r88 = DYMsg(r85, @selector(allValues));
    goto label_0x09c0e8;

label_0x09c0e4: ;

label_0x09c0e8: ;
    r89 = DYMsg(objc_getClass("NSMapTable"), @selector(mapTableWithKeyOptions:valueOptions:), 512, 0);
    if (!(1 & 1)) goto label_0x09c118;
    goto label_0x09c12c;

label_0x09c118: ;
    r90 = DYMsg(r84, @selector(count));

label_0x09c12c: ;
    r91 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc18, 3);
    r92 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x490, &local_0xc30, 16);
    if (!r92) goto label_0x09c5dc;

label_0x09c1b8: ;

label_0x09c1bc: ;
    if ((*DYVal(v8)) == (*DYVal(r92))) goto label_0x09c1d4;
    r93 = DYCallSDK(objc_enumerationMutation, r91);

label_0x09c1d4: ;
    r94 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x450, &local_0xb98, 16);
    if (!r94) goto label_0x09c5a4;

label_0x09c260: ;

label_0x09c264: ;
    if ((*DYVal(v8)) == (*DYVal(r18))) goto label_0x09c284;
    r95 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x09c284: ;
    r96 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r97 = DYCallSDK(objc_opt_isKindOfClass, v8[v10], r96);
    if (!(r97 & 1)) goto label_0x09c2ac;
    goto label_0x09c2d0;

label_0x09c2ac: ;
    r98 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb90, 1);

label_0x09c2d0: ;
    r99 = DYMsg(r98, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0xb10, 16);
    if (!r99) goto label_0x09c56c;

label_0x09c2fc: ;

label_0x09c300: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09c310;
    r100 = DYCallSDK(objc_enumerationMutation, r98);

label_0x09c310: ;
    r101 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r101) goto label_0x09c480;
    r102 = DYMsg(r31, @selector(containsObject:), v8[0]);
    if ((r102 & 1)) goto label_0x09c484;
    r103 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], @[@"model"]);
    if (r103 == 0) goto label_0x09c3ac;
    r104 = DYMsg(r31, @selector(containsObject:), r103);
    if (!r104) goto label_0x09c3ac;
    r105 = DYMsg(r89, @selector(objectForKey:), r103);
    if (!(r105 == 0)) goto label_0x09c480;
    r106 = DYMsg(r89, @selector(setObject:forKey:), v8[0], r103);
    goto label_0x09c480;

label_0x09c3ac: ;
    r107 = hook_or_fn_0x0a5f6c(v8[0]);
    r108 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r109 = DYCallSDK(objc_opt_isKindOfClass, r107, r108, v8[0]);
    if (!(r109 & 1)) goto label_0x09c45c;
    r110 = DYMsg(r107, @selector(length));
    if (r110 != 2) goto label_0x09c45c;
    r111 = DYMsg(r107, @selector(section));
    if (((r111 >> 63) & 1)) goto label_0x09c45c;
    r112 = DYMsg(r107, @selector(item));
    if (((r112 >> 63) & 1)) goto label_0x09c45c;
    if (!r107) goto label_0x09c460;
    r113 = DYMsg(r30, @selector(objectForKeyedSubscript:), r107);
    if (((r113 == 0) & 1)) goto label_0x09c4f4;
    if (!(r23 == 0)) goto label_0x09c47c;
    r114 = DYMsg(r30, @selector(objectForKeyedSubscript:), r107);
    r115 = hook_or_fn_0x0a58d0(r114, v8[0], (((r103 == 0) != 0) ? v8[0] : r103));
    goto label_0x09c4e4;

label_0x09c460: ;
    if (!((r23 == 0) & 1)) goto label_0x09c490;

label_0x09c468: ;
    r116 = DYMsg(r32, @selector(addObject:), v8[0]);

label_0x09c474: ;
    r117 = DYMsg(r31, @selector(addObject:), v8[0]);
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
    r118 = DYMsg(v0, @selector(count));
    r119 = DYMsg(r30, @selector(count));
    r120 = DYMsg(r32, @selector(count));

label_0x09c4e4: ;
    goto label_0x09c47c;

label_0x09c4f4: ;
    if (!(((r18 != 0) ? (r23 == 0) : (0 + 1)) & 1)) goto label_0x09c508;

label_0x09c4fc: ;
    r121 = DYMsg(r30, @selector(setObject:forKeyedSubscript:), r118, 0);
    goto label_0x09c474;
    r122 = DYMsg(0, @selector(section));
    r123 = DYMsg(r53, @selector(count));
    if (r122 >= r123) goto label_0x09c47c;
    r124 = DYMsg(0, @selector(item));
    r125 = DYMsg(0, @selector(section));
    r126 = DYMsg(r53, @selector(objectAtIndexedSubscript:), r125);
    r127 = DYMsg(r126, @selector(integerValue));
    if (!(r124 < r127)) goto label_0x09c47c;
    goto label_0x09c4fc;

label_0x09c558: ;
    r128 = DYMsg(r98, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0xb10, 16);
    if (r128) goto label_0x09c2fc;
    if ((v10 + 1) < r94) goto label_0x09c264;
    r129 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x450, &local_0xb98, 16);
    if (r129) goto label_0x09c260;
    if ((0 + 1) < r92) goto label_0x09c1bc;
    r130 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x490, &local_0xc30, 16);
    if (r130) goto label_0x09c1b8;
    goto label_0x09c5e0;

label_0x09c5dc: ;
    if ((1 & 1)) goto label_0x09c61c;
    r131 = DYMsg(r30, @selector(count));
    if (r131) goto label_0x09c61c;
    r132 = DYMsg(r32, @selector(count));
    if (!((r132 != 0) & 1)) goto label_0x09eb10;
    r133 = DYMsg(r30, @selector(count));
    r134 = DYMsg(r32, @selector(count));
    if ((0 & 1)) goto label_0x09c664;
    if (!r23) goto label_0x09c648;
    r135 = DYMsg(r23, @selector(count));
    if (r135 != (r134 + r133)) goto label_0x09c664;

label_0x09c648: ;
    goto label_0x09c66c;

label_0x09c66c: ;
    if ((r134 + r133) < v9) goto label_0x09c680;
    r136 = DYMsg(r23, @selector(count));
    if ((r134 + r133) >= r136) goto label_0x09e7d8;

label_0x09c680: ;

label_0x09c684: ;
    r137 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), (r134 + r133));
    r138 = DYMsg(r30, @selector(allKeys));
    r139 = DYMsg(r138, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r140 = DYMsg(r139, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, &local_0xa90, 16);
    if (!r140) goto label_0x09c8a4;

label_0x09c6fc: ;

label_0x09c700: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x09c714;
    r141 = DYCallSDK(objc_enumerationMutation, r139);

label_0x09c714: ;
    r142 = DYMsg(r30, @selector(objectForKeyedSubscript:), v8[0]);
    r143 = DYMsg(v8[0], @selector(section));
    r144 = DYMsg(r29, @selector(containsIndex:), r143);
    if (!r144) goto label_0x09c790;
    r145 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r142, @[@"model"]);
    r146 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), ((r145 == 0) ? DYVal(r142 ) : DYVal(r145)), @[@"vmType"], -1);
    if (!(r146 == 1)) goto label_0x09c880;

label_0x09c790: ;
    r147 = DYMsg(r89, @selector(objectForKey:), r142);
    if (!r147) goto label_0x09c7b8;
    goto label_0x09c7e8;

label_0x09c7b8: ;
    r148 = DYMsg(r20, @selector(objectForKeyedSubscript:), v8[0]);
    r149 = hook_or_fn_0x0a56dc(r148, v8[0]);
    r150 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r149, @[@"model"]);
    if (((r150 == r142) & 1)) goto label_0x09c820;

label_0x09c820: ;
    r151 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa78, &local_0xa60, 3);
    r152 = DYMsg(r137, @selector(addObject:), r151);
    if ((0 + 1) < r140) goto label_0x09c700;
    r153 = DYMsg(r139, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, &local_0xa90, 16);
    if (r153) goto label_0x09c6fc;
    r154 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x390, &local_0x9e0, 16);
    if (!r154) goto label_0x09c974;

label_0x09c8d0: ;

label_0x09c8d4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09c8e8;
    r155 = DYCallSDK(objc_enumerationMutation, r32);

label_0x09c8e8: ;
    r156 = DYMsg(r89, @selector(objectForKey:), v8[0]);
    r157 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x9d0, &local_0x9c0, 2);
    r158 = DYMsg(r137, @selector(addObject:), r157);
    if ((0 + 1) < r154) goto label_0x09c8d4;
    r159 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x390, &local_0x9e0, 16);
    if (r159) goto label_0x09c8d0;
    if (!r137) goto label_0x09e6c4;
    r160 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r161 = DYMsg(self, @selector(overlayView));
    r162 = DYMsg(r161, @selector(store));
    r163 = DYMsg(r162, @selector(dailySkylightItems));
    r164 = DYMsg(r163, @selector(countByEnumeratingWithState:objects:count:), &local_0x350, &local_0x940, 16);
    if (!r164) goto label_0x09cb00;

label_0x09ca3c: ;

label_0x09ca40: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09ca50;
    r165 = DYCallSDK(objc_enumerationMutation, r163);

label_0x09ca50: ;
    r166 = DYMsg(v8[0], @selector(identifier));
    r167 = DYMsg(r166, @selector(length));
    if (!r167) goto label_0x09ca94;
    r168 = DYMsg(v8[0], @selector(identifier));
    r169 = DYMsg(r160, @selector(setObject:forKeyedSubscript:), v8[0], r168);

label_0x09ca94: ;
    r170 = DYMsg(v8[0], @selector(isSystemShortcut));
    if ((r170 & 1)) goto label_0x09cae4;
    r171 = DYMsg(v8[0], @selector(uid));
    r172 = DYMsg(r171, @selector(length));
    if (((r172 == 0) & 1)) goto label_0x09cae4;
    r173 = DYMsg(v8[0], @selector(uid));
    r174 = DYMsg(r160, @selector(setObject:forKeyedSubscript:), v8[0], r173);
    if ((0 + 1) < r164) goto label_0x09ca40;
    r175 = DYMsg(r163, @selector(countByEnumeratingWithState:objects:count:), &local_0x350, &local_0x940, 16);
    if (r175) goto label_0x09ca3c;
    r176 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    if (r4) goto label_0x09cb38;
    r177 = DYMsg(self, @selector(activeLoginUID));

label_0x09cb38: ;
    if (!(r4 == 0)) goto label_0x09cb54;
    r178 = DYMsg(self, @selector(overlayView));
    r179 = DYMsg(r178, @selector(store));
    r180 = DYMsg(r179, @selector(allItems));
    r181 = DYMsg(r180, @selector(countByEnumeratingWithState:objects:count:), &local_0x310, &local_0x8c0, 16);
    if (!r181) goto label_0x09cc70;

label_0x09cbb0: ;

label_0x09cbb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09cbc4;
    r182 = DYCallSDK(objc_enumerationMutation, r180);

label_0x09cbc4: ;
    r183 = DYMsg(v8[0], @selector(category));
    if (r183) goto label_0x09cc54;
    r184 = DYMsg(v8[0], @selector(identifier));
    r185 = DYMsg(r184, @selector(length));
    if (((r185 == 0) & 1)) goto label_0x09cc54;
    r186 = DYMsg(v8[0], @selector(identifier));
    r187 = DYMsg(r176, @selector(setObject:forKeyedSubscript:), v8[0], r186);
    r188 = DYMsg(v8[0], @selector(identifier));
    r189 = hook_or_fn_0x0a4490(r188, v0, v8[0], r186);
    r190 = DYMsg(r189, @selector(length));
    if (!r190) goto label_0x09cc50;
    r191 = DYMsg(r176, @selector(setObject:forKeyedSubscript:), v8[0], r189);
    if ((0 + 1) < r181) goto label_0x09cbb4;
    r192 = DYMsg(r180, @selector(countByEnumeratingWithState:objects:count:), &local_0x310, &local_0x8c0, 16);
    if (r192) goto label_0x09cbb0;
    r193 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r194 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r195 = DYMsg(r137, @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x840, 16);
    if (!r195) goto label_0x09e6d0;

label_0x09cce8: ;

label_0x09ccec: ;
    if ((*DYVal(v8)) == (*DYVal(r195))) goto label_0x09cd00;
    r196 = DYCallSDK(objc_enumerationMutation, r137);

label_0x09cd00: ;
    r197 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"vm");
    r198 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ip");
    r199 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r200 = DYCallSDK(objc_opt_isKindOfClass, r198, r199, @"ip");
    if (!(r200 & 1)) goto label_0x09cd80;
    r201 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ip");
    goto label_0x09cd84;

label_0x09cd80: ;
    r202 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r197, @[@"model"]);
    r203 = DYMsg(0, @selector(length));
    if (r203 != 2) goto label_0x09cdd8;
    r204 = DYMsg(0, @selector(section));
    if (((r204 >> 63) & 1)) goto label_0x09cdd8;
    r205 = DYMsg(0, @selector(item));
    if (!((r205 >> 63) & 1)) goto label_0x09cde0;

label_0x09cde0: ;
    r206 = hook_or_fn_0x0a5a24(((r202 == 0) ? DYVal(r197 ) : DYVal(r202)));
    r207 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"profile");
    if (((r207 == 0) ? DYVal(r197 ) : DYVal(r207)) == ((r202 == 0) ? DYVal(r197 ) : DYVal(r202))) goto label_0x09ceec;
    r208 = hook_or_fn_0x0a5a24(((r207 == 0) ? DYVal(r197 ) : DYVal(r207)), @"profile");
    r209 = hook_or_fn_0x0a5b90(r206, @"profile");
    r210 = hook_or_fn_0x0a5b90(r208, @"profile");
    r211 = hook_or_fn_0x0a5b9c(r206, @"profile");
    r212 = hook_or_fn_0x0a5b9c(r208, @"profile");
    r213 = DYMsg(r209, @selector(length));
    if (!r213) goto label_0x09cea0;
    r214 = DYMsg(r210, @selector(length));
    if (!r214) goto label_0x09cea0;
    r215 = DYMsg(r209, @selector(isEqualToString:), r210);
    if (!r215) goto label_0x09ced8;
    r216 = DYMsg(r211, @selector(length));
    if (!r216) goto label_0x09ceb8;
    r217 = DYMsg(r212, @selector(length));
    if (!r217) goto label_0x09ceb8;
    r218 = DYMsg(r211, @selector(isEqualToString:), r212);
    if (!r218) goto label_0x09ced8;

label_0x09ceb8: ;
    r219 = DYMsg(r206, @selector(arrayByAddingObjectsFromArray:), r208);

label_0x09ceec: ;
    r220 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 0);
    r221 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r220 == r221) goto label_0x09cf40;
    r222 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x09cf44;

label_0x09cf40: ;
    if (0) goto label_0x09cfbc;
    r223 = DYMsg(r219, @selector(count));
    if (r223 < 5) goto label_0x09cfb8;
    r224 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 4);
    r225 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r224 == r225) & 1)) goto label_0x09cfb8;
    r226 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 4);
    goto label_0x09cfbc;

label_0x09cfb8: ;

label_0x09cfbc: ;
    r227 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 1);
    r228 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r227 == r228) goto label_0x09d010;
    r229 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 1);
    goto label_0x09d014;

label_0x09d010: ;
    r230 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 2);
    r231 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r230 == r231) goto label_0x09d070;
    r232 = DYMsg(r219, @selector(objectAtIndexedSubscript:), 2);
    goto label_0x09d074;

label_0x09d070: ;
    r233 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"businessModel"]);
    r234 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"customModel"]);
    r235 = hook_or_fn_0x0a5ba8(r219, @[@"alias", @"remarkName", @"nickname", @"displayName", @"name", @"userName", @"contactName"], ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"customModel"]);
    if (!r235) goto label_0x09d0f0;
    goto label_0x09d118;
    r236 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"title", @"titleText", @"nameText"]);
    r237 = DYMsg(r236, @selector(length));
    if (r237) goto label_0x09d158;
    if (!((r202 == 0) ? DYVal(r197 ) : DYVal(r202))) goto label_0x09d158;
    r238 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"title"]);
    r239 = DYMsg(r238, @selector(length));
    if (r239) goto label_0x09d18c;
    if (!r84) goto label_0x09d18c;
    r240 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r84, @[@"title"]);

label_0x09d18c: ;
    if (!0) goto label_0x09d1b4;
    r241 = DYMsg(r20, @selector(objectForKeyedSubscript:), 0);

label_0x09d1b4: ;
    r242 = hook_or_fn_0x0a575c(r241, r197, ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)));
    if ((r242 & 1)) goto label_0x09d1d0;
    r243 = DYMsg(r240, @selector(length));
    if (r243) goto label_0x09d210;
    r244 = DYMsg(r219, @selector(count));
    if (r244 < 5) goto label_0x09d210;
    r245 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r207 == 0) ? DYVal(r197 ) : DYVal(r207)), @[@"title"]);
    r246 = DYMsg(r245, @selector(length));
    if (!0) goto label_0x09d268;
    if (r246) goto label_0x09d268;
    r247 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"titleLabel", @"nameLabel", @"nicknameLabel"]);
    r248 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r247, @[@"text"]);
    r249 = DYMsg(r219, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x7c0, 16);
    if (!r249) goto label_0x09d3ec;

label_0x09d298: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09d2b4;
    r250 = DYCallSDK(objc_enumerationMutation, r219);

label_0x09d2b4: ;
    r251 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[0] == r251) & 1)) goto label_0x09d3cc;
    r252 = DYMsg(@[@"avatarThumb", @"avatarMedium", @"avatarLarger", @"avatar168", @"avatarURLModel", @"skylightAvatarURLList", @"avatarURLList", @"avatarUrlList", @"avatarURL", @"avatarUrl", @"avatar", @"avatarStr", /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x740, 16);
    if (!r252) goto label_0x09d3c4;

label_0x09d304: ;

label_0x09d30c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09d324;
    r253 = DYCallSDK(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium", @"avatarLarger", @"avatar168", @"avatarURLModel", @"skylightAvatarURLList", @"avatarURLList", @"avatarUrlList", @"avatarURL", @"avatarUrl", @"avatar", @"avatarStr", /* +1 more */]);

label_0x09d324: ;
    r254 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x738, 1);
    r255 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], r254);
    r256 = DYMsg(self, @selector(urlStringFromAWEURLModel:), r255);
    r257 = DYMsg(r256, @selector(length));
    if (!((r257 == 0) & 1)) goto label_0x09d3c4;
    if ((0 + 1) < r252) goto label_0x09d30c;
    r258 = DYMsg(@[@"avatarThumb", @"avatarMedium", @"avatarLarger", @"avatar168", @"avatarURLModel", @"skylightAvatarURLList", @"avatarURLList", @"avatarUrlList", @"avatarURL", @"avatarUrl", @"avatar", @"avatarStr", /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x740, 16);
    if (r258) goto label_0x09d304;
    r259 = DYMsg(r256, @selector(length));
    if (r259) goto label_0x09d3ec;
    if ((0 + 1) < r249) goto label_0x09d29c;
    r260 = DYMsg(r219, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x7c0, 16);
    if (r260) goto label_0x09d298;
    r261 = DYMsg(r256, @selector(length));
    if (r261) goto label_0x09d438;
    if (!(r90 == 0)) goto label_0x09d438;
    r262 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), (r90 == 0), @[@"selfAvatar", @"avatarUrl", @"iconUrl"]);
    r263 = DYMsg(self, @selector(urlStringFromAWEURLModel:), r262);
    r264 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"avatarImage"]);
    if (!r264) goto label_0x09d468;
    goto label_0x09d494;
    r265 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"avatarImage", @"image", @"icon"]);
    r266 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r267 = DYCallSDK(objc_opt_isKindOfClass, r265, r266, ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"avatarImage", @"image", @"icon"]);
    if ((r267 & 1)) goto label_0x09d4d8;
    if (!r84) goto label_0x09d4d8;
    r268 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r84, @[@"icon", @"image"]);
    r269 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r270 = DYCallSDK(objc_opt_isKindOfClass, r268, r269, r84, @[@"icon", @"image"]);
    if (!(r270 & 1)) goto label_0x09d4f4;
    r271 = DYMsg(r263, @selector(length));
    if (!r271) goto label_0x09da5c;

label_0x09d4f4: ;
    r272 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"momentColorRingInfo"]);
    r273 = hook_or_fn_0x0a5ba8(r219, @[@"conversationID", @"conversationId", @"sessionID", @"sessionId"], ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"momentColorRingInfo"]);
    r274 = hook_or_fn_0x0a4490(r273, v0, ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"momentColorRingInfo"]);
    r275 = hook_or_fn_0x0a5b90(r219, v0, ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"momentColorRingInfo"]);
    r276 = hook_or_fn_0x0a5b9c(r219, v0, ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"momentColorRingInfo"]);
    r277 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"vmType"], -1);
    r278 = DYMsg(r274, @selector(length));
    if (!r278) goto label_0x09d5c0;
    r279 = DYMsg(((r275 == 0) ? DYVal(r274 ) : DYVal(r275)), @selector(length));
    if (!r279) goto label_0x09d5c0;
    r280 = DYMsg(r274, @selector(isEqualToString:), ((r275 == 0) ? DYVal(r274 ) : DYVal(r275)));
    if (!(r280 & 1)) goto label_0x09da54;
    r281 = DYMsg(((r275 == 0) ? DYVal(r274 ) : DYVal(r275)), @selector(length));
    if (r281) goto label_0x09d5d0;
    r282 = DYMsg(r276, @selector(length));
    if (!r282) goto label_0x09da6c;

label_0x09d5d0: ;

label_0x09d5d4: ;
    r283 = DYMsg(((((r277 != 1) ? (0 != 0) : (0 + 1)) != 0) ? 0 : (0 != 0)), @selector(isEqualToString:), @"限时日常");
    if ((r283 & 1)) goto label_0x09d624;
    r284 = DYMsg(((((r277 != 1) ? (0 != 0) : (0 + 1)) != 0) ? 0 : (0 != 0)), @selector(isEqualToString:), @"状态设置");
    if (!(r284 & 1)) goto label_0x09da40;
    r285 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"identifier", @"customIdentifier"]);
    r286 = DYMsg(r176, @selector(objectForKeyedSubscript:), ((r273 == 0) ? DYVal(@"" ) : DYVal(r273)));
    if (!r286) goto label_0x09d68c;
    goto label_0x09d6c0;

label_0x09d68c: ;
    r287 = DYMsg(r176, @selector(objectForKeyedSubscript:), ((((r275 == 0) ? DYVal(r274 ) : DYVal(r275)) == 0) ? @"" : ((r275 == 0) ? DYVal(r274 ) : DYVal(r275))));
    r288 = DYMsg(((r275 == 0) ? DYVal(r274 ) : DYVal(r275)), @selector(length));
    if (!r288) goto label_0x09d734;
    if (!r287) goto label_0x09d734;
    r289 = DYMsg(r287, @selector(identifier));
    r290 = hook_or_fn_0x0a4490(r289, v0, ((((r275 == 0) ? DYVal(r274 ) : DYVal(r275)) == 0) ? @"" : ((r275 == 0) ? DYVal(r274 ) : DYVal(r275))));
    r291 = DYMsg(r290, @selector(length));
    if (!r291) goto label_0x09d730;
    r292 = DYMsg(r290, @selector(isEqualToString:), ((r275 == 0) ? DYVal(r274 ) : DYVal(r275)));
    if ((r292 & 1)) goto label_0x09d730;
    r293 = DYMsg(r176, @selector(objectForKeyedSubscript:), ((r275 == 0) ? DYVal(r274 ) : DYVal(r275)));
    r294 = DYMsg(r248, @selector(length));
    if (r294) goto label_0x09d758;
    r295 = DYMsg(r293, @selector(title));
    r296 = DYMsg(r263, @selector(length));
    if (r296) goto label_0x09d7a4;
    r297 = DYMsg(r293, @selector(avatarURL));
    r298 = DYMsg(r297, @selector(length));
    if (((r298 == 0) & 1)) goto label_0x09d7a4;
    r299 = DYMsg(r293, @selector(avatarURL));
    r300 = DYMsg(r295, @selector(length));
    if (!r300) goto label_0x09d7c8;
    r301 = DYMsg(r299, @selector(length));
    if (!0) goto label_0x09d97c;
    if (r301) goto label_0x09d97c;
    if (!0) goto label_0x09d7d0;
    goto label_0x09d97c;

label_0x09d7c8: ;
    if (!0) goto label_0x09d97c;

label_0x09d7d0: ;
    r302 = DYMsg(0, @selector(contentView));
    r303 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r302);
    r304 = DYMsg(r303, @selector(count));
    if (0 >= r304) goto label_0x09d978;
    if (0 >= 0x60) goto label_0x09d978;
    r305 = DYMsg(r303, @selector(objectAtIndexedSubscript:), 0);
    r306 = DYMsg(r305, @selector(isHidden));
    if ((r306 & 1)) goto label_0x09d950;
    r307 = DYMsg(r305, @selector(alpha));
    if (d0 > d10) goto label_0x09d950;
    r308 = DYMsg(r305, @selector(subviews));
    r309 = DYMsg(r303, @selector(addObjectsFromArray:), r308);
    r310 = DYMsg(r295, @selector(length));
    if (r310) goto label_0x09d8f0;
    r311 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r312 = DYCallSDK(objc_opt_isKindOfClass, r305, r311, r308);
    if (!(r312 & 1)) goto label_0x09d8f0;
    r313 = DYMsg(r305, @selector(text));
    r314 = DYMsg(r313, @selector(length));
    if (!r314) goto label_0x09d8ec;
    r315 = DYMsg(r313, @selector(containsString:), @"直播");
    if ((r315 & 1)) goto label_0x09d8ec;
    r316 = DYMsg(r313, @selector(isEqualToString:), @"往年今日");
    if ((r316 & 1)) goto label_0x09d8ec;
    r317 = DYMsg(r313, @selector(isEqualToString:), @"在线");
    if ((r317 & 1)) goto label_0x09d8ec;
    r318 = DYMsg(r313, @selector(isEqualToString:), @"离线");
    if ((r318 & 1)) goto label_0x09d8ec;
    r319 = DYMsg(r299, @selector(length));
    if (r319) goto label_0x09d950;
    r320 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r321 = DYCallSDK(objc_opt_isKindOfClass, r305, r320, @"离线");
    if (!(r321 & 1)) goto label_0x09d950;
    r322 = DYMsg(r305, @selector(bounds));
    r323 = DYMsg(r305, @selector(image));
    if (!r323) goto label_0x09d948;
    if ((d8 * d9) > d11) goto label_0x09d964;

label_0x09d948: ;
    goto label_0x09d970;

label_0x09d950: ;
    goto label_0x09d804;
    goto label_0x09d954;
    r324 = DYMsg(r299, @selector(length));
    if (r324) goto label_0x09d9a0;
    if (r323) goto label_0x09d9a0;
    r325 = DYMsg(r293, @selector(placeholderAvatar));

label_0x09d9a0: ;
    if ((((r277 != 1) ? (0 != 0) : (0 + 1)) & 1)) goto label_0x09d9b0;
    r326 = hook_or_fn_0x0a5ff4(r313);
    if ((r326 & 1)) goto label_0x09e270;

label_0x09d9b0: ;
    if (r277 == 8) goto label_0x09d9ec;
    if ((r90 == 0)) goto label_0x09d9ec;
    r327 = DYMsg(((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @selector(class));
    r328 = DYCallSDK(NSStringFromClass, r327);
    r329 = DYMsg(r328, @selector(containsString:), @"BizViewModel");

label_0x09d9ec: ;
    r330 = hook_or_fn_0x0a4bb0(((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"isSelf", @"isMyself"]);
    r331 = DYMsg(r330, @selector(boolValue));
    if (!(r331 & 1)) goto label_0x09da14;
    goto label_0x09da9c;
    r332 = DYMsg(((r275 == 0) ? DYVal(r274 ) : DYVal(r275)), @selector(length));
    if (!r332) goto label_0x09da98;
    r333 = DYMsg(self, @selector(activeLoginUID));
    r334 = DYMsg(((r275 == 0) ? DYVal(r274 ) : DYVal(r275)), @selector(isEqualToString:), r333);
    goto label_0x09da9c;

label_0x09da40: ;
    r335 = hook_or_fn_0x0a5ff4(((((r277 != 1) ? (0 != 0) : (0 + 1)) != 0) ? 0 : (0 != 0)));
    if (!(r335 & 1)) goto label_0x09da7c;
    goto label_0x09e268;
    goto label_0x09e278;

label_0x09da5c: ;
    goto label_0x09d4f8;
    r336 = DYMsg(r273, @selector(length));
    goto label_0x09d5d4;

label_0x09da7c: ;
    if (!((r202 == 0) ? DYVal(r197 ) : DYVal(r202))) goto label_0x09dc54;
    r337 = DYMsg(((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @selector(class));
    r338 = DYCallSDK(NSStringFromClass, r337);
    goto label_0x09dc5c;

label_0x09da98: ;
    r339 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"title", @"titleText"]);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x09daf4;
    r340 = DYMsg(r339, @selector(isEqualToString:), @"限时日常");
    if ((r340 & 1)) goto label_0x09dae0;
    r341 = DYMsg(r339, @selector(isEqualToString:), @"发日常");
    if (!r341) goto label_0x09daf4;

label_0x09dae0: ;

label_0x09daf4: ;
    if (((0 + 1) & 1)) goto label_0x09db60;
    if (0) goto label_0x09db60;
    r342 = DYMsg(r339, @selector(length));
    if (!r342) goto label_0x09db30;
    r343 = DYMsg(r339, @selector(isEqualToString:), @"日常");
    if ((((0 == 0) ? DYVal(0 ) : DYVal(r343)) & 1)) goto label_0x09db38;
    goto label_0x09db60;

label_0x09db30: ;
    if (!0) goto label_0x09db60;

label_0x09db38: ;
    r344 = DYMsg(v9, @selector(section));
    if (r344) goto label_0x09db60;
    r345 = DYMsg(0, @selector(item));
    if (r345) goto label_0x09db60;

label_0x09db60: ;
    r346 = DYMsg(@"限时日常", @selector(isEqualToString:), @"限时日常");
    if (!(r346 & 1)) goto label_0x09db74;
    goto label_0x09db80;

label_0x09db74: ;
    r347 = DYMsg(@"限时日常", @selector(isEqualToString:), @"发日常");

label_0x09db80: ;
    if (r277 != 4) goto label_0x09dbac;

label_0x09db98: ;
    if (!r268) goto label_0x09dc44;
    r348 = DYMsg(self, @selector(setCachedStatusShortcutIcon:), r268);
    goto label_0x09dce0;

label_0x09dbac: ;
    r349 = DYMsg(@"状态设置", @selector(isEqualToString:), @"状态设置");
    if (!(v9 & 1)) goto label_0x09dbd0;
    goto label_0x09dbd8;

label_0x09dbd0: ;

label_0x09dbd8: ;
    if ((v9 & 1)) goto label_0x09dc20;
    if ((v8 & 1)) goto label_0x09dc20;
    if (0) goto label_0x09dc20;
    if (!(r336 != 0)) goto label_0x09e26c;
    if (r272) goto label_0x09e358;
    r350 = hook_or_fn_0x0a4bb0(((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"isLiving", @"isLive", @"hasLive"]);
    r351 = DYMsg(r350, @selector(boolValue));
    if (!(r351 & 1)) goto label_0x09e330;
    goto label_0x09e358;

label_0x09dc20: ;
    if (!(v8 & 1)) goto label_0x09e358;
    if (r349) goto label_0x09db98;
    if (!r347) goto label_0x09dc3c;
    if (!r268) goto label_0x09e48c;
    r352 = DYMsg(self, @selector(setCachedDailyShortcutIcon:), r268);

label_0x09dc3c: ;
    goto label_0x09dce4;
    r353 = DYMsg(r299, @selector(length));
    if (!r353) goto label_0x09dc8c;
    goto label_0x09dce0;

label_0x09dc54: ;

label_0x09dc5c: ;
    r354 = DYMsg(v0, @selector(containsString:), @"Notice");
    if ((r354 & 1)) goto label_0x09dc84;
    r355 = DYMsg(v0, @selector(containsString:), @"Interact");
    if (!(r355 & 1)) goto label_0x09e2e4;
    goto label_0x09e264;

label_0x09dc8c: ;
    r356 = DYMsg(self, @selector(cachedStatusShortcutIcon));
    if (!(r356 == 0)) goto label_0x09dccc;
    r357 = DYMsg(self, @selector(defaultStatusShortcutIcon));
    r358 = DYMsg(self, @selector(setCachedStatusShortcutIcon:), r357);

label_0x09dccc: ;
    r359 = DYMsg(self, @selector(cachedStatusShortcutIcon));

label_0x09dce0: ;
    r360 = DYMsg(((r275 == 0) ? DYVal(r274 ) : DYVal(r275)), @selector(length));
    if (r360) goto label_0x09dd34;
    r361 = DYMsg(r276, @selector(length));
    if (r361) goto label_0x09dd34;
    r362 = DYMsg(r273, @selector(length));
    if (r362) goto label_0x09dd34;
    r363 = DYMsg(r285, @selector(length));
    if (r363) goto label_0x09dd34;
    if (0) goto label_0x09dd34;
    r364 = hook_or_fn_0x0a4708(r272, @[@"uid", @"userID"]);

label_0x09dd34: ;
    r365 = DYMsg(((r364 == 0) ? ((r276 == 0) ? DYVal(r273 ) : DYVal(r276)) : r364), @selector(length));
    if (r365) goto label_0x09dd84;
    r366 = DYMsg(r285, @selector(length));
    if (!r366) goto label_0x09dd84;
    r367 = DYMsg(@"model:", @selector(stringByAppendingString:), r285);

label_0x09dd84: ;
    if (!1) goto label_0x09ddb0;
    r368 = DYMsg(((1 != 0) ? DYVal(@"daily) : DYVal(status" : @"daily:create")), @selector(length));
    if (r368) goto label_0x09dde0;
    r369 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"vm:%p");

label_0x09dde0: ;
    r370 = DYMsg(r194, @selector(containsObject:), r369);
    if ((r370 & 1)) goto label_0x09e268;
    if ((1 & 1)) goto label_0x09de0c;
    r371 = DYMsg(@"状态设置", @selector(length));

label_0x09de0c: ;
    r372 = DYMsg(r160, @selector(objectForKeyedSubscript:), r369);
    r373 = DYMsg(r299, @selector(length));
    if (r373) goto label_0x09ded0;
    if (r359) goto label_0x09ded0;
    r374 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), 0, @[@"avatarImageView", @"avatarView"]);
    r375 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r374, @[@"image"]);
    r376 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r377 = DYCallSDK(objc_opt_isKindOfClass, r375, r376, r374, @[@"image"]);
    if (!(r377 & 1)) goto label_0x09de9c;
    if (!r375) goto label_0x09de9c;
    goto label_0x09dec8;

label_0x09de9c: ;
    r378 = DYMsg(r372, @selector(avatarURL));
    r379 = DYMsg(r372, @selector(fallbackImage));

label_0x09ded0: ;
    if (!(1 & 1)) goto label_0x09dee4;
    goto label_0x09e130;

label_0x09dee4: ;
    if (0) goto label_0x09df00;
    r380 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x09df00: ;
    if (0) goto label_0x09df20;
    r381 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x09df20: ;
    if (0) goto label_0x09df48;
    r382 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x09df48: ;
    r383 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x710, 5);
    r384 = DYMsg(r383, @selector(countByEnumeratingWithState:objects:count:), &local_0xd30, &local_0xdb0, 16);
    if (!r384) goto label_0x09e06c;

label_0x09dfb0: ;

label_0x09dfb4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09dfc4;
    r385 = DYCallSDK(objc_enumerationMutation, r383);

label_0x09dfc4: ;
    r386 = hook_or_fn_0x0a4bb0(v8[0], @[@"isOnlineStatusHidden", @"hideOnlineStatus"]);
    r387 = DYMsg(r386, @selector(boolValue));
    if (r387) goto label_0x09e094;
    r388 = hook_or_fn_0x0a4bb0(v8[0], @[@"canShowOnlineStatus", @"isOnlineStatusVisible"]);
    r389 = DYMsg(r388, @selector(isEqual:), kCFBooleanFalse);
    if ((r389 & 1)) goto label_0x09e098;
    if (0) goto label_0x09e040;
    r390 = hook_or_fn_0x0a4bb0(v8[0], @[@"isOnline", @"online"], kCFBooleanFalse);
    if ((0 + 1) < r384) goto label_0x09dfb4;
    r391 = DYMsg(r383, @selector(countByEnumeratingWithState:objects:count:), &local_0xd30, &local_0xdb0, 16);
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
    r393 = DYMsg(0, @selector(contentView));
    r394 = hook_or_fn_0x0a57a8(r393, 6);
    if ((r394 & 1)) goto label_0x09e128;
    r395 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"isLiving", @"isLive", @"living", @"isInLive", @"hasLive"], 0);
    if ((r395 & 1)) goto label_0x09e128;
    r396 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r197, @[@"isLiving", @"isLive", @"living", @"isInLive", @"hasLive"], 0);
    if (!(r396 & 1)) goto label_0x09e314;

label_0x09e128: ;
    r397 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r398 = DYMsg(r397, @selector(setNativeModel:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)));
    r399 = DYMsg(r397, @selector(setNativeCellVM:), r197);
    r400 = DYMsg(r397, @selector(setNativeIndexPath:), 0);
    r401 = DYMsg(r397, @selector(setIdentifier:), r369);
    r402 = DYMsg(@"状态设置", @selector(length));
    if (!r402) goto label_0x09e178;
    goto label_0x09e19c;

label_0x09e178: ;
    r403 = DYMsg(r372, @selector(displayName));

label_0x09e19c: ;
    r404 = DYMsg(r397, @selector(setDisplayName:), v2);
    if (r402) goto label_0x09e1ac;
    r405 = DYMsg(r397, @selector(setAvatarURL:), r378);
    r406 = DYMsg(r397, @selector(setUid:), r364);
    r407 = DYMsg(r397, @selector(setSecUid:), r276);
    r408 = DYMsg(r397, @selector(setConversationID:), r273);
    r409 = DYMsg(r397, @selector(setFallbackImage:), r379);
    r410 = DYMsg(r397, @selector(setIsLive:), 1);
    r411 = DYMsg(r397, @selector(setOnlineKnown:), (0 != 0));
    r412 = DYMsg(0, @selector(boolValue));
    r413 = DYMsg(r397, @selector(setIsOnline:), r412);
    r414 = DYMsg(r397, @selector(setIsSystemShortcut:), 1);
    r415 = DYMsg(self, @selector(readStoryStateForItem:), r397);
    if ((1 & 1)) goto label_0x09e24c;
    r416 = DYMsg(r378, @selector(length));

label_0x09e24c: ;
    r417 = DYMsg(r194, @selector(addObject:), r369);
    r418 = DYMsg(r193, @selector(addObject:), r397);

label_0x09e2c8: ;
    if ((0 + 1) < r195) goto label_0x09ccec;
    goto label_0x09e6a4;
    r419 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), (r90 == 0), @[@"schema"]);
    if (!r419) goto label_0x09e3a4;
    goto label_0x09e3c4;
    r420 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), 0, @[@"isLiving", @"isLive", @"living", @"isInLive", @"hasLive"], 0);
    goto label_0x09e12c;

label_0x09e330: ;
    r421 = hook_or_fn_0x0a4bb0(((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"hasStory", @"hasMoment"]);
    r422 = DYMsg(r421, @selector(boolValue));
    if (!(r422 & 1)) goto label_0x09e26c;
    r423 = DYMsg(@"状态设置", @selector(length));
    if (((r423 != 0) & 1)) goto label_0x09dce8;
    if (0) goto label_0x09dce8;
    if (r272) goto label_0x09dce8;
    r424 = DYMsg(r378, @selector(length));
    if (!r424) goto label_0x09e38c;

label_0x09e384: ;
    goto label_0x09dce8;

label_0x09e38c: ;
    if ((0 + 1) != 1) goto label_0x09e39c;
    r425 = DYMsg(r285, @selector(length));
    if (r425) goto label_0x09e384;
    goto label_0x09e26c;
    r426 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"schema", @"schemaURL"]);
    r427 = DYMsg(r426, @selector(length));
    if (!r427) goto label_0x09e45c;
    r428 = DYMsg(r426, @selector(lowercaseString));
    r429 = DYMsg(r428, @selector(containsString:), @"/comment");
    if ((r429 & 1)) goto label_0x09e540;
    r430 = DYMsg(r428, @selector(containsString:), @"/digg");
    if ((r430 & 1)) goto label_0x09e540;
    r431 = DYMsg(r428, @selector(containsString:), @"/fans");
    if ((r431 & 1)) goto label_0x09e540;
    r432 = DYMsg(r428, @selector(containsString:), @"/at");
    if ((r432 & 1)) goto label_0x09e540;
    r433 = DYMsg(r428, @selector(containsString:), @"notice");
    if ((r433 & 1)) goto label_0x09e540;
    r434 = DYMsg(r428, @selector(containsString:), @"interact");
    if ((r434 & 1)) goto label_0x09e540;
    r435 = DYMsg(r428, @selector(containsString:), @"danmaku");
    if ((r435 & 1)) goto label_0x09e540;
    r436 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r202 == 0) ? DYVal(r197 ) : DYVal(r202)), @[@"customIdentifier", @"identifier"]);
    if (!r436) goto label_0x09e4a0;
    goto label_0x09e4c0;
    r437 = DYMsg(r378, @selector(length));
    if (!r437) goto label_0x09e548;

label_0x09e494: ;
    goto label_0x09dce4;
    r438 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r84, @[@"identifier"]);
    r439 = DYMsg(r438, @selector(length));
    if (!r439) goto label_0x09e584;
    r440 = DYMsg(r438, @selector(lowercaseString));
    r441 = DYMsg(r440, @selector(containsString:), @"notice");
    if ((r441 & 1)) goto label_0x09e53c;
    r442 = DYMsg(r440, @selector(containsString:), @"interact");
    if ((r442 & 1)) goto label_0x09e53c;
    r443 = DYMsg(r440, @selector(containsString:), @"danmaku");
    if ((r443 & 1)) goto label_0x09e53c;
    r444 = DYMsg(r440, @selector(containsString:), @"digg");
    if ((r444 & 1)) goto label_0x09e53c;
    r445 = DYMsg(r440, @selector(containsString:), @"fans_");
    if ((r445 & 1)) goto label_0x09e53c;
    r446 = DYMsg(r440, @selector(containsString:), @"comment_");
    if (!r446) goto label_0x09e580;
    goto label_0x09e25c;

label_0x09e548: ;
    r447 = DYMsg(self, @selector(cachedDailyShortcutIcon));
    if (((r447 == 0) & 1)) goto label_0x09e494;
    r448 = DYMsg(self, @selector(cachedDailyShortcutIcon));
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
    r449 = DYCallSDK(objc_begin_catch);
    r450 = DYCallSDK(objc_end_catch, r449);
    goto label_0x09e2c8;

label_0x09e6a4: ;
    r451 = DYMsg(r137, @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x840, 16);
    if (r451) goto label_0x09cce8;
    goto label_0x09e6d4;
    r452 = DYMsg(self, @selector(scheduleDailyRecovery));
    goto label_0x09ed68;

label_0x09e6d0: ;
    r453 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r454 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r455 = DYMsg(r193, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x690, 16);
    if (!r455) goto label_0x09e818;

label_0x09e738: ;

label_0x09e73c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09e74c;
    r456 = DYCallSDK(objc_enumerationMutation, r193);

label_0x09e74c: ;
    r457 = DYMsg(v8[0], @selector(isSystemShortcut));
    if (!r457) goto label_0x09e78c;
    r458 = DYMsg(v8[0], @selector(displayName));
    r459 = DYMsg(r458, @selector(isEqualToString:), @"状态设置");
    if (!r459) goto label_0x09e7a0;
    goto label_0x09e7a8;
    r460 = DYMsg(v8[0], @selector(hasStory));
    r461 = DYMsg(r453, @selector(addObject:), v8[0]);
    goto label_0x09e7a8;

label_0x09e7a0: ;
    r462 = DYMsg(r454, @selector(addObject:), v8[0]);
    if ((0 + 1) < r455) goto label_0x09e73c;
    r463 = DYMsg(r193, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x690, 16);
    if (r463) goto label_0x09e738;
    if (!v8[0]) goto label_0x09e824;
    r464 = DYMsg(r454, @selector(addObject:), v8[0]);
    goto label_0x09e824;

label_0x09e7d8: ;
    if (!(r160 & 1)) goto label_0x09c688;
    if ((0 + 1)) goto label_0x09c688;
    if (!r18) goto label_0x09c688;
    if (!0) goto label_0x09c688;
    r465 = DYMsg(0, @selector(count));
    r466 = DYMsg(r274, @selector(count));
    goto label_0x09c684;

label_0x09e824: ;
    r467 = DYMsg(r193, @selector(count));
    r468 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r467);
    r469 = DYMsg(r468, @selector(addObjectsFromArray:), r453);
    r470 = DYMsg(r468, @selector(addObjectsFromArray:), r454);
    if (!currentItems) goto label_0x09e86c;
    *currentItems = r468;
    r471 = DYMsg(self, @selector(overlayView));
    r472 = DYMsg(r471, @selector(store));
    r473 = DYMsg(r472, @selector(dailySkylightItems));
    r474 = DYMsg(r473, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x610, 16);
    if (!r474) goto label_0x09e90c;

label_0x09e8c8: ;

label_0x09e8cc: ;
    if ((*DYVal(v8)) == DYVal(currentItems)) goto label_0x09e8dc;
    r475 = DYCallSDK(objc_enumerationMutation, r473);

label_0x09e8dc: ;
    r476 = DYMsg(v8[0], @selector(isSystemShortcut));
    if ((0 + 1) < r474) goto label_0x09e8cc;
    r477 = DYMsg(r473, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x610, 16);
    if (r477) goto label_0x09e8c8;
    r478 = DYMsg(r453, @selector(valueForKey:), @"identifier");
    r479 = DYCallSDK(CACurrentMediaTime, r478, @"identifier", &local_0x610);
    r480 = DYMsg(r453, @selector(count));
    if (!r480) goto label_0x09e968;
    r481 = DYMsg(r453, @selector(count));
    goto label_0x09e96c;

label_0x09e968: ;

label_0x09e96c: ;
    r482 = DYMsg(self, @selector(pendingDailyOwners));
    r483 = DYMsg(r482, @selector(isEqualToArray:), r478);
    if (!r483) goto label_0x09e99c;
    r484 = DYMsg(self, @selector(dailyReductionTime));
    goto label_0x09e9a0;

label_0x09e99c: ;
    r485 = DYMsg(r453, @selector(count));
    if ((r485 < (0 + v8)) != 1) goto label_0x09ea1c;
    r486 = DYMsg(self, @selector(pendingDailyOwners));
    r487 = DYMsg(r486, @selector(isEqualToArray:), r478);
    if ((r487 & 1)) goto label_0x09ea14;
    r488 = DYMsg(r486, @selector(setPendingDailyOwners:), r478);
    r489 = DYMsg(self, @selector(setDailyReductionTime:), r478);
    r490 = DYMsg(self, @selector(dailyRecoveryAttempt));
    if (r490 < 4) goto label_0x09ea14;
    r491 = DYMsg(self, @selector(setDailyRecoveryAttempt:), 0);
    r492 = DYMsg(self, @selector(scheduleDailyRecovery));
    goto label_0x09ed34;

label_0x09ea1c: ;
    r493 = DYMsg(self, @selector(setPendingDailyOwners:), 0);
    if ((1 & 1)) goto label_0x09ea50;
    r494 = DYMsg(r453, @selector(count));
    if (!r494) goto label_0x09ea50;
    r495 = DYMsg(self, @selector(resetDailyRecovery));
    goto label_0x09ea54;
    r496 = DYMsg(self, @selector(scheduleDailyRecovery));

label_0x09ea54: ;
    r497 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r498 = DYMsg(r468, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x590, 16);
    if (!r498) goto label_0x09eb20;

label_0x09ea90: ;

label_0x09ea94: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09eaa4;
    r499 = DYCallSDK(objc_enumerationMutation, r468);

label_0x09eaa4: ;
    r500 = DYMsg(v8[0], @selector(dailyDisplaySignature));
    r501 = DYMsg(r497, @selector(appendString:), r500);
    r502 = DYMsg(v8[0], @selector(storyExpiresAt));
    if (d0 <= 0.0) goto label_0x09eaf0;
    if (d8 == 0.0) goto label_0x09eae8;
    r503 = DYMsg(v8[0], @selector(storyExpiresAt));
    if (d0 <= d8) goto label_0x09eaf0;
    r504 = DYMsg(v8[0], @selector(storyExpiresAt));
    if ((0 + 1) < r498) goto label_0x09ea94;
    r505 = DYMsg(r468, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x590, 16);
    if (r505) goto label_0x09ea90;
    goto label_0x09eb24;

label_0x09eb10: ;
    goto label_0x09c984;

label_0x09eb20: ;
    r506 = DYMsg(self, @selector(storyExpiryTimer));
    r507 = DYMsg(r506, @selector(invalidate));
    r508 = DYMsg(self, @selector(setStoryExpiryTimer:), 0);
    if (0.0 <= 0.0) goto label_0x09ebb0;
    r509 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r510 = DYMsg(r509, @selector(timeIntervalSince1970));
    r511 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, __global_block_0x0a6244, v4);
    r512 = DYMsg(self, @selector(setStoryExpiryTimer:), r511);

label_0x09ebb0: ;
    r513 = DYMsg(self, @selector(overlayView));
    r514 = DYMsg(r513, @selector(store));
    r515 = DYMsg(r514, @selector(updateWithDailySkylightItems:), r468);
    if (!(0 & 1)) goto label_0x09ebf8;
    r516 = DYMsg(r497, @selector(appendString:), @"|partial");

label_0x09ebf8: ;
    r517 = DYMsg(self, @selector(lastDailySnapshotSignature));
    r518 = DYMsg(r517, @selector(isEqualToString:), r497);
    if ((r518 & 1)) goto label_0x09ed30;
    r519 = DYMsg(self, @selector(setLastDailySnapshotSignature:), r497);
    r520 = DYMsg(r453, @selector(count));
    r521 = DYMsg(r454, @selector(count));
    r522 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[SyncSkylight] friends=%lu stories=%lu shortcuts=%lu");
    if ((0 & 1)) goto label_0x09ec98;
    r523 = DYMsg(r453, @selector(count));
    if (!r523) goto label_0x09ec70;
    r524 = DYMsg(self, @selector(saveCachedAvatars:forKey:), r468, @"tkks.msg.cachedDaily.v1");
    goto label_0x09ec98;
    r525 = DYMsg(r453, @selector(count));
    if (r525) goto label_0x09ec98;
    r526 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r527 = DYMsg(r526, @selector(removeObjectForKey:), @"tkks.msg.cachedDaily.v1");

label_0x09ec98: ;
    r528 = DYMsg(self, @selector(overlayView));
    r529 = DYMsg(r528, @selector(store));
    r530 = DYMsg(r529, @selector(allItems));
    r531 = DYMsg(r530, @selector(count));
    if (!(r531 == 0)) goto label_0x09ed14;
    r532 = DYMsg(self, @selector(overlayView));
    r533 = DYMsg(r532, @selector(store));
    r534 = DYMsg(r533, @selector(updateWithSkylightItems:), r468);

label_0x09ed14: ;
    r535 = DYMsg(self, @selector(overlayView));
    r536 = DYMsg(r535, @selector(reloadHeaderDataOnly));
    if (stack_chk_guard != v0) goto label_0x09ed9c;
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
    r1 = DYMsg(resolveEditableChatItem, @selector(nativeModel));
    if (!r1) goto label_0x09ee74;
    r2 = DYMsg(resolveEditableChatItem, @selector(category));
    if (!r2) goto label_0x09edf0;
    r3 = DYMsg(resolveEditableChatItem, @selector(category));
    if (r3 != 1) goto label_0x09ee74;

label_0x09edf0: ;
    r4 = DYMsg(controller, @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(window));
    r6 = DYMsg(self, @selector(overlayView));
    r7 = DYMsg(r6, @selector(window));
    r8 = DYMsg(r5, @selector(isEqual:), r7);
    if (!r8) goto label_0x09ee7c;
    r9 = DYMsg(self, @selector(overlayView));
    r10 = DYMsg(r9, @selector(isHidden));
    if (!(r10 & 1)) goto label_0x09eeac;
    goto label_0x09ee98;

label_0x09ee74: ;
    goto label_0x09ee94;

label_0x09ee88: ;

label_0x09ee8c: ;
    return 0;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), controller, @[@"chatList"]);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), controller, @[@"tableView"]);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r11, r13, controller, @[@"tableView"]);
    if (!(r14 & 1)) goto label_0x09ee8c;
    r15 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r12, r15, controller, @[@"tableView"]);
    if (!(r16 & 1)) goto label_0x09ee8c;
    r17 = DYMsg(resolveEditableChatItem, @selector(nativeModel));
    r18 = DYMsg(r11, @selector(indexOfObjectIdenticalTo:), r17);
    if (r18 != 9223372036854775807) goto label_0x09f018;
    r19 = DYMsg(resolveEditableChatItem, @selector(nativeModel));
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r19, @[@"sessionId"]);
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x09eff4;
    r22 = DYMsg(r11, @selector(count));
    if (0 >= r22) goto label_0x09efec;
    r23 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r23, @[@"sessionId"]);
    r25 = DYMsg(r24, @selector(isEqualToString:), r20);
    tmp26 = ((r25 != 0) ? ((9223372036854775807 != 9223372036854775807) ? DYVal(9223372036854775807 ) : DYVal(0)) : 9223372036854775807);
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
    r27 = DYMsg(r12, @selector(numberOfSections));
    if (!r27) goto label_0x09ee8c;
    r28 = DYMsg(r12, @selector(numberOfRowsInSection:), 0);
    if (tmp26 >= r28) goto label_0x09ee8c;
    r29 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), tmp26, 0);
    *indexPath = r29;
    r30 = DYMsg(r11, @selector(objectAtIndexedSubscript:), tmp26);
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
    r1 = DYMsg(self, @selector(chatListVC));
    r2 = DYMsg(self, @selector(resolveEditableChatItem:controller:indexPath:), overlayDidLongPressChatItem, r1, &local_0x8);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"delegate"]);
    r4 = DYCallSDK(NSSelectorFromString, @"cellLongPressPopupGestureDidTrigeredWithIndexPath:cell:point:chat:", v30, r1, @[@"delegate"]);
    if (!r2) goto label_0x09f150;
    r5 = DYMsg(anchor, @selector(window));
    if (!r5) goto label_0x09f14c;
    r6 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(NSClassFromString, @"AWEIMMessageTabBaseListComponent"), r1, @[@"delegate"]);
    if (!(r6 & 1)) goto label_0x09f14c;
    r7 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, r1, @[@"delegate"]);
    if (!(r7 & 1)) goto label_0x09f150;
    r8 = DYMsg(r3, r4, 0);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatActions] Passed conversation long press to native menu");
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
    r1 = DYMsg(self, @selector(chatListVC));
    r2 = DYCallSDK(NSSelectorFromString, @"tableView:editActionsForRowAtIndexPath:forOrientation:", v30, nativeSwipeActionsForChatItem, indexPath);
    r3 = DYMsg(self, @selector(resolveEditableChatItem:controller:indexPath:), nativeSwipeActionsForChatItem, r1, &local_0x8);
    if (!r3) goto label_0x09f24c;
    r4 = DYCallSDK(objc_opt_respondsToSelector, r1, r2, nativeSwipeActionsForChatItem, r1);
    if (!(r4 & 1)) goto label_0x09f250;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tableView"]);
    r6 = DYMsg(r1, r2, r5);
    *indexPath = 0;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, r5, 0);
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
    r1 = DYCallSDK(objc_opt_isKindOfClass, invokeNativeSwipeAction, DYCallSDK(NSClassFromString, @"AWEIMSwipeAction"), invokeNativeSwipeAction, indexPath);
    if (!(r1 & 1)) goto label_0x09f2dc;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), invokeNativeSwipeAction, @[@"handler"]);
    if (!r2) goto label_0x09f2d4;
    return (r2[0x10])(r2, invokeNativeSwipeAction, indexPath, @[@"handler"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatActions] Passed swipe action to native handler");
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
    r1 = DYMsg(self, @selector(nativeSwipeActionsForChatItem:indexPath:), item, (v29 - 0xf8));
    r2 = hook_or_fn_0x0a5c78(r1, title, item, (v29 - 0xf8));
    if (!r2) goto label_0x09f3e8;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"needReConfirm"], 0);
    if (!(r3 & 1)) goto label_0x09f3f0;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"reConfirmActions"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r2, @[@"reconfirmTitle"]);
    r6 = DYMsg(self, @selector(messageTabVC));
    if (!r6) goto label_0x09f404;
    goto label_0x09f418;

label_0x09f3e8: ;
    goto label_0x09f720;
    r7 = DYMsg(self, @selector(invokeNativeSwipeAction:indexPath:), r2, r1);
    goto label_0x09f71c;

label_0x09f404: ;
    r8 = DYMsg(self, @selector(chatListVC));
    r9 = DYMsg(r8, @selector(viewIfLoaded));
    r10 = DYMsg(r9, @selector(window));
    if (!r10) goto label_0x09f70c;
    r11 = DYMsg(r8, @selector(presentedViewController));
    if ((r11 == 0)) goto label_0x09f478;
    goto label_0x09f710;

label_0x09f478: ;
    r12 = DYMsg(r5, @selector(length));
    r13 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), ((r12 == 0) ? DYVal(title ) : DYVal(r5)), 0, 1);
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r4, r14, ((r12 == 0) ? DYVal(title ) : DYVal(r5)), 0);
    if (!(r15 & 1)) goto label_0x09f4d4;
    r16 = DYMsg(r4, @selector(count));
    goto label_0x09f4d8;

label_0x09f4d4: ;

label_0x09f4d8: ;
    *(v29 - 0x100) = /* weak */ self;
    if (!0) goto label_0x09f660;
    r17 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r17) goto label_0x09f630;

label_0x09f568: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09f578;
    r18 = DYCallSDK(objc_enumerationMutation, r4);

label_0x09f578: ;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"title"]);
    r20 = hook_or_fn_0x0a5c78(r4, r19, v8[0], @[@"title"]);
    if (((r20 == 0) & 1)) goto label_0x09f614;
    r21 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), r19, 2, &local_0x60);
    r22 = DYMsg(r13, @selector(addAction:), r21);
    if ((0 + 1) < r17) goto label_0x09f56c;
    r23 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r23) goto label_0x09f568;
    r24 = DYMsg(r13, @selector(actions));
    r25 = DYMsg(r24, @selector(count));
    if (!((r25 == 0) & 1)) goto label_0x09f6b4;
    goto label_0x09f6ec;

label_0x09f660: ;
    r26 = DYMsg(v8[0xf38], @selector(actionWithTitle:style:handler:), title, 2, &local_0x38);
    r27 = DYMsg(r13, @selector(addAction:), r26);

label_0x09f6b4: ;
    r28 = DYMsg(v8[0xf38], @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r29 = DYMsg(r13, @selector(addAction:), r28);
    r30 = DYMsg(r8, @selector(presentViewController:animated:completion:), r13, 1, 0);

label_0x09f71c: ;

label_0x09f720: ;
    if (stack_chk_guard != v8) goto label_0x09f74c;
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
    r1 = DYMsg(self, @selector(nativeSwipeActionsForChatItem:indexPath:), overlaySwipeActionsForChatItem, &local_0x98);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x90 = /* weak */ self;
    r3 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (!r3) goto label_0x09f938;

label_0x09f808: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x09f818;
    r4 = DYCallSDK(objc_enumerationMutation, r1);

label_0x09f818: ;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), v8[0], @[@"title"]);
    r6 = hook_or_fn_0x0a5c78(r1, r5, v8[0], @[@"title"]);
    if (!((r6 == v8[0]) & 1)) goto label_0x09f91c;
    r7 = DYMsg(objc_getClass("UIContextualAction"), @selector(contextualActionWithStyle:title:handler:), 0, r5, &local_0x18);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], @[@"backgroundColor"]);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, v8[0], @[@"backgroundColor"]);
    if (!(r10 & 1)) goto label_0x09f8f4;
    r11 = DYMsg(r7, @selector(setBackgroundColor:), r8);

label_0x09f8f4: ;
    r12 = DYMsg(r2, @selector(addObject:), r7);
    if ((0 + 1) < r3) goto label_0x09f80c;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (r13) goto label_0x09f808;
    if (stack_chk_guard != &local_0x18) goto label_0x09f960;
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
    r1 = DYMsg(aWERouter, @selector(length));
    if (!r1) goto label_0x09fa10;
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x09fa14;
    r2 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", aWERouter);
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r2, aWERouter);
    if (!(r3 & 1)) goto label_0x09fa10;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r2, aWERouter);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[objc_getClass("AWERouter")] transferToURLString:%@ -> %d");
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
    r1 = DYMsg(self, @selector(chatListVC));
    if (!r1) goto label_0x0a02e0;
    r2 = DYMsg(overlayDidSelectChatItem, @selector(nativeModel));
    if (!r2) goto label_0x09fa74;
    goto label_0x09fb78;

label_0x09fa74: ;
    r3 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x09fb78;
    r5 = DYMsg(self, @selector(overlayView));
    r6 = DYMsg(r5, @selector(store));
    r7 = DYMsg(r6, @selector(allItems));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r8) goto label_0x09fb60;

label_0x09fae0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x09faf0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x09faf0: ;
    r10 = DYMsg(v8[0], @selector(nativeModel));
    if (!r10) goto label_0x09fb48;
    r11 = DYMsg(v8[0], @selector(identifier));
    r12 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r13 = DYMsg(r11, @selector(isEqualToString:), r12);
    if (r13) goto label_0x09fb68;
    if ((0 + 1) < r8) goto label_0x09fae4;
    r14 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r14) goto label_0x09fae0;

label_0x09fb60: ;
    goto label_0x09fb70;

label_0x09fb78: ;
    r15 = DYMsg(overlayDidSelectChatItem, @selector(nativeModel));
    if (!r15) goto label_0x09fc20;

label_0x09fb98: ;
    r16 = DYMsg(overlayDidSelectChatItem, @selector(nativeModel));
    if ((r16 == 0)) goto label_0x09fcec;
    r17 = DYMsg(overlayDidSelectChatItem, @selector(unreadCount));
    if (r17 > 0) goto label_0x09fbcc;
    r18 = DYMsg(overlayDidSelectChatItem, @selector(hasUnreadDot));
    if (!r18) goto label_0x09fd48;
    r19 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r20 = DYMsg(r19, @selector(boolForKey:), @"DYInsDisableReadReceipt");
    if ((r20 & 1)) goto label_0x09fd48;
    r21 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x09fd20;
    r23 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    goto label_0x09fd30;

label_0x09fc20: ;
    r24 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r25 = DYMsg(r24, @selector(length));
    if (((r25 == 0) & 1)) goto label_0x09fb98;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"chatList"]);
    r27 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, r1, @[@"chatList"]);
    if (!(r28 & 1)) goto label_0x09fb94;
    r29 = DYMsg(r26, @selector(count));
    if (0 >= r29) goto label_0x09ffb8;
    r30 = DYMsg(r26, @selector(objectAtIndexedSubscript:), 0);
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r30, @[@"sessionId", @"trackSameChatIdentifier", @"groupID"]);
    r32 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r33 = DYMsg(r31, @selector(isEqualToString:), r32);
    if (r33) goto label_0x09ff78;
    goto label_0x09fc88;
    r34 = DYMsg(overlayDidSelectChatItem, @selector(title));
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapChat] Snapshot item pending native sync: %@");
    r36 = DYMsg(r34, @selector(scheduleSyncChatListFromVC:), @"[TapChat] Snapshot item pending native sync: %@");
    goto label_0x0a02e0;

label_0x09fd20: ;
    r37 = DYMsg(overlayDidSelectChatItem, @selector(nativeModel));

label_0x09fd30: ;
    r38 = DYMsg(self, @selector(recordDisplayedConversation:), v0);
    r39 = DYMsg(self, @selector(recordReadMarkerForItem:), overlayDidSelectChatItem);
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"tableView"]);
    r41 = DYCallSDK(NSSelectorFromString, @"adapter_tableView:didSelectRowAtIndexPath:isFromAvatar:", r1, @[@"tableView"]);
    r42 = DYCallSDK(NSSelectorFromString, @"indexPathForTargetConversationID:", r1, @[@"tableView"]);
    r43 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x09fdfc;
    r45 = DYCallSDK(objc_opt_respondsToSelector, r1, r42, r1, @[@"tableView"]);
    if (!(r45 & 1)) goto label_0x09fe0c;
    r46 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r47 = DYMsg(r1, r42, r46);
    r48 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48, r46, @[@"tableView"]);
    if (!(r49 & 1)) goto label_0x09fdfc;
    goto label_0x09fe00;

label_0x09fdfc: ;
    if (!0) goto label_0x09fe14;
    goto label_0x0a0070;

label_0x09fe0c: ;
    if (0) goto label_0x0a0070;

label_0x09fe14: ;
    if (!r40) goto label_0x0a0070;
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"chatList"]);
    r51 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, r50, r51, r1, @[@"chatList"]);
    if (!(r52 & 1)) goto label_0x09fe54;
    r53 = DYMsg(r50, @selector(count));
    if (r53) goto label_0x09fe9c;
    r54 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"chatListDataController", @"viewModel"]);
    r55 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r54, @[@"chatArray", @"chatList"]);

label_0x09fe9c: ;
    r56 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56);
    if (!(r57 & 1)) goto label_0x09ff70;
    r58 = DYMsg(overlayDidSelectChatItem, @selector(nativeModel));
    r59 = DYMsg(r55, @selector(indexOfObject:), r58);
    if (r59 != 9223372036854775807) goto label_0x09ffc8;
    r60 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r61 = DYMsg(r60, @selector(length));
    if (((r61 == 0) & 1)) goto label_0x0a0048;
    r62 = DYMsg(r55, @selector(count));
    if (0 >= r62) goto label_0x0a0048;
    r63 = DYMsg(r55, @selector(objectAtIndexedSubscript:), 0);
    r64 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r63, @[@"sessionId", @"trackSameChatIdentifier", @"groupID"]);
    r65 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r66 = DYMsg(r64, @selector(isEqualToString:), r65);
    if ((r66 & 1)) goto label_0x09ffc0;
    goto label_0x09ff08;

label_0x09ff70: ;
    goto label_0x0a006c;
    r67 = DYMsg(r40, @selector(objectAtIndexedSubscript:), r65);
    r68 = DYMsg(overlayDidSelectChatItem, @selector(setNativeModel:), r67);
    r69 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r65, 0);
    r70 = DYMsg(overlayDidSelectChatItem, @selector(setNativeIndexPath:), r69);
    goto label_0x09fb94;
    if (0 == 9223372036854775807) goto label_0x0a0048;

label_0x09ffc8: ;
    r71 = DYMsg(r40, @selector(numberOfSections));

label_0x09ffd8: ;
    if ((r61 == 0) == 0) goto label_0x0a0000;
    r72 = DYMsg(r40, @selector(numberOfRowsInSection:), 0);
    r73 = DYMsg(r67, @selector(count));
    if (r72 == r73) goto label_0x0a0050;
    goto label_0x09ffd8;

label_0x0a0000: ;

label_0x0a000c: ;
    if ((r61 == 0) == 0) goto label_0x0a0040;
    r74 = DYMsg(r40, @selector(numberOfRowsInSection:), 0);
    goto label_0x0a000c;
    if (((r74 != -1) ? DYVal(0 ) : DYVal(9223372036854775807)) != 9223372036854775807) goto label_0x0a0050;

label_0x0a0048: ;
    goto label_0x0a0068;
    r75 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), 0, ((r74 != -1) ? DYVal(0 ) : DYVal(9223372036854775807)));

label_0x0a0070: ;
    if (!r40) goto label_0x0a0174;
    if (!r75) goto label_0x0a0174;
    r76 = DYMsg(r75, @selector(section));
    r77 = DYMsg(r40, @selector(numberOfSections));
    if (r76 >= r77) goto label_0x0a0174;
    r78 = DYMsg(r75, @selector(row));
    r79 = DYMsg(r75, @selector(section));
    r80 = DYMsg(r40, @selector(numberOfRowsInSection:), r79);
    if (r78 >= r80) goto label_0x0a0174;
    r81 = DYMsg(r40, @selector(scrollToRowAtIndexPath:atScrollPosition:animated:), r75, 2, 0);
    r82 = DYMsg(r40, @selector(layoutIfNeeded));

label_0x0a00b8: ;
    r83 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(tableView:didSelectRowAtIndexPath:));
    if (!(r83 & 1)) goto label_0x0a0118;
    r84 = DYMsg(r1, @selector(tableView:didSelectRowAtIndexPath:), r40, r75);
    r85 = DYMsg(r75, @selector(section));
    r86 = DYMsg(r75, @selector(row));
    r87 = DYMsg(overlayDidSelectChatItem, @selector(title));
    r88 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapChat] Opened via didSelectRow (%ld,%ld) for %@");
    goto label_0x0a02d4;

label_0x0a0118: ;
    r89 = DYCallSDK(objc_opt_respondsToSelector, r1, r41);
    if (!(r89 & 1)) goto label_0x0a0174;
    r90 = DYMsg(r1, r41, r40);
    r91 = DYMsg(r75, @selector(section));
    r92 = DYMsg(r75, @selector(row));
    r93 = DYMsg(overlayDidSelectChatItem, @selector(title));
    r94 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapChat] Opened via adapter_tableView (%ld,%ld) for %@");
    goto label_0x0a02d4;
    r95 = DYMsg(overlayDidSelectChatItem, @selector(nativeModel));
    r96 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r95, @[@"schemaURL"]);
    r97 = DYMsg(r96, @selector(length));
    if (!r97) goto label_0x0a01c0;
    r98 = DYMsg(self, @selector(openURLWithAWERouter:), r96);
    if ((r98 & 1)) goto label_0x0a02d4;

label_0x0a01c0: ;
    r99 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r100 = DYMsg(r99, @selector(length));
    if (((r100 == 0) & 1)) goto label_0x0a028c;
    r101 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r102 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLQueryAllowedCharacterSet));
    r103 = DYMsg(r101, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r102);
    if (r103) goto label_0x0a0244;
    r104 = DYMsg(overlayDidSelectChatItem, @selector(identifier));

label_0x0a0244: ;
    r105 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://im/chat?conversation_id=%@");
    if (!(r103 == 0)) goto label_0x0a0274;

label_0x0a0274: ;
    r106 = DYMsg(self, @selector(openURLWithAWERouter:), r105);
    if ((r106 & 1)) goto label_0x0a02d4;

label_0x0a028c: ;
    r107 = DYMsg(overlayDidSelectChatItem, @selector(title));
    r108 = DYMsg(overlayDidSelectChatItem, @selector(identifier));
    r109 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapChat] Failed to open %@ (id=%@, resolvedIP=%@)");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0a02f8;
    return;

label_0x0a02f8: ;
    if (w1 != 1) goto label_0x0a0310;
    r110 = DYCallSDK(objc_begin_catch);
    r111 = DYCallSDK(objc_end_catch, r110);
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
    r1 = DYMsg(overlayDidSelectSkylightAvatar, @selector(displayName));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapAvatar] Tapped wave friend: %@");
    r3 = DYMsg(overlayDidSelectSkylightAvatar, @selector(nativeModel));
    r4 = DYMsg(objc_getClass("TKKSChatItem"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"[TapAvatar] Tapped wave friend: %@");
    r6 = DYMsg(overlayDidSelectSkylightAvatar, @selector(nativeModel));
    if (!(r5 & 1)) goto label_0x0a03a4;
    goto label_0x0a04b4;

label_0x0a03a4: ;
    if (!r6) goto label_0x0a03dc;
    r7 = DYMsg(overlayDidSelectSkylightAvatar, @selector(nativeModel));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r7, @"invokeSelectAction");
    if ((r8 & 1)) goto label_0x0a04bc;
    r9 = DYMsg(self, @selector(overlayView));
    r10 = DYMsg(r9, @selector(store));
    r11 = DYMsg(r10, @selector(allItems));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r12) goto label_0x0a04b8;

label_0x0a042c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a043c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(overlayDidSelectSkylightAvatar, @selector(displayName));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x0a0494;
    r16 = DYMsg((*DYVal(v8))[0], @selector(title));
    r17 = DYMsg(overlayDidSelectSkylightAvatar, @selector(displayName));
    r18 = DYMsg(r16, @selector(isEqualToString:), r17);
    if (r18) goto label_0x0a04b0;
    goto label_0x0a0498;
    if ((0 + 1) < r12) goto label_0x0a0430;
    r19 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r19) goto label_0x0a042c;
    goto label_0x0a04b8;

label_0x0a04b4: ;
    r20 = DYMsg(v0, @selector(overlayDidSelectChatItem:), v2);
    if (stack_chk_guard != v8) goto label_0x0a04d0;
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
    r1 = DYMsg(self, @selector(resolveSkylightCollectionView));
    if (!collectionView) goto label_0x0a0510;
    *collectionView = r1;

label_0x0a0510: ;
    if (!r1) goto label_0x0a05f0;
    r2 = DYMsg(self, @selector(resolveSkylightDataSourceForCollectionView:), r1);
    r3 = DYCallSDK(NSSelectorFromString, @"indexPathForItemIdentifier:", r1);
    r4 = DYCallSDK(NSSelectorFromString, @"itemIdentifierForIndexPath:", r1);
    r5 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeCellVM));
    if (!r5) goto label_0x0a08b4;
    r6 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeModel));
    if (!r6) goto label_0x0a08b4;
    r7 = DYMsg(nativeSkylightIndexPathForItem, @selector(isSystemShortcut));
    if ((r7 & 1)) goto label_0x0a0574;
    r8 = hook_or_fn_0x0a4e78(nativeSkylightIndexPathForItem, r1);
    if (!r8) goto label_0x0a08b4;

label_0x0a0574: ;
    r9 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeIndexPath));
    r10 = DYCallSDK(objc_opt_respondsToSelector, r2, r3);
    if (!(r10 & 1)) goto label_0x0a05f8;
    r11 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeCellVM));
    r12 = DYMsg(r2, r3, r11);
    r13 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, r11);
    if (!(r14 & 1)) goto label_0x0a0600;
    r15 = DYMsg(r12, @selector(length));
    if (r15 != 2) goto label_0x0a0600;
    goto label_0x0a0604;

label_0x0a05f0: ;
    goto label_0x0a08bc;

label_0x0a05f8: ;
    goto label_0x0a0608;

label_0x0a0600: ;

label_0x0a0608: ;
    r16 = DYMsg(objc_getClass("NSIndexPath"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r12, r16);
    if (!(r17 & 1)) goto label_0x0a087c;
    r18 = DYMsg(r12, @selector(length));
    if (r18 != 2) goto label_0x0a087c;
    r19 = DYMsg(r12, @selector(section));
    if (((r19 >> 63) & 1)) goto label_0x0a087c;
    r20 = DYMsg(r12, @selector(section));
    r21 = DYMsg(r1, @selector(numberOfSections));
    if (r20 >= r21) goto label_0x0a087c;
    r22 = DYMsg(r12, @selector(item));
    if (((r22 >> 63) & 1)) goto label_0x0a087c;
    r23 = DYMsg(r12, @selector(item));
    r24 = DYMsg(r12, @selector(section));
    r25 = DYMsg(r1, @selector(numberOfItemsInSection:), r24);
    if (r23 >= r25) goto label_0x0a087c;
    r26 = DYCallSDK(objc_opt_respondsToSelector, r2, 0, r24);
    if (!(r26 & 1)) goto label_0x0a06c4;
    r27 = DYMsg(r2, 0, r12);
    r28 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeCellVM));
    r29 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeModel));
    r30 = hook_or_fn_0x0a58d0(r27, r28, r29);
    if ((r30 & 1)) goto label_0x0a0864;
    goto label_0x0a087c;

label_0x0a06c4: ;
    if (!r30) goto label_0x0a06d8;
    r31 = DYCallSDK(NSSelectorFromString, @"snapshot");
    r32 = DYCallSDK(objc_opt_respondsToSelector, r2, r31);
    if (!(r32 & 1)) goto label_0x0a0864;

label_0x0a06d8: ;
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"snapshot"]);
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r33, @[@"sectionIdentifiers"]);
    r35 = DYCallSDK(NSSelectorFromString, @"itemIdentifiersInSectionWithIdentifier:", r33, @[@"sectionIdentifiers"]);
    r36 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r34, r36, r33, @[@"sectionIdentifiers"]);
    if (!(r37 & 1)) goto label_0x0a0810;
    r38 = DYCallSDK(objc_opt_respondsToSelector, r33, r35, r33, @[@"sectionIdentifiers"]);
    if (!(r38 & 1)) goto label_0x0a0810;
    r39 = DYMsg(r12, @selector(section));
    r40 = DYMsg(r34, @selector(count));
    if (r39 >= r40) goto label_0x0a0874;
    r41 = DYMsg(r12, @selector(section));
    r42 = DYMsg(r34, @selector(objectAtIndexedSubscript:), r41);
    r43 = DYMsg(r33, r35, r42);
    r44 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r43, r44, r42, @[@"sectionIdentifiers"]);
    if (!(r45 & 1)) goto label_0x0a0870;
    r46 = DYMsg(r12, @selector(item));
    r47 = DYMsg(r43, @selector(count));
    if (r46 >= r47) goto label_0x0a0870;
    r48 = DYMsg(r12, @selector(item));
    r49 = DYMsg(r43, @selector(objectAtIndexedSubscript:), r48);
    r50 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeCellVM));
    r51 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeModel));
    r52 = hook_or_fn_0x0a58d0(r49, r50, r51, @[@"sectionIdentifiers"]);
    if ((r52 & 1)) goto label_0x0a085c;
    goto label_0x0a0874;

label_0x0a0810: ;
    if ((r51 & 1)) goto label_0x0a085c;
    r53 = DYMsg(r1, @selector(cellForItemAtIndexPath:), r12);
    r54 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeCellVM));
    r55 = DYMsg(nativeSkylightIndexPathForItem, @selector(nativeModel));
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
    r57 = DYCallSDK(objc_begin_catch);
    r58 = DYCallSDK(objc_end_catch, r57);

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
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = DYMsg(self, @selector(messageTabVC));
    r3 = DYMsg(r2, @selector(navigationController));
    if (!r3) goto label_0x0a0938;
    goto label_0x0a095c;

label_0x0a0938: ;
    r4 = DYMsg(self, @selector(chatListVC));
    r5 = DYMsg(r4, @selector(navigationController));
    r6 = DYMsg(r5, @selector(viewControllers));
    r7 = DYMsg(r6, @selector(count));
    r8 = DYMsg(r1, @selector(appendFormat:), @"nav=%lu|");
    r9 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r10 = DYMsg(r9, @selector(connectedScenes));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r11) goto label_0x0a0b64;

label_0x0a09e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a09f8;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x0a09f8: ;
    r13 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x0a0b4c;
    r15 = DYMsg(v8[0], @selector(windows));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r16) goto label_0x0a0b3c;

label_0x0a0a3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a0a4c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x0a0a4c: ;
    r18 = DYMsg(v8[0], @selector(rootViewController));
    if (!r18) goto label_0x0a0a84;
    r19 = DYMsg(r18, @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19);
    goto label_0x0a0a8c;

label_0x0a0a84: ;
    r21 = DYMsg(v8[0], @selector(isHidden));
    r22 = DYMsg(r1, @selector(appendFormat:), @"%@:%d");
    if (!r18) goto label_0x0a0aac;

label_0x0a0aac: ;
    r23 = DYMsg(r18, @selector(presentedViewController));
    if (!r23) goto label_0x0a0b0c;

label_0x0a0ac4: ;
    if (0 > 5) goto label_0x0a0b0c;
    r24 = DYMsg(r23, @selector(class));
    r25 = DYCallSDK(NSStringFromClass, r24);
    r26 = DYMsg(r1, @selector(appendFormat:), @">%@");
    r27 = DYMsg(r23, @selector(presentedViewController));
    if (r27) goto label_0x0a0ac4;

label_0x0a0b0c: ;
    r28 = DYMsg(r1, @selector(appendString:), @"|");
    if ((0 + 1) < r16) goto label_0x0a0a40;
    r29 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r29) goto label_0x0a0a3c;
    if ((0 + 1) < (*DYVal(v8))) goto label_0x0a09ec;
    r30 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r30) goto label_0x0a09e4;
    if (stack_chk_guard != v8) goto label_0x0a0b80;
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
    r2 = DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(new));
    r3 = DYMsg(dailyStoryStillMatches, @selector(uid));
    r4 = DYMsg(r2, @selector(setUid:), r3);
    r5 = DYMsg(dailyStoryStillMatches, @selector(secUid));
    r6 = DYMsg(r2, @selector(setSecUid:), r5);
    r7 = DYMsg(dailyStoryStillMatches, @selector(nativeModel));
    r8 = DYMsg(r2, @selector(setNativeModel:), r7);
    r9 = DYMsg(dailyStoryStillMatches, @selector(nativeCellVM));
    r10 = DYMsg(r2, @selector(setNativeCellVM:), r9);
    r11 = DYMsg(self, @selector(readStoryStateForItem:), r2);
    r12 = DYMsg(r2, @selector(hasStory));
    if (!r12) goto label_0x0a0c80;
    r13 = DYMsg(dailyStoryStillMatches, @selector(storyID));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x0a0c88;
    r15 = DYMsg(r2, @selector(storyID));
    r16 = DYMsg(dailyStoryStillMatches, @selector(storyID));
    r17 = DYMsg(r15, @selector(isEqualToString:), r16);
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
    r1 = DYMsg(self, @selector(nativeSkylightIndexPathForItem:collectionView:), tkks_selectNativeSkylightItem, (v29 - 0x60));
    if (!v20) goto label_0x0a0e70;
    if (!r1) goto label_0x0a0e70;
    r2 = DYMsg(r1, @selector(section));
    if (((r2 >> 63) & 1)) goto label_0x0a0e70;
    r3 = DYMsg(r1, @selector(item));
    if (((r3 >> 63) & 1)) goto label_0x0a0e70;
    r4 = DYMsg(r1, @selector(section));
    r5 = DYMsg(v20, @selector(numberOfSections));
    if (r4 >= r5) goto label_0x0a0ed4;
    r6 = DYMsg(r1, @selector(item));
    r7 = DYMsg(r1, @selector(section));
    r8 = DYMsg(v20, @selector(numberOfItemsInSection:), r7);
    if (r6 >= r8) goto label_0x0a0ed4;
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!v20) goto label_0x0a0f04;

label_0x0a0d80: ;
    if (0 > 3) goto label_0x0a0f04;
    r12 = DYMsg(self, @selector(messageTabVC));
    r13 = DYMsg(r12, @selector(view));
    if (v20 == r13) goto label_0x0a0efc;
    r14 = DYMsg(self, @selector(chatListVC));
    r15 = DYMsg(r14, @selector(view));
    if (v20 == r15) goto label_0x0a0f04;
    r16 = DYMsg(r9, @selector(addObject:), v20);
    r17 = DYMsg(v20, @selector(isHidden));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r17);
    r19 = DYMsg(r10, @selector(addObject:), r18);
    r20 = DYMsg(v20, @selector(isUserInteractionEnabled));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r20);
    r22 = DYMsg(r11, @selector(addObject:), r21);
    r23 = DYMsg(v20, @selector(setHidden:), 0);
    r24 = DYMsg(v20, @selector(setUserInteractionEnabled:), 1);
    r25 = DYMsg(v20, @selector(superview));
    if (!r25) goto label_0x0a0f04;
    goto label_0x0a0d80;
    r26 = DYMsg(tkks_selectNativeSkylightItem, @selector(dailyCardOrigin));
    if (!r26) goto label_0x0a0ed4;
    r27 = DYMsg(tkks_selectNativeSkylightItem, @selector(nativeIndexPath));
    if (r27) goto label_0x0a0ed0;
    r28 = DYMsg(tkks_selectNativeSkylightItem, @selector(isSystemShortcut));
    if ((r28 & 1)) goto label_0x0a0ed0;
    r29 = DYMsg(tkks_selectNativeSkylightItem, @selector(isLive));
    if ((r29 & 1)) goto label_0x0a0ed0;
    r30 = hook_or_fn_0x0a4e78(tkks_selectNativeSkylightItem, 1);
    if (!r30) goto label_0x0a0ed0;
    r31 = DYMsg(tkks_selectNativeSkylightItem, @selector(hasStory));
    if (!(r31 & 1)) goto label_0x0a0ebc;
    r32 = DYMsg(r15, @selector(dailyStoryStillMatches:), tkks_selectNativeSkylightItem);
    if (!r32) goto label_0x0a0ed4;

label_0x0a0ebc: ;
    r33 = hook_or_fn_0x0a50e8(0, tkks_selectNativeSkylightItem);
    goto label_0x0a0ed8;

label_0x0a0ed4: ;
    return 0;
    r34 = DYMsg(v20, @selector(cellForItemAtIndexPath:), r1);
    if (r34) goto label_0x0a0fa8;
    r35 = DYMsg(self, @selector(isNativeSkylightScrolling));
    if (!(r35 & 1)) goto label_0x0a0f80;
    goto label_0x0a0fa8;
    r36 = DYMsg(v20, @selector(scrollToItemAtIndexPath:atScrollPosition:animated:), r1, 16, 0);
    r37 = DYMsg(v20, @selector(layoutIfNeeded));
    r38 = DYMsg(v20, @selector(cellForItemAtIndexPath:), r1);

label_0x0a0fa8: ;
    r39 = DYMsg(self, @selector(nativeSkylightIndexPathForItem:collectionView:), tkks_selectNativeSkylightItem, &local_0x70);
    if (0 != v20) goto label_0x0a153c;
    r40 = DYMsg(r1, @selector(isEqual:), r39);
    if (!r40) goto label_0x0a153c;
    r41 = DYMsg(v20, @selector(cellForItemAtIndexPath:), r39);
    if (!r41) goto label_0x0a1080;
    r42 = DYMsg(v20, @selector(indexPathForCell:), r41);
    r43 = DYMsg(r42, @selector(isEqual:), r39);
    if (!r43) goto label_0x0a108c;
    r44 = hook_or_fn_0x0a56dc(r41, r39, &local_0x70);
    if (!r44) goto label_0x0a1094;
    r45 = DYMsg(tkks_selectNativeSkylightItem, @selector(nativeCellVM));
    r46 = DYMsg(tkks_selectNativeSkylightItem, @selector(nativeModel));
    r47 = hook_or_fn_0x0a575c(r41, r45, r46, &local_0x70);
    goto label_0x0a1098;

label_0x0a1080: ;
    goto label_0x0a10a0;

label_0x0a108c: ;
    goto label_0x0a109c;

label_0x0a1094: ;

label_0x0a10a0: ;
    r48 = DYMsg(r47, @selector(contentView));
    r49 = hook_or_fn_0x0a57a8(r48, 6);
    if (!r49) goto label_0x0a10d8;
    r50 = DYMsg(tkks_selectNativeSkylightItem, @selector(isLive));
    if ((r50 & 1)) goto label_0x0a10d8;
    r51 = DYMsg(tkks_selectNativeSkylightItem, @selector(hasStory));
    r52 = DYMsg(tkks_selectNativeSkylightItem, @selector(isLive));
    if ((r52 & 1)) goto label_0x0a10ec;
    r53 = DYMsg(tkks_selectNativeSkylightItem, @selector(isSystemShortcut));
    if (!(v8 & 1)) goto label_0x0a1150;

label_0x0a10ec: ;
    if (!(1 & 1)) goto label_0x0a153c;

label_0x0a10f0: ;
    r54 = DYMsg(v20, @selector(delegate));
    r55 = DYCallSDK(objc_opt_respondsToSelector, r54, @selector(collectionView:didSelectItemAtIndexPath:));
    if ((r55 & 1)) goto label_0x0a112c;
    r56 = DYMsg(self, @selector(skylightViewComponent));

label_0x0a112c: ;
    r57 = DYCallSDK(objc_opt_respondsToSelector, r56, @selector(collectionView:didSelectItemAtIndexPath:));
    if (!(r57 & 1)) goto label_0x0a1148;
    r58 = DYMsg(r56, @selector(collectionView:didSelectItemAtIndexPath:), v20, r1);
    goto label_0x0a1540;
    r59 = DYMsg(tkks_selectNativeSkylightItem, @selector(hasStory));
    if (!r59) goto label_0x0a116c;
    r60 = DYMsg(r56, @selector(dailyStoryStillMatches:), tkks_selectNativeSkylightItem);
    if ((v8 & 1)) goto label_0x0a1170;
    goto label_0x0a153c;

label_0x0a116c: ;
    if (!1) goto label_0x0a153c;
    r61 = DYMsg(tkks_selectNativeSkylightItem, @selector(hasStory));
    if ((r61 & 1)) goto label_0x0a1180;
    r62 = DYMsg(tkks_selectNativeSkylightItem, @selector(dailyCardOrigin));
    if (!r62) goto label_0x0a129c;

label_0x0a1180: ;
    r63 = hook_or_fn_0x0a56dc(r47);
    if (!r63) goto label_0x0a1294;
    r64 = DYMsg(tkks_selectNativeSkylightItem, @selector(storyID));
    r65 = DYMsg(r64, @selector(length));
    if (!r65) goto label_0x0a1294;
    r66 = DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(new));
    r67 = DYMsg(tkks_selectNativeSkylightItem, @selector(uid));
    r68 = DYMsg(r66, @selector(setUid:), r67);
    r69 = DYMsg(tkks_selectNativeSkylightItem, @selector(secUid));
    r70 = DYMsg(r66, @selector(setSecUid:), r69);
    r71 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r63, @[@"model"]);
    r72 = DYMsg(r66, @selector(setNativeModel:), ((r71 == 0) ? DYVal(r63 ) : DYVal(r71)));
    r73 = DYMsg(r66, @selector(setNativeCellVM:), r63);
    r74 = DYMsg(r56, @selector(readStoryStateForItem:), r66);
    r75 = DYMsg(r66, @selector(storyID));
    r76 = DYMsg(r75, @selector(length));
    if (!r76) goto label_0x0a12a8;
    r77 = DYMsg(r66, @selector(storyID));
    r78 = DYMsg(tkks_selectNativeSkylightItem, @selector(storyID));
    r79 = DYMsg(r77, @selector(isEqualToString:), r78);
    goto label_0x0a12ac;
    goto label_0x0a12b4;

label_0x0a129c: ;
    goto label_0x0a1524;

label_0x0a12b4: ;
    r80 = DYMsg(tkks_selectNativeSkylightItem, @selector(nativeModel));
    r81 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r80, @[@"momentColorRingInfo"]);
    if (!r81) goto label_0x0a1380;
    r82 = hook_or_fn_0x0a4708(r81, @[@"uid", @"userID", @"userId", @"authorUID", @"authorUid"], r80, @[@"momentColorRingInfo"]);
    r83 = hook_or_fn_0x0a4708(r81, @[@"secUid", @"secUserID"], r80, @[@"momentColorRingInfo"]);
    r84 = DYMsg(r82, @selector(length));
    if (!r84) goto label_0x0a1394;
    r85 = DYMsg(tkks_selectNativeSkylightItem, @selector(uid));
    r86 = DYMsg(r85, @selector(length));
    if (!r86) goto label_0x0a139c;
    r87 = DYMsg(tkks_selectNativeSkylightItem, @selector(uid));
    r88 = DYMsg(r82, @selector(isEqualToString:), r87);
    if (!(r88 & 1)) goto label_0x0a13fc;
    goto label_0x0a13a0;

label_0x0a1380: ;
    if ((1 & 1)) goto label_0x0a1480;

label_0x0a1388: ;
    goto label_0x0a151c;

label_0x0a1394: ;
    goto label_0x0a13a0;

label_0x0a139c: ;
    r89 = DYMsg(r83, @selector(length));
    if (!r89) goto label_0x0a13ec;
    r90 = DYMsg(tkks_selectNativeSkylightItem, @selector(secUid));
    r91 = DYMsg(r90, @selector(length));
    if (!r91) goto label_0x0a1408;
    r92 = DYMsg(tkks_selectNativeSkylightItem, @selector(secUid));
    r93 = DYMsg(r83, @selector(isEqualToString:), r92);
    goto label_0x0a1410;

label_0x0a13ec: ;
    if (0) goto label_0x0a1418;
    goto label_0x0a141c;
    goto label_0x0a1424;

label_0x0a1410: ;
    if (!(0 & 1)) goto label_0x0a141c;

label_0x0a141c: ;
    if (!r84) goto label_0x0a1428;
    r94 = DYMsg(tkks_selectNativeSkylightItem, @selector(dailyCardOrigin));
    if ((r94 & 1)) goto label_0x0a1460;
    r95 = hook_or_fn_0x0a4654(r81, 0);
    if (!r95) goto label_0x0a1498;
    r96 = hook_or_fn_0x0a48b4(r81, tkks_selectNativeSkylightItem);
    if (!(r96 & 1)) goto label_0x0a1498;

label_0x0a1460: ;
    if (!(1 & 1)) goto label_0x0a1388;
    r97 = DYMsg(tkks_selectNativeSkylightItem, @selector(dailyCardOrigin));
    if (!r97) goto label_0x0a14b0;
    r98 = hook_or_fn_0x0a50e8(r47, tkks_selectNativeSkylightItem);
    goto label_0x0a14b4;
    goto label_0x0a151c;

label_0x0a14b0: ;

label_0x0a14b4: ;
    if (!r47) goto label_0x0a151c;
    if ((0 & 1)) goto label_0x0a151c;
    r99 = DYMsg(tkks_selectNativeSkylightItem, @selector(hasStory));
    if (!r99) goto label_0x0a1514;
    r100 = DYMsg(r56, @selector(nativeSkylightView));
    r101 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r100, @[@"skylightInterface"]);
    if (!r101) goto label_0x0a1568;
    goto label_0x0a157c;

label_0x0a1514: ;

label_0x0a1524: ;
    if ((0 & 1)) goto label_0x0a1540;
    if ((0 & 1)) goto label_0x0a1540;
    r102 = DYMsg(tkks_selectNativeSkylightItem, @selector(dailyCardOrigin));
    if ((r102 & 1)) goto label_0x0a10f0;
    r103 = DYMsg(tkks_selectNativeSkylightItem, @selector(hasStory));
    if (!(r103 & 1)) goto label_0x0a10f0;

label_0x0a153c: ;
    if (!(0 & 1)) goto label_0x0a163c;
    r104 = DYCallSDK(dispatch_time, 0, 0x1dcd6500);
    r105 = DYCallSDK(dispatch_after, r104, dispatch_main_q, &local_0x78);
    goto label_0x0a1648;

label_0x0a1568: ;
    r106 = DYMsg(self, @selector(skylightViewComponent));
    r107 = hook_or_fn_0x0a4acc(r106, @"handleStory25ColorRingSelecteCollectionViewCell:", r47);
    if (!(r107 & 1)) goto label_0x0a15ac;
    goto label_0x0a14a4;
    r108 = DYMsg(tkks_selectNativeSkylightItem, @selector(dailyCardOrigin));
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
    r110 = DYCallSDK(objc_begin_catch, r109, @"didTapAvatar", 0);
    r111 = DYCallSDK(objc_end_catch, r110, @"didTapAvatar", 0);
    goto label_0x0a0fa8;

label_0x0a162c: ;
    if (w1 != 1) goto label_0x0a1670;
    r112 = DYCallSDK(objc_begin_catch);
    r113 = DYCallSDK(objc_end_catch, r112);

label_0x0a163c: ;
    return (DYVal(&local_0x78[0x10]))(&local_0x78);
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
    r1 = DYMsg(self, @selector(tkks_selectNativeSkylightItem:), openDailyStoryForSkylightItem);
    if (!(r1 & 1)) goto label_0x0a16a0;
    goto label_0x0a1934;
    r2 = DYMsg(self, @selector(dailyStoryStillMatches:), openDailyStoryForSkylightItem);
    if (!r2) goto label_0x0a176c;
    r3 = DYMsg(openDailyStoryForSkylightItem, @selector(nativeModel));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"momentColorRingInfo"]);
    r5 = hook_or_fn_0x0a4654(r4, 0, r3, @[@"momentColorRingInfo"]);
    r6 = DYMsg(self, @selector(dailyMomentController));
    r7 = DYCallSDK(NSSelectorFromString, @"canResponseSelectCellWithRingInfo:", 0, r3, @[@"momentColorRingInfo"]);
    r8 = hook_or_fn_0x0a4708(r5, @[@"uid", @"userID", @"userId", @"authorUid", @"authorUID"], r3, @[@"momentColorRingInfo"]);
    r9 = DYMsg(openDailyStoryForSkylightItem, @selector(uid));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x0a1774;
    r11 = DYMsg(openDailyStoryForSkylightItem, @selector(uid));
    r12 = DYMsg(r8, @selector(isEqualToString:), r11);
    if (!(r12 & 1)) goto label_0x0a1778;
    goto label_0x0a1878;

label_0x0a176c: ;
    goto label_0x0a1934;

label_0x0a1774: ;
    goto label_0x0a177c;

label_0x0a1778: ;

label_0x0a177c: ;
    r13 = DYMsg(openDailyStoryForSkylightItem, @selector(secUid));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x0a17d8;
    r15 = hook_or_fn_0x0a4708(r5, @[@"secUid", @"secUserID"]);
    r16 = DYMsg(openDailyStoryForSkylightItem, @selector(secUid));
    r17 = DYMsg(r15, @selector(isEqualToString:), r16);
    if (!(r17 & 1)) goto label_0x0a17e0;
    goto label_0x0a185c;

label_0x0a17d8: ;
    goto label_0x0a17e4;

label_0x0a17e0: ;

label_0x0a17e4: ;
    r18 = DYMsg(openDailyStoryForSkylightItem, @selector(storyID));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x0a184c;
    r20 = hook_or_fn_0x0a4814(r5);
    r21 = DYMsg(openDailyStoryForSkylightItem, @selector(storyID));
    r22 = DYMsg(r20, @selector(isEqualToString:), r21);
    goto label_0x0a1854;

label_0x0a1854: ;
    if (!r14) goto label_0x0a1864;
    if (!r10) goto label_0x0a1870;
    if (!(0 & 1)) goto label_0x0a18b8;
    r23 = hook_or_fn_0x0a48b4(0, openDailyStoryForSkylightItem);
    if (!r23) goto label_0x0a18b8;
    r24 = DYCallSDK(objc_opt_respondsToSelector, r20, 0);
    if (!(r24 & 1)) goto label_0x0a189c;
    r25 = hook_or_fn_0x0a4a1c(r20, 0);
    if (!r25) goto label_0x0a18b8;

label_0x0a189c: ;
    r26 = hook_or_fn_0x0a4acc(r20, @"didSelectMomentColorRing:", 0);
    if (!(r26 & 1)) goto label_0x0a18b8;
    goto label_0x0a1928;

label_0x0a18b8: ;
    r27 = DYMsg(openDailyStoryForSkylightItem, @selector(storyID));
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x0a18d8;
    goto label_0x0a1924;

label_0x0a18d8: ;
    r29 = DYMsg(openDailyStoryForSkylightItem, @selector(uid));
    r30 = hook_or_fn_0x0a4588(r29);
    if (!r30) goto label_0x0a1944;
    r31 = DYMsg(openDailyStoryForSkylightItem, @selector(uid));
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
    r1 = DYMsg(self, @selector(overlayView));
    r2 = DYMsg(r1, @selector(store));
    r3 = DYMsg(r2, @selector(allItems));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r4) goto label_0x0a1a44;

label_0x0a19c0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0a19d0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x0a1a28;
    r8 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r9 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r10 = DYMsg(r8, @selector(isEqualToString:), r9);
    if ((r10 & 1)) goto label_0x0a1a4c;
    goto label_0x0a1a2c;
    if ((0 + 1) < r4) goto label_0x0a19c4;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r11) goto label_0x0a19c0;
    goto label_0x0a1a58;
    if ((*DYVal(v8))[0]) goto label_0x0a1bf8;

label_0x0a1a58: ;
    r12 = DYMsg(openPrivateChatForSkylightItem, @selector(uid));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x0a1c30;
    r14 = DYMsg(self, @selector(overlayView));
    r15 = DYMsg(r14, @selector(store));
    r16 = DYMsg(r15, @selector(allItems));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r17) goto label_0x0a1bd4;

label_0x0a1ac4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a1ad8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x0a1ad8: ;
    r19 = DYMsg(v8[0], @selector(category));
    if (r19) goto label_0x0a1bbc;
    r20 = DYMsg(v8[0], @selector(identifier));
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x0a1bb8;
    r22 = DYMsg(v8[0], @selector(identifier));
    r23 = hook_or_fn_0x0a43a8(r22);
    r24 = DYMsg(openPrivateChatForSkylightItem, @selector(uid));
    r25 = DYMsg(r23, @selector(isEqualToString:), r24);
    if ((r25 & 1)) goto label_0x0a1bdc;
    r26 = DYMsg(v8[0], @selector(identifier));
    r27 = DYMsg(openPrivateChatForSkylightItem, @selector(uid));
    r28 = DYMsg(r26, @selector(isEqualToString:), r27);
    if ((r28 & 1)) goto label_0x0a1bec;
    goto label_0x0a1bbc;
    if ((0 + 1) < r17) goto label_0x0a1acc;
    r29 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r29) goto label_0x0a1ac4;
    goto label_0x0a1c30;
    if (!v8[0]) goto label_0x0a1c30;

label_0x0a1bf8: ;
    r30 = DYMsg(self, @selector(overlayDidSelectChatItem:), v8[0]);
    r31 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r32 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Opened chat via matched chatList item (%@)");
    goto label_0x0a230c;

label_0x0a1c30: ;
    r33 = DYMsg(openPrivateChatForSkylightItem, @selector(uid));
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x0a1c50;
    goto label_0x0a1c9c;

label_0x0a1c50: ;
    r35 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x0a1c9c;
    r37 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r38 = hook_or_fn_0x0a43a8(r37);
    r39 = DYMsg(r38, @selector(length));
    if (r39) goto label_0x0a1d74;
    r40 = DYMsg(openPrivateChatForSkylightItem, @selector(nativeModel));
    if (!r40) goto label_0x0a1d74;
    r41 = DYMsg(openPrivateChatForSkylightItem, @selector(nativeModel));
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r41, @[@"friendInfoModel"]);
    r43 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r42, @[@"user", @"imUser"]);
    r44 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r42, @[@"uid", @"userID"]);
    if (r44) goto label_0x0a1d54;
    r45 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r43, @[@"uid", @"userID"]);
    if (r44) goto label_0x0a1d64;
    goto label_0x0a1d78;

label_0x0a1d74: ;
    r46 = DYMsg(self, @selector(messageTabVC));
    if (!r46) goto label_0x0a1d9c;
    goto label_0x0a1db0;

label_0x0a1d9c: ;
    r47 = DYMsg(self, @selector(chatListVC));
    r48 = DYMsg(openPrivateChatForSkylightItem, @selector(nativeModel));
    if (!r48) goto label_0x0a1e0c;
    r49 = DYMsg(openPrivateChatForSkylightItem, @selector(nativeModel));
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r49, @[@"friendInfoModel"]);
    goto label_0x0a1e10;

label_0x0a1e0c: ;
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), 0, @[@"isGroupChat"], 0);
    if (!DYCallSDK(NSClassFromString, @"AWEIMTransferUtility")) goto label_0x0a1eb8;
    if ((r51 & 1)) goto label_0x0a1eb8;
    r52 = DYMsg(r38, @selector(length));
    if (!r52) goto label_0x0a1ebc;
    r53 = DYCallSDK(NSSelectorFromString, @"transferToMessageVCWithUid:nickname:alias:fromVC:ext:completion:", 0, @[@"isGroupChat"]);
    r54 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEIMTransferUtility"), r53, 0, @[@"isGroupChat"]);
    if (!(r54 & 1)) goto label_0x0a2048;
    r55 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r56 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMTransferUtility"), r53, r38);
    r57 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    goto label_0x0a20b8;

label_0x0a1eb8: ;
    if (!r57) goto label_0x0a1f6c;

label_0x0a1ebc: ;
    r58 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r59 = DYMsg(r58, @selector(length));
    if (!r59) goto label_0x0a1f6c;
    r60 = DYCallSDK(NSSelectorFromString, @"transferToMessageVCWithConversationID:conversationType:fromVC:extension:completion:");
    r61 = DYCallSDK(objc_opt_respondsToSelector, r57, r60);
    if (!(r61 & 1)) goto label_0x0a1f6c;
    r62 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r63 = DYMsg(r57, r60, r62);
    r64 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r65 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r66 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Opened chat via objc_getClass("AWEIMTransferUtility") cid=%@ type=%lu (%@)");
    goto label_0x0a2300;

label_0x0a1f6c: ;
    r67 = DYMsg(self, @selector(skylightInteractComponent));
    if (!r67) goto label_0x0a1f94;
    goto label_0x0a1fcc;

label_0x0a1f94: ;
    r68 = DYMsg(self, @selector(skylightViewComponent));
    r69 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r68, @[@"interactInterface"]);
    if (!r69) goto label_0x0a20c4;

label_0x0a1fcc: ;
    r70 = DYMsg(openPrivateChatForSkylightItem, @selector(nativeModel));
    if (!r70) goto label_0x0a20c8;
    r71 = DYCallSDK(NSSelectorFromString, @"didSelectedChatWithModel:cell:");
    r72 = DYCallSDK(objc_opt_respondsToSelector, r69, r71);
    if (!(r72 & 1)) goto label_0x0a20c8;
    r73 = DYMsg(openPrivateChatForSkylightItem, @selector(nativeModel));
    r74 = DYMsg(r69, r71, r73);
    r75 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r76 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Opened chat via didSelectedChatWithModel: (%@)");
    goto label_0x0a22f4;

label_0x0a2048: ;
    r77 = DYCallSDK(NSSelectorFromString, @"transferToMessageVCWithUid:nickname:alias:isCompanyProfile:fromVC:showKeyboard:");
    r78 = DYCallSDK(objc_opt_respondsToSelector, r69, r77);
    if (!(r78 & 1)) goto label_0x0a1ebc;
    r79 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r80 = DYMsg(r69, r77, r38);
    r81 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r82 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Opened chat via objc_getClass("AWEIMTransferUtility")(kbd) uid=%@ (%@)");
    goto label_0x0a2304;

label_0x0a20c4: ;
    r83 = DYMsg(r38, @selector(length));
    if (!r83) goto label_0x0a21b4;
    r84 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLQueryAllowedCharacterSet));
    r85 = DYMsg(r38, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r84);
    r86 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://chat/message?uid=%@");
    r87 = DYMsg(self, @selector(openURLWithAWERouter:), r86);
    if (!r87) goto label_0x0a2144;
    goto label_0x0a2174;

label_0x0a2144: ;
    r88 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://chatting/message?uid=%@");
    r89 = DYMsg(self, @selector(openURLWithAWERouter:), r88);
    if (!r89) goto label_0x0a21a8;
    r90 = DYMsg(openPrivateChatForSkylightItem, @selector(displayName));
    r91 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Opened chat via objc_getClass("AWERouter") uid (%@)");
    goto label_0x0a22f8;

label_0x0a21b4: ;
    r92 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r93 = DYMsg(r92, @selector(length));
    if (!r93) goto label_0x0a2224;
    r94 = DYMsg(openPrivateChatForSkylightItem, @selector(conversationID));
    r95 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLQueryAllowedCharacterSet));
    r96 = DYMsg(r94, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r95);
    if (!r96) goto label_0x0a2230;
    goto label_0x0a2248;

label_0x0a2224: ;
    goto label_0x0a2304;

label_0x0a2230: ;
    r97 = DYMsg(v8, @selector(conversationID));
    r98 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"aweme://chat/message?cid=%@");
    r99 = DYMsg(self, @selector(openURLWithAWERouter:), r98);
    if (!r99) goto label_0x0a2294;
    goto label_0x0a22cc;

label_0x0a2294: ;
    r100 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"aweme://im/chat?conversation_id=%@");
    r101 = DYMsg(0, @selector(openURLWithAWERouter:), r100);
    if (!r101) goto label_0x0a2330;
    r102 = DYMsg(v8, @selector(displayName));
    r103 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Opened chat via objc_getClass("AWERouter") cid (%@)");

label_0x0a22f4: ;

label_0x0a22f8: ;

label_0x0a2300: ;
    if (stack_chk_guard != v8) goto label_0x0a2338;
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
    r1 = DYMsg(self, @selector(refreshExternalDaily));
    r2 = DYMsg(self, @selector(dailySyncNotice));
    r3 = DYMsg(r2, @selector(superview));
    if (!r3) goto label_0x0a2398;
    return;

label_0x0a2398: ;
    r4 = DYMsg(self, @selector(overlayView));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x0a2528;
    r6 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r7 = DYMsg(r6, @selector(setText:), @"正在同步日常，请稍后重试");
    r8 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r9 = DYMsg(r6, @selector(setTextColor:), r8);
    r10 = DYMsg(r6, @selector(setTextAlignment:), 1);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r12 = DYMsg(r6, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r11, v3);
    r14 = DYMsg(r6, @selector(setFont:), r13);
    r15 = DYMsg(r6, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerRadius:), 17);
    r17 = DYMsg(r6, @selector(setClipsToBounds:), 1);
    r18 = DYMsg(r6, @selector(setUserInteractionEnabled:), 0);
    r19 = DYMsg(self, @selector(overlayView));
    r20 = DYMsg(r19, @selector(bounds));
    r21 = DYCallSDK(CGRectGetMidX, r20, 0);
    r22 = DYMsg(self, @selector(overlayView));
    r23 = DYMsg(r22, @selector(bounds));
    r24 = DYCallSDK(CGRectGetMidY, r23, 0);
    r25 = DYMsg(r6, @selector(setFrame:), CGRectMake(17, -98, 196, 36));
    r26 = DYMsg(self, @selector(overlayView));
    r27 = DYMsg(r26, @selector(addSubview:), r6);
    r28 = DYMsg(self, @selector(setDailySyncNotice:), r6);
    r29 = DYCallSDK(dispatch_time, 0, 0x53724e00, r6);
    r30 = DYCallSDK(dispatch_after, r29, dispatch_main_q, &local_0x8);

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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    if (!r2) goto label_0x0a2df0;
    r3 = DYMsg(overlayDidSelectDailySkylightItem, @selector(dailyCardOrigin));
    if (!r3) goto label_0x0a25cc;
    r4 = DYMsg(self, @selector(overlayView));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x0a26d4;
    r6 = DYMsg(self, @selector(overlayView));
    r7 = DYMsg(r6, @selector(isHidden));
    if ((r7 & 1)) goto label_0x0a2df0;

label_0x0a25cc: ;
    r8 = DYCallSDK(CACurrentMediaTime);
    r9 = DYMsg(self, @selector(lastDailyTapTime));
    if ((d8 - d0) <= 0.5) goto label_0x0a2600;
    r10 = DYMsg(self, @selector(lastDailyTapID));
    r11 = DYMsg(r10, @selector(length));
    if (r11) goto label_0x0a2df0;

label_0x0a2600: ;
    r12 = DYMsg(self, @selector(lastDailyTapID));
    r13 = DYMsg(overlayDidSelectDailySkylightItem, @selector(dailyActionID));
    r14 = DYMsg(r12, @selector(isEqualToString:), r13);
    if (!r14) goto label_0x0a2650;
    r15 = DYMsg(self, @selector(lastDailyTapTime));
    if ((d8 - d0) <= 1.5) goto label_0x0a2658;
    goto label_0x0a2df0;

label_0x0a2658: ;
    r16 = DYMsg(overlayDidSelectDailySkylightItem, @selector(dailyCardOrigin));
    r17 = DYMsg(self, @selector(skylightDataComponent));
    r18 = DYMsg(self, @selector(syncSkylightFromComponent:currentItems:), r17, &local_0x128);
    if (0) goto label_0x0a26dc;
    if (!r16) goto label_0x0a26dc;
    r19 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isDailyCreator));
    if (!r19) goto label_0x0a26e0;
    r20 = DYMsg(overlayDidSelectDailySkylightItem, @selector(dailyActionID));
    r21 = DYMsg(self, @selector(setLastDailyTapID:), r20);
    r22 = DYMsg(self, @selector(setLastDailyTapTime:), r20);
    r23 = DYMsg(self, @selector(openDailyCamera));
    if (!(r23 & 1)) goto label_0x0a2c28;
    goto label_0x0a2de8;

label_0x0a26d4: ;
    goto label_0x0a2dec;

label_0x0a26dc: ;
    if (0) goto label_0x0a26e8;
    r24 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isSystemShortcut));
    if (!(r24 & 1)) goto label_0x0a2c28;
    r25 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r25) goto label_0x0a2c48;

label_0x0a2718: ;

label_0x0a2720: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a2730;
    r26 = DYCallSDK(objc_enumerationMutation, 0);

label_0x0a2730: ;
    r27 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isSystemShortcut));
    r28 = DYMsg(v8[0], @selector(isSystemShortcut));
    if (r27 != r28) goto label_0x0a2be0;
    r29 = DYMsg(v8[0], @selector(identifier));
    r30 = DYMsg(overlayDidSelectDailySkylightItem, @selector(identifier));
    r31 = DYMsg(r29, @selector(isEqualToString:), r30);
    if (!(r31 & 1)) goto label_0x0a2784;
    goto label_0x0a28cc;

label_0x0a2784: ;
    r32 = DYMsg(overlayDidSelectDailySkylightItem, @selector(uid));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x0a27d8;
    r34 = DYMsg(v8[0], @selector(uid));
    r35 = DYMsg(overlayDidSelectDailySkylightItem, @selector(uid));
    r36 = DYMsg(r34, @selector(isEqualToString:), r35);
    if (!(r36 & 1)) goto label_0x0a27d8;
    goto label_0x0a28b8;

label_0x0a27d8: ;
    r37 = DYMsg(overlayDidSelectDailySkylightItem, @selector(secUid));
    r38 = DYMsg(r37, @selector(length));
    if (!r38) goto label_0x0a282c;
    r39 = DYMsg(v8[0], @selector(secUid));
    r40 = DYMsg(overlayDidSelectDailySkylightItem, @selector(secUid));
    r41 = DYMsg(r39, @selector(isEqualToString:), r40);
    if (!(r41 & 1)) goto label_0x0a282c;
    goto label_0x0a289c;

label_0x0a282c: ;
    r42 = DYMsg(overlayDidSelectDailySkylightItem, @selector(conversationID));
    r43 = DYMsg(r42, @selector(length));
    if (!r43) goto label_0x0a288c;
    r44 = DYMsg(v8[0], @selector(conversationID));
    r45 = DYMsg(overlayDidSelectDailySkylightItem, @selector(conversationID));
    r46 = DYMsg(r44, @selector(isEqualToString:), r45);
    if (!r38) goto label_0x0a2bec;
    goto label_0x0a289c;
    if (!r38) goto label_0x0a2bf8;
    if (!v8) goto label_0x0a28c0;
    r47 = DYMsg(v8[0], @selector(uid));
    r48 = DYMsg(r47, @selector(length));
    if (!r48) goto label_0x0a2944;
    r49 = DYMsg(overlayDidSelectDailySkylightItem, @selector(uid));
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x0a2944;
    r51 = DYMsg(v8[0], @selector(uid));
    r52 = DYMsg(overlayDidSelectDailySkylightItem, @selector(uid));
    r53 = DYMsg(r51, @selector(isEqualToString:), r52);
    if (r53) goto label_0x0a2948;
    goto label_0x0a2a90;

label_0x0a2944: ;

label_0x0a2948: ;
    r54 = DYMsg(v8[0], @selector(secUid));
    r55 = DYMsg(r54, @selector(length));
    if (!r55) goto label_0x0a29c0;
    r56 = DYMsg(overlayDidSelectDailySkylightItem, @selector(secUid));
    r57 = DYMsg(r56, @selector(length));
    if (!r57) goto label_0x0a29c0;
    r58 = DYMsg(v8[0], @selector(secUid));
    r59 = DYMsg(overlayDidSelectDailySkylightItem, @selector(secUid));
    r60 = DYMsg(r58, @selector(isEqualToString:), r59);
    if (r60) goto label_0x0a29c4;
    goto label_0x0a2a70;

label_0x0a29c0: ;

label_0x0a29c4: ;
    r61 = DYMsg(v8[0], @selector(conversationID));
    r62 = DYMsg(r61, @selector(length));
    if (!r62) goto label_0x0a2a40;
    r63 = DYMsg(overlayDidSelectDailySkylightItem, @selector(conversationID));
    r64 = DYMsg(r63, @selector(length));
    if (!r64) goto label_0x0a2a50;
    r65 = DYMsg(v8[0], @selector(conversationID));
    r66 = DYMsg(overlayDidSelectDailySkylightItem, @selector(conversationID));
    r67 = DYMsg(r65, @selector(isEqualToString:), r66);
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
    r68 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isSystemShortcut));
    if (!r68) goto label_0x0a2ae4;
    r69 = DYMsg(v8[0], @selector(identifier));
    r70 = DYMsg(overlayDidSelectDailySkylightItem, @selector(identifier));
    r71 = DYMsg(r69, @selector(isEqualToString:), r70);
    if (!(r71 & 1)) goto label_0x0a2b50;
    goto label_0x0a2b98;
    r72 = DYMsg(overlayDidSelectDailySkylightItem, @selector(storyID));
    r73 = DYMsg(r72, @selector(length));
    r74 = DYMsg(v8[0], @selector(storyID));
    r75 = DYMsg(overlayDidSelectDailySkylightItem, @selector(storyID));
    r76 = DYMsg(r74, @selector(isEqualToString:), r75);
    if (!(w8 & 1)) goto label_0x0a2b70;
    goto label_0x0a2be0;
    r77 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isDailyCreator));
    if (!r77) goto label_0x0a2bd8;
    r78 = DYMsg(v8[0], @selector(isDailyCreator));
    if ((r78 & 1)) goto label_0x0a2b98;
    goto label_0x0a2be0;
    if ((((r73 == 0) ? DYVal(0 ) : DYVal(w8)) & 1)) goto label_0x0a2be0;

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
    r79 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (r79) goto label_0x0a2718;
    if (!v8[0]) goto label_0x0a2c4c;
    goto label_0x0a2c60;
    r80 = DYMsg(self, @selector(resyncDailyAfterMiss));
    goto label_0x0a2de8;

label_0x0a2c30: ;
    r81 = DYMsg(self, @selector(resyncDailyAfterMiss));

label_0x0a2c3c: ;

label_0x0a2c40: ;
    goto label_0x0a2de0;

label_0x0a2c4c: ;
    r82 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isDailyCreator));
    if (!(r82 & 1)) goto label_0x0a2c78;

label_0x0a2c60: ;
    r83 = DYMsg(overlayDidSelectDailySkylightItem, @selector(hasStory));
    if (!r83) goto label_0x0a2c84;
    r84 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isLive));
    goto label_0x0a2c88;
    r85 = DYMsg(self, @selector(resyncDailyAfterMiss));
    goto label_0x0a2de0;

label_0x0a2c84: ;

label_0x0a2c88: ;
    if (!r16) goto label_0x0a2ca4;
    r86 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isDailyCreator));
    if (!(r86 & 1)) goto label_0x0a2da8;

label_0x0a2ca4: ;
    if (!0) goto label_0x0a2cd4;
    r87 = DYMsg(overlayDidSelectDailySkylightItem, @selector(hasStory));
    if (!r87) goto label_0x0a2ccc;
    r88 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isLive));
    if (!r88) goto label_0x0a2cd4;
    r89 = DYMsg(self, @selector(resyncDailyAfterMiss));
    goto label_0x0a2de0;

label_0x0a2cd4: ;
    r90 = DYMsg(overlayDidSelectDailySkylightItem, @selector(dailyActionID));
    r91 = DYMsg(self, @selector(setLastDailyTapID:), r90);
    r92 = DYMsg(self, @selector(setLastDailyTapTime:), r90);
    if (!r16) goto label_0x0a2d80;
    r93 = DYMsg(overlayDidSelectDailySkylightItem, @selector(externalDailyTarget));
    r94 = DYMsg(overlayDidSelectDailySkylightItem, @selector(nativeCellVM));
    r95 = DYMsg(r93, @selector(setNativeCellVM:), r94);
    r96 = DYMsg(overlayDidSelectDailySkylightItem, @selector(nativeModel));
    r97 = DYMsg(r93, @selector(setNativeModel:), r96);
    r98 = DYMsg(overlayDidSelectDailySkylightItem, @selector(nativeIndexPath));
    r99 = DYMsg(r93, @selector(setNativeIndexPath:), r98);
    r100 = DYMsg(r93, @selector(hasStory));
    if (!r100) goto label_0x0a2d70;
    r101 = DYMsg(r93, @selector(isLive));
    if (!(r101 & 1)) goto label_0x0a2e48;
    r102 = DYMsg(self, @selector(tkks_selectNativeSkylightItem:), r93);
    if (!(r102 & 1)) goto label_0x0a2e54;
    goto label_0x0a2f48;

label_0x0a2d80: ;
    r103 = DYMsg(v0, @selector(isSystemShortcut));
    if (!r103) goto label_0x0a2dcc;
    r104 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isDailyCreator));
    if (!r104) goto label_0x0a2e78;
    r105 = DYMsg(self, @selector(tkks_currentOpenSignature));
    goto label_0x0a2e7c;

label_0x0a2da8: ;
    r106 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isLive));
    r107 = DYMsg(0, @selector(isLive));
    if (r106 == r107) goto label_0x0a2e08;
    r108 = DYMsg(self, @selector(resyncDailyAfterMiss));
    goto label_0x0a2de0;

label_0x0a2dcc: ;
    r109 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isLive));
    if (!r109) goto label_0x0a2e98;
    r110 = DYMsg(self, @selector(tkks_selectNativeSkylightItem:), overlayDidSelectDailySkylightItem);

label_0x0a2de8: ;

label_0x0a2dec: ;
    if (stack_chk_guard != v8) goto label_0x0a2f50;
    return;

label_0x0a2e08: ;
    r111 = DYMsg(overlayDidSelectDailySkylightItem, @selector(storyExpiresAt));
    if (d0 <= 0.0) goto label_0x0a2ca4;
    r112 = DYMsg(overlayDidSelectDailySkylightItem, @selector(storyExpiresAt));
    r113 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r114 = DYMsg(r113, @selector(timeIntervalSince1970));
    if (d9 > d10) goto label_0x0a2ca4;
    goto label_0x0a2dc0;
    r115 = DYMsg(self, @selector(openDailyStoryForSkylightItem:), r113);
    if ((r115 & 1)) goto label_0x0a2f48;

label_0x0a2e54: ;
    r116 = DYMsg(r113, @selector(isDailyCreator));
    if (!r116) goto label_0x0a2e68;
    r117 = DYMsg(self, @selector(openDailyCamera));
    if ((r117 & 1)) goto label_0x0a2f48;
    r118 = DYMsg(self, @selector(setLastDailyTapID:), 0);
    r119 = DYMsg(self, @selector(resyncDailyAfterMiss));
    goto label_0x0a2f48;

label_0x0a2e78: ;

label_0x0a2e7c: ;
    r120 = DYMsg(self, @selector(tkks_selectNativeSkylightItem:), overlayDidSelectDailySkylightItem);
    if (!(r120 & 1)) goto label_0x0a2ed0;
    goto label_0x0a2edc;

label_0x0a2e98: ;
    r121 = DYMsg(overlayDidSelectDailySkylightItem, @selector(hasStory));
    if (!r121) goto label_0x0a2f34;
    r122 = DYMsg(self, @selector(openDailyStoryForSkylightItem:), overlayDidSelectDailySkylightItem);
    if ((r122 & 1)) goto label_0x0a2c40;
    r123 = DYMsg(self, @selector(setLastDailyTapID:), 0);
    r124 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] 日常目标已失效或暂时无法确认，刷新卡片");
    r125 = DYMsg(self, @selector(resyncDailyAfterMiss));
    goto label_0x0a2c40;
    r126 = DYMsg(self, @selector(tryNativeDailyShortcut:), overlayDidSelectDailySkylightItem);
    r127 = DYMsg(overlayDidSelectDailySkylightItem, @selector(isDailyCreator));
    if (!r127) goto label_0x0a2f48;
    if (!(r126 & 1)) goto label_0x0a2f44;
    r128 = DYCallSDK(dispatch_time, 0, 0x2faf0800, overlayDidSelectDailySkylightItem);
    r129 = DYCallSDK(dispatch_after, r128, dispatch_main_q, &local_0xa8);
    goto label_0x0a2f48;
    r130 = DYMsg(self, @selector(openPrivateChatForSkylightItem:), overlayDidSelectDailySkylightItem);
    if (!(r130 & 1)) goto label_0x0a2dd8;
    goto label_0x0a2de0;
    r131 = DYMsg(self, @selector(openDailyCamera));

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
    return DYMsg(self, @selector(openURLWithAWERouter:), @"aweme://aweme/closefriends/moments?enter_type=camera&enter_from=online_board&shoot_way=online_board");
}

// [0x0a2f60..0x0a33a8]
- (BOOL)tryNativeDailyShortcut:(id)tryNativeDailyShortcut {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x18;
    DYVal w1;
    r1 = DYMsg(tryNativeDailyShortcut, @selector(nativeModel));
    if (!r1) goto label_0x0a2fac;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r1, @[@"vmType"], 0);
    goto label_0x0a2fb0;

label_0x0a2fac: ;

label_0x0a2fb0: ;
    r3 = DYMsg(self, @selector(skylightInteractComponent));
    if (!r3) goto label_0x0a2fd4;
    goto label_0x0a3008;

label_0x0a2fd4: ;
    r4 = DYMsg(self, @selector(skylightViewComponent));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"interactInterface"]);
    r6 = DYMsg(self, @selector(dailyMomentController));
    r7 = DYCallSDK(NSSelectorFromString, @"didSelectItemCell:model:momentController:", r4, @[@"interactInterface"]);
    r8 = DYMsg(tryNativeDailyShortcut, @selector(displayName));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"状态设置");
    if (!r1) goto label_0x0a3114;
    if (!r5) goto label_0x0a3114;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r5, r7, @"状态设置", @[@"interactInterface"]);
    if (!(r10 & 1)) goto label_0x0a3144;
    if ((((0 == 4) ? DYVal(0 ) : DYVal(r9)) & 1)) goto label_0x0a3144;
    r11 = DYMsg(self, @selector(nativeSkylightIndexPathForItem:collectionView:), tryNativeDailyShortcut, &local_0x18);
    if (!r8) goto label_0x0a3138;
    if (!r11) goto label_0x0a3138;
    r12 = DYMsg(r11, @selector(section));
    r13 = DYMsg(r8, @selector(numberOfSections));
    if (r12 >= r13) goto label_0x0a3138;
    r14 = DYMsg(r11, @selector(item));
    r15 = DYMsg(r11, @selector(section));
    r16 = DYMsg(r8, @selector(numberOfItemsInSection:), r15);
    if (r14 >= r16) goto label_0x0a3138;
    r17 = DYMsg(r8, @selector(cellForItemAtIndexPath:), r11);
    if (!r17) goto label_0x0a3138;
    r18 = DYMsg(r5, r7, r17);
    goto label_0x0a337c;

label_0x0a3114: ;
    if (r1) goto label_0x0a3144;
    if (r9) goto label_0x0a3338;
    goto label_0x0a3384;
    if (w1 != 1) goto label_0x0a33a4;
    r19 = DYCallSDK(objc_begin_catch);
    r20 = DYCallSDK(objc_end_catch, r19);

label_0x0a3144: ;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"customModel"]);
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r21, @[@"clickBlock"]);
    if (!r22) goto label_0x0a31cc;
    r23 = (r22[0x10])(r22, r21, @[@"clickBlock"]);
    r24 = DYMsg(tryNativeDailyShortcut, @selector(displayName));
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Triggered system shortcut via customModel.clickBlock (%@)");
    goto label_0x0a3388;

label_0x0a31cc: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightBizViewModel")) goto label_0x0a3330;
    r26 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEIMSkylightBizViewModel"));
    if (!(r26 & 1)) goto label_0x0a3330;
    r27 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r1, @"invokeSelectAction");
    if (!r27) goto label_0x0a3220;
    r28 = DYMsg(tryNativeDailyShortcut, @selector(displayName));
    goto label_0x0a31b0;

label_0x0a3220: ;
    r29 = DYCallSDK(NSSelectorFromString, @"invokeSelectActionWithCompletion:");
    r30 = DYCallSDK(objc_opt_respondsToSelector, r1, r29);
    if (!(r30 & 1)) goto label_0x0a326c;
    r31 = DYMsg(r1, r29, 0);
    r32 = DYMsg(tryNativeDailyShortcut, @selector(displayName));
    goto label_0x0a31b0;

label_0x0a326c: ;
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"businessModel"]);
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r33, @[@"schema"]);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x0a32d0;
    r36 = DYMsg(1, @selector(openURLWithAWERouter:), r34);
    if (!(r36 & 1)) goto label_0x0a32d0;
    goto label_0x0a32fc;

label_0x0a32d0: ;
    if (!r5) goto label_0x0a3324;
    r37 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r5, @"p_didSelectBizCellWithModel:", r1);
    if (!(r37 & 1)) goto label_0x0a3324;
    r38 = DYMsg(tryNativeDailyShortcut, @selector(displayName));
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)");
    goto label_0x0a31b4;
    if (!objc_getClass("TKKSRuntime")) goto label_0x0a3384;

label_0x0a3338: ;
    r40 = DYMsg(@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)", @selector(openURLWithAWERouter:), @"aweme://im/online_privacy_popup?enter_from=popup");
    if ((r40 & 1)) goto label_0x0a3368;
    r41 = DYMsg(@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)", @selector(openURLWithAWERouter:), @"aweme://im/online_privacy_popup");
    if ((r41 & 1)) goto label_0x0a3368;
    r42 = DYMsg(@"[TapDaily] Triggered system shortcut via p_didSelectBizCellWithModel: (%@)", @selector(openURLWithAWERouter:), @"aweme://privacy/setting?enter_from=im_online_provacy");
    if (!r42) goto label_0x0a3384;

label_0x0a3368: ;
    r43 = DYMsg(r38[0xf60], @selector(log:), @"[TapDaily] Triggered 状态设置 via objc_getClass("AWERouter") fallback (vmType=%ld)");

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
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a33e4;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a33f8;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentNamedImagePickerForKey:fromViewController:completion:), overlayDidTapPickNamedImage, r2, 0);

label_0x0a33f8: ;
    return;

label_0x0a33e4: ;
    return;
}

// [0x0a3404..0x0a3460]
- (void)overlayDidTapEditCoupleName:(BOOL)overlayDidTapEditCoupleName {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a343c;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a3458;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentCoupleNameEditorIsLeft:from:completion:), overlayDidTapEditCoupleName, r2, 0);
    return;

label_0x0a3458: ;
    return;

label_0x0a343c: ;
    return;
}

// [0x0a3460..0x0a34b4]
- (void)overlayDidTapEditCoupleInfo {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a3494;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a34ac;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentCoupleInfoEditorFrom:completion:), r2, 0);
    return;

label_0x0a34ac: ;
    return;

label_0x0a3494: ;
    return;
}

// [0x0a34b4..0x0a3508]
- (void)overlayDidTapEditCountdown {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a34e8;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a3500;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentCountdownEditorFrom:completion:), r2, 0);
    return;

label_0x0a3500: ;
    return;

label_0x0a34e8: ;
    return;
}

// [0x0a3508..0x0a3564]
- (void)overlayDidRequestBoardCardEditor:(NSInteger)overlayDidRequestBoardCardEditor {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a3540;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a355c;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentBoardCardEditor:from:completion:), overlayDidRequestBoardCardEditor, r2, 0);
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
    r1 = DYMsg(self, @selector(resetDailyRecovery));
    r2 = DYMsg(self, @selector(setLastDailySnapshotSignature:), 0);
    r3 = DYMsg(self, @selector(chatListVC));
    if (!r3) goto label_0x0a3660;
    r4 = DYMsg(self, @selector(setHasRequestedLoadMore:), 0);
    r5 = DYMsg(self, @selector(setAutoLoadMoreSteps:), 0);
    r6 = DYMsg(self, @selector(setStagnantLoadMoreRounds:), 0);
    r7 = DYMsg(self, @selector(setAutoPrefetchCompletedOnce:), 0);
    r8 = DYMsg(self, @selector(setDeepLoadAllManualMode:), 1);
    r9 = DYMsg(self, @selector(setLastChatSnapshotSignature:), 0);
    r10 = DYMsg(self, @selector(chatListVC));
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r10, @"p_reloadWhenAppear");
    r12 = DYMsg(self, @selector(chatListVC));
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r12, @"loadMoreDataIfNeed");
    r14 = DYMsg(self, @selector(chatListVC));
    r15 = DYMsg(self, @selector(scheduleSyncChatListFromVC:), r14);
    r16 = DYMsg(self, @selector(chatListVC));
    r17 = DYMsg(self, @selector(triggerNativeLoadMoreIfNeeded:), r16);
    r18 = DYMsg(self, @selector(scheduleSyncSkylight));
    r19 = DYMsg(self, @selector(nativeSkylightView));
    if (!r19) goto label_0x0a36d8;
    r20 = DYCallSDK(NSSelectorFromString, @"refreshWithIgnoreFrequency:", r16, @"loadMoreDataIfNeed");
    r21 = DYMsg(self, @selector(nativeSkylightView));
    r22 = DYCallSDK(objc_opt_respondsToSelector, r21, r20, r16, @"loadMoreDataIfNeed");
    if (!(r22 & 1)) goto label_0x0a36cc;
    r23 = DYMsg(self, @selector(setNativeSkylightAllowRefresh:), 1);
    r24 = DYMsg(self, @selector(nativeSkylightView));
    r25 = DYMsg(r24, r20, 1);
    r26 = DYMsg(self, @selector(setNativeSkylightAllowRefresh:), 0);

label_0x0a36cc: ;
    DYMsg(self, @selector(syncNativeSkylightMountState));
    return;

label_0x0a36d8: ;
    return;
    if (w1 != 1) goto label_0x0a36f4;
    r27 = DYCallSDK(objc_begin_catch);
    r28 = DYCallSDK(objc_end_catch, r27);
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
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a372c;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a3740;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentFromViewController:), r2);
    return;

label_0x0a3740: ;
    return;

label_0x0a372c: ;
    return;
}

// [0x0a3748..0x0a379c]
- (void)overlayDidTapEditTitleSubtitle {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a377c;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a3794;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentTitleSubtitleEditorFrom:completion:), r2, 0);
    return;

label_0x0a3794: ;
    return;

label_0x0a377c: ;
    return;
}

// [0x0a379c..0x0a37f0]
- (void)overlayDidTapEditQuote {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (r1) goto label_0x0a37d0;
    r2 = DYMsg(self, @selector(chatListVC));
    if (!r2) goto label_0x0a37e8;
    r3 = DYMsg(objc_getClass("TKKSSettingsViewController"), @selector(presentQuoteEditorFrom:completion:), r2, 0);
    return;

label_0x0a37e8: ;
    return;

label_0x0a37d0: ;
    return;
}

// [0x0a37f0..0x0a3860]
- (void)overlayDidTapMenuButton {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(sideBarComponent));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"customNaviButtonView", @"sideBarView"]);
    r3 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, r1, @[@"customNaviButtonView", @"sideBarView"]);
    if (!(r4 & 1)) goto label_0x0a384c;
    r5 = DYMsg(r2, @selector(sendActionsForControlEvents:), 64);
    goto label_0x0a3854;

label_0x0a384c: ;
    r6 = DYMsg(self, @selector(overlayDidTapOpenSettings));

label_0x0a3854: ;
    return;
}

// [0x0a3860..0x0a3a20]
- (void)overlayDidTapInteractButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(self, @selector(cachedInteractChatItem));
    if (!r1) goto label_0x0a38bc;

label_0x0a388c: ;
    r2 = DYMsg(r1, @selector(nativeModel));
    if (!r2) goto label_0x0a3958;
    r3 = DYMsg(self, @selector(overlayDidSelectChatItem:), r1);
    goto label_0x0a398c;
    r4 = DYMsg(self, @selector(overlayView));
    r5 = DYMsg(r4, @selector(store));
    r6 = DYMsg(r5, @selector(allItems));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x0a3938;

label_0x0a3900: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a3910;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x0a3910: ;
    r9 = DYMsg(self, @selector(isInteractNoticeChatItem:), v8[0]);
    if ((r9 & 1)) goto label_0x0a3944;
    if ((0 + 1) < r7) goto label_0x0a3904;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x0a3900;
    goto label_0x0a3958;
    r11 = DYMsg(self, @selector(setCachedInteractChatItem:), 0);
    if (0) goto label_0x0a388c;

label_0x0a3958: ;
    r12 = DYMsg(self, @selector(openURLWithAWERouter:), @"aweme://im/commentAtAddDigg?enter_from=message&enter_method=click_message_notification");
    if ((r12 & 1)) goto label_0x0a3980;
    r13 = DYMsg(self, @selector(openURLWithAWERouter:), @"aweme://im/newInteractionNotice");
    if (!r13) goto label_0x0a39a4;

label_0x0a398c: ;
    r14 = DYMsg(v0, @selector(log:), v2);
    if (stack_chk_guard != v8) goto label_0x0a3a1c;
    return;

label_0x0a39a4: ;
    r15 = DYMsg(self, @selector(interactComponent));
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r15, @[@"interactListVC", @"interactListViewController"]);
    if (!r16) goto label_0x0a3a04;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r16, @"diggBtnClicked:", 0);
    if (!(r17 & 1)) goto label_0x0a3a04;
    goto label_0x0a3a0c;

label_0x0a3a04: ;

label_0x0a3a0c: ;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), v2);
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
    r1 = DYMsg(self, @selector(searchComponent));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"searchView"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"onSearchEntryViewClickBlock"]);
    if (!r3) goto label_0x0a3abc;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerform:selectorName:withObject:), r2, @"onSearchEntryViewClick:", 0);
    if (!r4) goto label_0x0a3abc;
    goto label_0x0a3afc;

label_0x0a3abc: ;
    r5 = DYMsg(self, @selector(searchButtonComponent));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r5, @"p_transferToIMSearch");
    if (!r6) goto label_0x0a3b04;

label_0x0a3afc: ;
    r7 = DYMsg(v0, @selector(log:), v2);
    goto label_0x0a3b9c;

label_0x0a3b04: ;
    r8 = DYMsg(self, @selector(searchComponent));
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r8, @[@"searchBarView"]);
    r10 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, ((r9 == 0) ? DYVal(r2 ) : DYVal(r9)), r10, r8, @[@"searchBarView"]);
    if (!(r11 & 1)) goto label_0x0a3b58;
    r12 = DYMsg(((r9 == 0) ? DYVal(r2 ) : DYVal(r9)), @selector(allControlEvents));
    if (((r12 >> 6) & 1)) goto label_0x0a3b80;

label_0x0a3b58: ;
    r13 = DYMsg(self, @selector(openURLWithAWERouter:), @"aweme://im/search");
    goto label_0x0a3b94;

label_0x0a3b80: ;
    r14 = DYMsg(((r9 == 0) ? DYVal(r2 ) : DYVal(r9)), @selector(sendActionsForControlEvents:), 64);

label_0x0a3b94: ;
    r15 = DYMsg(v0, @selector(log:), v2);

label_0x0a3b9c: ;
    return;
}

// [0x0a3ba8..0x0a3c44]
- (void)overlayDidTapPlusButton {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(plusButtonComponent));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r1, @"p_didClickPlusButton");
    if (!(r2 & 1)) goto label_0x0a3bf4;
    return;

label_0x0a3bf4: ;
    r3 = DYMsg(self, @selector(plusButtonComponent));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"barIconPlusButton", @"customNaviButtonView"]);
    r5 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3, @[@"barIconPlusButton", @"customNaviButtonView"]);
    if (!(r6 & 1)) goto label_0x0a3c38;
    r7 = DYMsg(r4, @selector(sendActionsForControlEvents:), 64);

label_0x0a3c38: ;
    return;
}

// [0x0a3c44..0x0a3c7c]
- (void)overlayDidUpdateStatusBarStyle {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageTabVC));
    if (!r1) goto label_0x0a3c70;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0a3c70;
    r3 = DYMsg(r1, @selector(setNeedsStatusBarAppearanceUpdate));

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


// [0x0a7998..0x0a79e4]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d010 != -1) goto label_0x0a79cc;

label_0x0a79b4: ;
    return g_data_0x88d008;

label_0x0a79cc: ;
    r1 = DYCallSDK(dispatch_once, 0x88d010, __global_block_0x0a79e4);
    goto label_0x0a79b4;
    return (id)DYVal();
}

@end
