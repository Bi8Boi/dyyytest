// ============================================================================
//  DAIJokerQuickButtonTarget.mm
//  Subsystem : DAI / Joker
//  Hierarchy : DAIJokerQuickButtonTarget : NSObject
//  Layout    : Binary Class @ 0x883338 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 72 helper/hook funcs
//  Pref Keys : DYInsCommentCopyWithoutName, DYInsDYskinAppearanceMode, DYInsDYskinUserDetailStyle, DYInsStyleHomeTheme, DYInsStyleOtherProfileUI, dai_joker_saved_target_v32
//  Class Refs: AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCopyElement, AWEProfileResponseModel, AWEUserProfileResponseModel, DAIConfig, DAIJokerProfile, DAIMiniAppAdSkip, NSArray, NSCharacterSet (+25 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1b418c..0x1b43bc] // Refs: DAIJokerProfile, NSArray, NSMutableArray, NSMutableIndexSet
DYVal hook_or_fn_0x1b418c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1b43a4;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b43a4;
    if (!g_data_0x88d560) goto label_0x1b43a4;
    r2 = hook_or_fn_0x1b2eb0(r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1b41fc;
    r4 = DYMsg(g_data_0x88d560, @selector(uid));
    r5 = DYMsg(r2, @selector(isEqualToString:), r4);
    goto label_0x1b4204;

label_0x1b41fc: ;
    r6 = DYMsg(@[@"dataSource", @"filteredDataSource"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r6) goto label_0x1b43a0;

label_0x1b422c: ;

label_0x1b4234: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b424c;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"dataSource", @"filteredDataSource"]);

label_0x1b424c: ;
    r8 = hook_or_fn_0x1b0160(arg0, v8[0]);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x1b437c;
    r11 = DYMsg(r8, @selector(count));
    if (!r11) goto label_0x1b4378;
    r12 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r13 = DYMsg(r8, @selector(count));
    if (0 >= r13) goto label_0x1b4344;
    r14 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    if (!0) goto label_0x1b4330;
    r15 = hook_or_fn_0x1b0160(r14, @"author", 0);
    r16 = hook_or_fn_0x1b0160(r15, @"userID", 0);
    r17 = hook_or_fn_0x1b2994(r16, @"userID", 0);
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x1b4328;
    r19 = DYMsg(r17, @selector(isEqualToString:), r2);
    if (!r19) goto label_0x1b4328;
    r20 = DYMsg(r12, @selector(addIndex:), 0);
    goto label_0x1b4338;

label_0x1b4330: ;
    r21 = hook_or_fn_0x1b44a0(r14);
    goto label_0x1b429c;
    r22 = DYMsg(r12, @selector(count));
    if (!r22) goto label_0x1b4368;
    r23 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r8, r23);
    if (!(r24 & 1)) goto label_0x1b4368;
    r25 = DYMsg(r8, @selector(removeObjectsAtIndexes:), r12);
    if ((0 + 1) < r6) goto label_0x1b4234;
    r26 = DYMsg(@[@"dataSource", @"filteredDataSource"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r26) goto label_0x1b422c;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1b43b8;
    return r16;

label_0x1b43b8: ;

label_0x1b4204: ;
label_0x1b429c: ;
label_0x1b4328: ;
label_0x1b4338: ;
label_0x1b4344: ;
label_0x1b4368: ;
label_0x1b4378: ;
label_0x1b437c: ;
label_0x1b43a0: ;
label_0x1b43a4: ;
    return (DYVal)DYVal();
}

// [0x1b43bc..0x1b4408]
DYVal hook_or_fn_0x1b43bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0[0x20];
}

// [0x1b4408..0x1b44a0] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b4408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b4428;
    r2 = hook_or_fn_0x1b418c(arg0[0x20], arg1, arg2, arg3);
    if (!*(arg0 + 0x28)) goto label_0x1b447c;
    r3 = DYCallSDK(NSSelectorFromString, @"reloadData", arg1, arg2, arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1b444c;
    r5 = DYMsg(*(arg0 + 0x28), r3, arg2);

label_0x1b444c: ;
    r6 = DYMsg(*(arg0 + 0x28), @selector(viewIfLoaded));
    if (!r6) goto label_0x1b447c;
    r7 = DYMsg(*(arg0 + 0x28), @selector(viewIfLoaded));
    r8 = hook_or_fn_0x1b2694(r7, 0);

label_0x1b447c: ;
    return *(arg0 + 0x28);
    if (w1 != 1) goto label_0x1b449c;
    r9 = DYCallSDK(objc_begin_catch, *(arg0 + 0x28));
    r10 = DYCallSDK(objc_end_catch, r9);
    goto label_0x1b444c;

label_0x1b449c: ;
    r11 = __Unwind_Resume();

label_0x1b4428: ;
    return (DYVal)DYVal();
}

// [0x1b44a0..0x1b4590] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x1b44a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!arg0) goto label_0x1b4584;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x1b4584;
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5c2811, kCFBooleanTrue, 1);
    r4 = hook_or_fn_0x1b0160(arg0, @"statistics", kCFBooleanTrue, 1);
    if (!r4) goto label_0x1b4580;
    r5 = DYCallSDK(objc_setAssociatedObject, r4, 0x5c2811, kCFBooleanTrue, 1);
    r6 = hook_or_fn_0x1b0160(r4, @"playCount", kCFBooleanTrue, 1);
    r7 = DYMsg(r6, @selector(longLongValue));
    if (r7 > 0) goto label_0x1b4580;
    r8 = hook_or_fn_0x1b4590(r4, arg0, kCFBooleanTrue, 1);
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r8);
    r10 = hook_or_fn_0x1b2f58(r4, @"playCount", r9, 1);
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r8);
    r12 = hook_or_fn_0x1b2f58(r4, @"rawPlayCount", r11, 1);

label_0x1b4584: ;
    return arg0;

label_0x1b4580: ;
    return (DYVal)DYVal();
}

// [0x1b4590..0x1b476c] // Refs: NSNumber
DYVal hook_or_fn_0x1b4590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v10, v30, v8;
    if (!arg0) goto label_0x1b4604;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x5c2812, v30, arg3);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1b45f8;
    r4 = DYMsg(r1, @selector(longLongValue));
    if (r4 <= 0) goto label_0x1b45f8;
    r5 = DYMsg(r1, @selector(longLongValue));
    goto label_0x1b46f8;
    goto label_0x1b4608;

label_0x1b4604: ;

label_0x1b4608: ;
    r6 = hook_or_fn_0x1b0160(@"diggCount");
    r7 = DYMsg(r6, @selector(longLongValue));
    if (!arg1) goto label_0x1b4654;
    if (r7 > 0) goto label_0x1b4654;
    r8 = hook_or_fn_0x1b0160(arg1, @"diggCount");
    r9 = DYMsg(r8, @selector(longLongValue));
    goto label_0x1b4658;

label_0x1b4654: ;
    if (!arg1) goto label_0x1b4710;

label_0x1b4658: ;
    r10 = hook_or_fn_0x1b0160(arg1, @"itemID");
    r11 = hook_or_fn_0x1b2994(r10, @"itemID");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x1b46a0;
    r13 = DYMsg(r11, @selector(hash));
    goto label_0x1b46a8;

label_0x1b46a0: ;

label_0x1b46a8: ;
    if (!arg0) goto label_0x1b46f8;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), (850 + (v8 + ((r9 > 0) ? DYVal(v10 ) : DYVal(0x4b0)))));
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5c2812, r14, 1);
    return (850 + (v8 + ((r9 > 0) ? DYVal(v10 ) : DYVal(0x4b0))));

label_0x1b4710: ;
    r16 = hook_or_fn_0x1b0160(arg0, @"itemID");
    if (r16) goto label_0x1b474c;
    r17 = hook_or_fn_0x1b0160(arg0, @"awemeId");

label_0x1b474c: ;
    r18 = hook_or_fn_0x1b2994(r17);
    if (r16) goto label_0x1b4684;
    goto label_0x1b4684;

label_0x1b45f8: ;
label_0x1b4684: ;
label_0x1b46f8: ;
    return (DYVal)DYVal();
}

// [0x1b476c..0x1b47a4]
DYVal hook_or_fn_0x1b476c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1b4050(arg0[0x20], 1, arg2, arg3);
    r2 = hook_or_fn_0x1b418c(arg0[0x20], 1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x1b4798;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);

label_0x1b4798: ;
    return arg1;
}

// [0x1b47a4..0x1b47e8]
DYVal hook_or_fn_0x1b47a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1b4050(arg0[0x20], 1, arg2, arg3);
    r2 = hook_or_fn_0x1b418c(arg0[0x20], 1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x1b47d8;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);
    return arg1;

label_0x1b47d8: ;
    return (DYVal)DYVal();
}

// [0x1b47e8..0x1b4820]
DYVal hook_or_fn_0x1b47e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1b4050(arg0[0x20], 1, arg2, arg3);
    r2 = hook_or_fn_0x1b418c(arg0[0x20], 1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x1b4814;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);

label_0x1b4814: ;
    return arg1;
}

// [0x1b4820..0x1b48f4]
DYVal hook_or_fn_0x1b4820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x1b48cc;
    r1 = hook_or_fn_0x1b2eb0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1b0160(arg0, @"userID", arg2, arg3);
    r3 = hook_or_fn_0x1b2994(r2, @"userID", arg2, arg3);
    r4 = DYMsg(r1, @selector(length));
    if (!r4) goto label_0x1b4894;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x1b4894;
    r6 = DYMsg(r3, @selector(isEqualToString:), r1);
    goto label_0x1b48dc;

label_0x1b4894: ;
    r7 = hook_or_fn_0x1b0160(arg0, @"isMe");
    r8 = DYCallSDK(objc_opt_respondsToSelector, r7, @selector(boolValue));
    if (!(r8 & 1)) goto label_0x1b48d4;
    r9 = DYMsg(r7, @selector(boolValue));
    goto label_0x1b48d8;

label_0x1b48cc: ;
    goto label_0x1b48e4;

label_0x1b48d4: ;
    return 1;

label_0x1b48d8: ;
label_0x1b48dc: ;
label_0x1b48e4: ;
    return (DYVal)DYVal();
}

// [0x1b48f4..0x1b4b30] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x1b48f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x1b4b10;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b494c;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"http");
    goto label_0x1b4b10;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, @"http", arg3);
    if (!(r5 & 1)) goto label_0x1b49d0;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"url_list");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"url_list", arg3);
    if (!(r8 & 1)) goto label_0x1b49cc;
    r9 = DYMsg(r6, @selector(count));
    if (!r9) goto label_0x1b49cc;
    r10 = DYMsg(r6, @selector(firstObject));
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"url_list", arg3);
    if (!(r12 & 1)) goto label_0x1b49cc;
    r13 = DYMsg(r6, @selector(firstObject));
    goto label_0x1b4b10;
    r14 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r14) goto label_0x1b4b08;

label_0x1b49f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b4a14;
    r15 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x1b4a14: ;
    r16 = hook_or_fn_0x1b0160(arg0, v8[0]);
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17);
    if (!(r18 & 1)) goto label_0x1b4ab4;
    r19 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r19) goto label_0x1b4ad4;

label_0x1b4a64: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b4a74;
    r20 = DYCallSDK(objc_enumerationMutation, r16);
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r21);
    if (!(r22 & 1)) goto label_0x1b4a90;
    r23 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"http");
    if (r23) goto label_0x1b4abc;
    if ((0 + 1) < r19) goto label_0x1b4a68;
    r24 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r24) goto label_0x1b4a64;
    goto label_0x1b4acc;
    goto label_0x1b4ae8;

label_0x1b4acc: ;
    goto label_0x1b4ad8;

label_0x1b4ad4: ;
    if (!1) goto label_0x1b4b10;
    if ((0 + 1) < r14) goto label_0x1b4a00;
    r25 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r25) goto label_0x1b49f8;

label_0x1b4b08: ;
    if (stack_chk_guard != v8) goto label_0x1b4b2c;
    return @"";

label_0x1b4b2c: ;

label_0x1b494c: ;
label_0x1b49cc: ;
label_0x1b49d0: ;
label_0x1b4a00: ;
label_0x1b4a68: ;
label_0x1b4a74: ;
label_0x1b4a90: ;
label_0x1b4ab4: ;
label_0x1b4abc: ;
label_0x1b4ad8: ;
label_0x1b4ae8: ;
label_0x1b4b10: ;
    return (DYVal)DYVal();
}

// [0x1b4b30..0x1b4bb0]
DYVal hook_or_fn_0x1b4b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x1b4bb0..0x1b4eac] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x1b4bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v5, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b4be4;
    goto label_0x1b4be8;

label_0x1b4be4: ;
    r3 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"user_list");
    if (!(r5 & 1)) goto label_0x1b4c34;
    r6 = DYMsg(0, @selector(objectForKeyedSubscript:), @"user_list");
    goto label_0x1b4c38;

label_0x1b4c34: ;
    r7 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x1b4dd0;

label_0x1b4c6c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b4c80;
    r8 = DYCallSDK(objc_enumerationMutation, 0);

label_0x1b4c80: ;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"user_info");
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"user_info");
    if (!(r11 & 1)) goto label_0x1b4cc0;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"user_info");
    goto label_0x1b4cc4;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"user_info");
    if (!(r14 & 1)) goto label_0x1b4db0;
    r15 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"unique_id");
    r16 = hook_or_fn_0x1b2994(r15, r13, @"unique_id");
    r17 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"short_id");
    r18 = hook_or_fn_0x1b2994(r17, r13, @"short_id");
    r19 = DYMsg(r16, @selector(lowercaseString));
    r20 = DYMsg(arg0[0x28], @selector(lowercaseString));
    r21 = DYMsg(r19, @selector(isEqualToString:), r20);
    if ((r21 & 1)) goto label_0x1b4dd8;
    r22 = DYMsg(r18, @selector(isEqualToString:), arg0[0x28]);
    if ((r22 & 1)) goto label_0x1b4de4;
    if (0) goto label_0x1b4d90;
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x1b4c74;
    r23 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r23) goto label_0x1b4c6c;
    goto label_0x1b4dfc;
    goto label_0x1b4e84;

label_0x1b4dd8: ;
    if (!r12) goto label_0x1b4e84;
    r24 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"sec_uid");
    r25 = hook_or_fn_0x1b2994(r24, @"sec_uid");
    r26 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"uid");
    r27 = hook_or_fn_0x1b2994(r26, @"uid");
    r28 = DYMsg(r26, @selector(fetchProfileBySecUid:uid:presenter:onActivated:), r25, r27, arg0[0x30], v5);
    goto label_0x1b4e90;

label_0x1b4e84: ;
    r29 = hook_or_fn_0x1b0c34(@"未查到该抖音号，建议直接点开对方主页点击右上角「伪装主页」");
    if (stack_chk_guard != v8) goto label_0x1b4ea8;
    return 0;

label_0x1b4ea8: ;

label_0x1b4be8: ;
label_0x1b4c38: ;
label_0x1b4c74: ;
label_0x1b4cc0: ;
label_0x1b4cc4: ;
label_0x1b4d90: ;
label_0x1b4db0: ;
label_0x1b4dd0: ;
label_0x1b4de4: ;
label_0x1b4dfc: ;
label_0x1b4e90: ;
    return (DYVal)DYVal();
}

// [0x1b4eac..0x1b4f80]
DYVal hook_or_fn_0x1b4eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(finishTasksAndInvalidate));
    r2 = DYMsg(arg2, @selector(URL));
    r3 = DYMsg(r2, @selector(absoluteString));
    r4 = DYMsg(arg0[0x38], @selector(extractSecUidFromURLString:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), arg3);
    return ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
}

// [0x1b4f80..0x1b500c]
DYVal hook_or_fn_0x1b4f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x1b500c..0x1b532c] // Refs: NSArray
DYVal hook_or_fn_0x1b500c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b5044;
    goto label_0x1b50c4;

label_0x1b5044: ;
    r3 = hook_or_fn_0x1b0160(arg0[0x20], @"userList");
    if (!r3) goto label_0x1b5070;
    goto label_0x1b50c0;

label_0x1b5070: ;
    r4 = hook_or_fn_0x1b0160(arg0[0x20], @"dataList");
    if (!r4) goto label_0x1b509c;
    goto label_0x1b50bc;

label_0x1b509c: ;
    r5 = hook_or_fn_0x1b0160(arg0[0x28], @"userList");
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r6) goto label_0x1b52f0;

label_0x1b50e4: ;

label_0x1b50e8: ;
    if ((*DYVal(v8)) == v9) goto label_0x1b50f8;
    r7 = DYCallSDK(objc_enumerationMutation);
    r8 = hook_or_fn_0x1b0160((*DYVal(v8))[0], @"userInfo");
    r9 = hook_or_fn_0x1b0160(((r8 == 0) ? (*DYVal(v8))[0] : r8), @"uniqueID");
    r10 = hook_or_fn_0x1b2994(r9, @"uniqueID");
    r11 = hook_or_fn_0x1b0160(((r8 == 0) ? (*DYVal(v8))[0] : r8), @"shortID");
    r12 = hook_or_fn_0x1b2994(r11, @"shortID");
    r13 = DYMsg(r10, @selector(lowercaseString));
    r14 = DYMsg(arg0[0x30], @selector(lowercaseString));
    r15 = DYMsg(r13, @selector(isEqualToString:), r14);
    if (!(r15 & 1)) goto label_0x1b51b4;
    goto label_0x1b51c8;

label_0x1b51b4: ;
    r16 = DYMsg(r12, @selector(isEqualToString:), arg0[0x30]);
    if (!(r16 & 1)) goto label_0x1b51f8;

label_0x1b51d8: ;
    if (!0) goto label_0x1b5268;
    if ((0 + 1) < r6) goto label_0x1b50e8;
    goto label_0x1b5258;

label_0x1b51f8: ;
    if (!((r8 == 0) ? (*DYVal(v8))[0] : r8)) goto label_0x1b5204;
    goto label_0x1b51d8;

label_0x1b5204: ;
    r17 = hook_or_fn_0x1b0160(((r8 == 0) ? (*DYVal(v8))[0] : r8), @"userID");
    r18 = hook_or_fn_0x1b2994(r17, @"userID");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x1b524c;
    goto label_0x1b51dc;

label_0x1b524c: ;
    goto label_0x1b51dc;
    r20 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r20) goto label_0x1b50e4;

label_0x1b5268: ;
    if (!0) goto label_0x1b52fc;
    r21 = hook_or_fn_0x1b0160(0, @"secUserID");
    r22 = hook_or_fn_0x1b2994(r21, @"secUserID");
    r23 = hook_or_fn_0x1b0160(0, @"userID");
    r24 = hook_or_fn_0x1b2994(r23, @"userID");
    r25 = DYMsg(r22, @selector(length));
    if (r25) goto label_0x1b52d4;
    r26 = DYMsg(r24, @selector(length));
    if (!r26) goto label_0x1b5320;

label_0x1b52d4: ;
    r27 = DYMsg(v0, @selector(fetchProfileBySecUid:uid:presenter:onActivated:), r22, r24, arg0[0x38], v5);
    goto label_0x1b5308;

label_0x1b52f0: ;

label_0x1b52fc: ;
    r28 = DYMsg(v0, @selector(searchUserViaNetworkKeyword:presenter:onActivated:), v2, v3, v4);
    if (stack_chk_guard != v8) goto label_0x1b5328;
    return (0 + 1);
    goto label_0x1b52f8;

label_0x1b5328: ;

label_0x1b50bc: ;
label_0x1b50c0: ;
label_0x1b50c4: ;
label_0x1b50f8: ;
label_0x1b51c8: ;
label_0x1b51dc: ;
label_0x1b5258: ;
label_0x1b52f8: ;
label_0x1b5308: ;
label_0x1b5320: ;
    return (DYVal)DYVal();
}

// [0x1b532c..0x1b5370]
DYVal hook_or_fn_0x1b532c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4, v5;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x1b535c;
    return DYMsg(r1, @selector(fetchProfileBySecUid:uid:presenter:onActivated:), arg2, @"", v4, v5);

label_0x1b535c: ;
    return hook_or_fn_0x1b0c34(@"未从分享链接中解析到用户主页标识，请确认是个人主页链接");
}

// [0x1b5370..0x1b53b0] // Refs: DAIConfig
DYVal hook_or_fn_0x1b5370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setJokerEnabled:), 1);
    return DYMsg(r1, @selector(promptTargetInputFromViewController:onActivated:), arg0[0x20], arg3);
}

// [0x1b53b0..0x1b5450] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1b53b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v4;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1b5444;
    r7 = DYMsg(r6, @selector(resolveTargetInput:presenter:onActivated:), r5, arg0[0x28], v4);

label_0x1b5444: ;
    return r5;
}

// [0x1b5450..0x1b547c] // GlobalBlock struct @ 0x73fc60
DYVal __global_block_invoke_0x1b5450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"抖音号 或 https://v.douyin.com/...");
    r2 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x1b547c..0x1b54b8] // Refs: DAIConfig
DYVal hook_or_fn_0x1b547c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setJokerEnabled:), 1);
    return DYMsg(arg0[0x20], @selector(triggerFromCurrentScreenAuthor));
}

// [0x1b54b8..0x1b5890]
DYVal hook_or_fn_0x1b54b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x1b5860;
    r1 = DYMsg(@[@"user", @"userModel", @"userForTabVC", @"currentUser", @"author"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1b55c0;

label_0x1b54fc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1b5514;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"user", @"userModel", @"userForTabVC", @"currentUser", @"author"]);

label_0x1b5514: ;
    r3 = hook_or_fn_0x1b0160(arg0, v8[0]);
    if (!r3) goto label_0x1b559c;
    r4 = hook_or_fn_0x1b0160(r3, @"userID");
    r5 = hook_or_fn_0x1b2994(r4, @"userID");
    r6 = DYMsg(r5, @selector(length));
    if (r6) goto label_0x1b5750;
    r7 = hook_or_fn_0x1b0160(r3, @"nickname");
    r8 = hook_or_fn_0x1b2994(r7, @"nickname");
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x1b5870;
    if ((0 + 1) < r1) goto label_0x1b5500;
    r10 = DYMsg(@[@"user", @"userModel", @"userForTabVC", @"currentUser", @"author"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r10) goto label_0x1b54fc;
    r11 = DYMsg(arg0, @selector(childViewControllers));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r12) goto label_0x1b5720;

label_0x1b55f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b5604;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x1b5604: ;
    r14 = DYMsg(@[@"user", @"userModel", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r14) goto label_0x1b56f8;

label_0x1b5634: ;
    if ((*DYVal(v8)) == (*v8[0])) goto label_0x1b564c;
    r15 = DYCallSDK(objc_enumerationMutation, @[@"user", @"userModel", @"currentUser"]);

label_0x1b564c: ;
    r16 = hook_or_fn_0x1b0160(v8[0], v8[0]);
    if (!r16) goto label_0x1b56d4;
    r17 = hook_or_fn_0x1b0160(r16, @"userID");
    r18 = hook_or_fn_0x1b2994(r17, @"userID");
    r19 = DYMsg(r18, @selector(length));
    if (r19) goto label_0x1b5748;
    r20 = hook_or_fn_0x1b0160(r16, @"nickname");
    r21 = hook_or_fn_0x1b2994(r20, @"nickname");
    r22 = DYMsg(r21, @selector(length));
    if (r22) goto label_0x1b5858;
    if ((0 + 1) < r14) goto label_0x1b5638;
    r23 = DYMsg(@[@"user", @"userModel", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r23) goto label_0x1b5634;

label_0x1b56f8: ;
    if ((r16 + 1) < v8) goto label_0x1b55f8;
    r24 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r24) goto label_0x1b55f4;
    r25 = hook_or_fn_0x1b0160(arg0, @"context", &local_0xb0, &local_0x230);
    if (!r25) goto label_0x1b5758;
    goto label_0x1b57a4;
    goto label_0x1b586c;

label_0x1b5758: ;
    r26 = hook_or_fn_0x1b0160(arg0, @"pageContext");
    if (!r26) goto label_0x1b5780;
    goto label_0x1b57a4;

label_0x1b5780: ;
    r27 = hook_or_fn_0x1b0160(arg0, @"viewModel");
    if (!r27) goto label_0x1b5860;
    r28 = DYMsg(@[@"user", @"userModel", @"author"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r28) goto label_0x1b5868;

label_0x1b57d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b57e8;
    r29 = DYCallSDK(objc_enumerationMutation, @[@"user", @"userModel", @"author"]);

label_0x1b57e8: ;
    r30 = hook_or_fn_0x1b0160(r27, v8[0]);
    if (!r30) goto label_0x1b5838;
    r31 = hook_or_fn_0x1b0160(r30, @"userID");
    r32 = hook_or_fn_0x1b2994(r31, @"userID");
    r33 = DYMsg(r32, @selector(length));
    if (r33) goto label_0x1b5858;
    if ((0 + 1) < r28) goto label_0x1b57dc;
    r34 = DYMsg(@[@"user", @"userModel", @"author"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r34) goto label_0x1b57d8;

label_0x1b5858: ;
    goto label_0x1b586c;

label_0x1b5860: ;
    goto label_0x1b5870;

label_0x1b5868: ;
    if (stack_chk_guard != v8) goto label_0x1b588c;
    return 0;

label_0x1b588c: ;

label_0x1b5500: ;
label_0x1b559c: ;
label_0x1b55c0: ;
label_0x1b55f8: ;
label_0x1b5638: ;
label_0x1b56d4: ;
label_0x1b5720: ;
label_0x1b5748: ;
label_0x1b5750: ;
label_0x1b57a4: ;
label_0x1b57dc: ;
label_0x1b5838: ;
label_0x1b586c: ;
label_0x1b5870: ;
    return (DYVal)DYVal();
}

// [0x1b5890..0x1b58dc]
DYVal hook_or_fn_0x1b5890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x1b58dc(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return r1;
}

// [0x1b58dc..0x1b5a00] // Refs: UIViewController
DYVal hook_or_fn_0x1b58dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b5910;
    r3 = hook_or_fn_0x1b2bb8(arg0, r1, arg2, arg3);
    if (!r3) goto label_0x1b5918;
    goto label_0x1b59e4;

label_0x1b5910: ;
    goto label_0x1b59e4;

label_0x1b5918: ;
    r4 = DYMsg(arg0, @selector(parentViewController));
    if (!r4) goto label_0x1b5964;

label_0x1b5930: ;
    if (0 > 9) goto label_0x1b5964;
    r5 = hook_or_fn_0x1b2bb8(r4);
    if (r5) goto label_0x1b59d8;
    r6 = DYMsg(r4, @selector(parentViewController));
    if (r6) goto label_0x1b5930;
    r7 = DYMsg(arg0, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7);
    r9 = DYMsg(r8, @selector(containsString:), @"Header");
    if ((r9 & 1)) goto label_0x1b59cc;
    r10 = DYMsg(r8, @selector(containsString:), @"TabList");
    if ((r10 & 1)) goto label_0x1b59cc;
    r11 = DYMsg(r8, @selector(containsString:), @"PostWork");
    if ((r11 & 1)) goto label_0x1b59cc;
    r12 = DYMsg(r8, @selector(containsString:), @"FeedList");
    if ((r12 & 1)) goto label_0x1b59cc;
    r13 = hook_or_fn_0x1b5b68(arg0, @"FeedList");
    if (!r13) goto label_0x1b59cc;
    r14 = hook_or_fn_0x1b19b8(arg0, @"FeedList");
    if (!(r14 & 1)) goto label_0x1b59f4;

label_0x1b59cc: ;
    goto label_0x1b59e0;
    return r6;
    goto label_0x1b59d0;

label_0x1b5964: ;
label_0x1b59d0: ;
label_0x1b59d8: ;
label_0x1b59e0: ;
label_0x1b59e4: ;
label_0x1b59f4: ;
    return (DYVal)DYVal();
}

// [0x1b5a00..0x1b5b68] // Refs: TKKSChatBackingState, UINavigationController, UITabBarController
DYVal hook_or_fn_0x1b5a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1b5b4c;
    if (arg1 > 12) goto label_0x1b5b4c;
    r1 = hook_or_fn_0x1b2bb8(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x1b5a80;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r2) goto label_0x1b5a80;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x1b5a80;
    goto label_0x1b5b4c;
    r5 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, v30, arg3);
    if (!(r6 & 1)) goto label_0x1b5ab4;
    r7 = DYMsg(arg0, @selector(topViewController));
    r8 = hook_or_fn_0x1b5a00(r7, (arg1 + 1), v30, arg3);
    if (r8) goto label_0x1b5b4c;
    r9 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9, v30, arg3);
    if (!(r10 & 1)) goto label_0x1b5ae8;
    r11 = DYMsg(arg0, @selector(selectedViewController));
    r12 = hook_or_fn_0x1b5a00(r11, (arg1 + 1), v30, arg3);
    if (r12) goto label_0x1b5b4c;
    r13 = DYMsg(arg0, @selector(childViewControllers));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x1b5b3c;

label_0x1b5b04: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1b5b14;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x1b5a00((*DYVal(v8))[0], (arg1 + 1));
    if (r16) goto label_0x1b5b48;
    if ((0 + 1) < r14) goto label_0x1b5b08;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x1b5b04;
    goto label_0x1b5b4c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1b5b64;
    return r13;

label_0x1b5b64: ;

label_0x1b5a80: ;
label_0x1b5ab4: ;
label_0x1b5ae8: ;
label_0x1b5b08: ;
label_0x1b5b14: ;
label_0x1b5b3c: ;
label_0x1b5b48: ;
label_0x1b5b4c: ;
    return (DYVal)DYVal();
}

// [0x1b5b68..0x1b5bf4]
DYVal hook_or_fn_0x1b5b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x1b5bd4;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserHomeViewControllerV2");
    if ((r3 & 1)) goto label_0x1b5bc8;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserHomeViewController");
    if ((r4 & 1)) goto label_0x1b5bc8;
    r5 = DYMsg(r2, @selector(containsString:), @"UserHomeViewController");
    if ((r5 & 1)) goto label_0x1b5bc8;
    r6 = DYMsg(r2, @selector(containsString:), @"MyProfile");
    if (!(r6 & 1)) goto label_0x1b5be8;

label_0x1b5bc8: ;
    goto label_0x1b5bd8;

label_0x1b5bd4: ;
    return 0;
    r7 = hook_or_fn_0x1b2bb8(arg0);
    goto label_0x1b5bcc;

label_0x1b5bcc: ;
label_0x1b5bd8: ;
label_0x1b5be8: ;
    return (DYVal)DYVal();
}

// [0x1b5bf4..0x1b648c] // Keys: DYInsDYskinAppearanceMode, DYInsDYskinUserDetailStyle, DYInsStyleHomeTheme, DYInsStyleOtherProfileUI | Refs: DAIConfig, DAIJokerQuickButtonTarget, NSUserDefaults, UIApplication
DYVal hook_or_fn_0x1b5bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    double d10 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0[0x20]) goto label_0x1b5cf4;
    r1 = DYMsg(arg0[0x20], @selector(viewIfLoaded));
    if (!r1) goto label_0x1b5cf4;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(jokerEnabled));
    if (!(r3 & 1)) goto label_0x1b5cf4;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), @"DYInsStyleOtherProfileUI");
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(integerForKey:), @"DYInsDYskinUserDetailStyle");
    r8 = DYMsg(arg0[0x20], @selector(view));
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(integerForKey:), @"DYInsStyleHomeTheme");
    if (r10 == 1) goto label_0x1b5d28;
    if (r10 != 2) goto label_0x1b5d30;
    goto label_0x1b5eb8;

label_0x1b5cf4: ;
    r11 = DYMsg(g_data_0x88ba40, @selector(removeFromSuperview));
    if (stack_chk_guard != v8) goto label_0x1b6484;
    return DYMsg(g_data_0x88ba40, @selector(setHidden:), 1);

label_0x1b5d28: ;
    goto label_0x1b5eb8;

label_0x1b5d30: ;
    if (!r8) goto label_0x1b5dc4;
    r12 = DYMsg(r8, @selector(window));
    if (!r12) goto label_0x1b5dc4;
    r13 = DYMsg(r8, @selector(window));
    r14 = DYMsg(r13, @selector(windowScene));
    if (!r14) goto label_0x1b5dc4;
    r15 = DYMsg(r8, @selector(window));
    r16 = DYMsg(r15, @selector(windowScene));
    r17 = DYMsg(r16, @selector(traitCollection));
    r18 = DYMsg(r17, @selector(userInterfaceStyle));
    if (r18) goto label_0x1b5eb8;
    r19 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r20 = DYMsg(r19, @selector(connectedScenes));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r21) goto label_0x1b5e6c;

label_0x1b5e04: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b5e14;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x1b5e14: ;
    r23 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r23);
    if (!(r24 & 1)) goto label_0x1b5e58;
    r25 = DYMsg(v8[0], @selector(activationState));
    if (r25) goto label_0x1b5e58;
    r26 = DYMsg(v8[0], @selector(traitCollection));
    r27 = DYMsg(r26, @selector(userInterfaceStyle));
    if (r27) goto label_0x1b5eac;
    if ((0 + 1) < r21) goto label_0x1b5e08;
    r28 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r28) goto label_0x1b5e04;
    r29 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r30 = DYMsg(r29, @selector(traitCollection));
    r31 = DYMsg(r30, @selector(userInterfaceStyle));
    goto label_0x1b5eb8;

label_0x1b5eac: ;
    r32 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r33 = DYMsg(r32, @selector(integerForKey:), @"DYInsDYskinAppearanceMode");
    if (r33 != 1) goto label_0x1b5ef4;
    goto label_0x1b5f04;

label_0x1b5ef4: ;

label_0x1b5f04: ;
    if (!(r5 & 1)) goto label_0x1b5f24;
    goto label_0x1b5f28;

label_0x1b5f24: ;

label_0x1b5f28: ;
    if (g_data_0x88ba40) goto label_0x1b6100;
    r34 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r35 = DYMsg(r34, @selector(setFrame:), CGRectMake(0.0, 0.0, 82, 30));
    r36 = DYMsg(r34, @selector(setTag:), 0xf1206);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r38 = DYMsg(r34, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(r34, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 15);
    r41 = DYMsg(r34, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r43 = DYMsg(r34, @selector(layer));
    r44 = DYMsg(r43, @selector(setBorderWidth:), 0.7);
    r45 = DYMsg(r34, @selector(layer));
    r46 = DYMsg(r45, @selector(setZPosition:), DYVal(kCACornerCurveContinuous));
    r47 = DYMsg(r34, @selector(setClipsToBounds:), 1);
    r48 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r49 = DYMsg(r48, @selector(setTag:), 0x2329);
    r50 = DYMsg(r34, @selector(bounds));
    r51 = DYMsg(r48, @selector(setFrame:), CGRectMake(9999, 0.0, 82, 30));
    r52 = DYMsg(r48, @selector(setUserInteractionEnabled:), 0);
    r53 = DYMsg(r34, @selector(addSubview:), r48);
    r54 = DYMsg(r48, @selector(contentView));
    r55 = DYMsg(r54, @selector(bounds));
    r56 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9999, 0.0, 82, 30));
    r57 = DYMsg(r56, @selector(setTag:), 0x232a);
    r58 = DYMsg(r56, @selector(setText:), @"伪装主页");
    r59 = DYMsg(r56, @selector(setTextAlignment:), 1);
    r60 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r61 = DYMsg(r56, @selector(setFont:), r60);
    r62 = DYMsg(r56, @selector(setUserInteractionEnabled:), 0);
    r63 = DYMsg(r48, @selector(contentView));
    r64 = DYMsg(r63, @selector(addSubview:), r56);
    r65 = DYMsg(objc_getClass("DAIJokerQuickButtonTarget"), @selector(shared));
    r66 = DYMsg(r34, @selector(addTarget:action:forControlEvents:), r65, @selector(quickJokerTapped), 64);
    g_data_0x88ba40 = r34;

label_0x1b6100: ;
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x1b6158;
    r67 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:");
    r68 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r67);
    if (!(r68 & 1)) goto label_0x1b6154;
    r69 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", r67);
    r70 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r69, 0);
    goto label_0x1b6158;
    if (r69 != 1) goto label_0x1b6488;
    r71 = DYCallSDK(objc_begin_catch, r70, r69, 0);
    r72 = DYCallSDK(objc_end_catch, r71, r69, 0);

label_0x1b6154: ;

label_0x1b6158: ;
    r73 = DYMsg(objc_getClass("UIVisualEffect"), @selector(class));
    r74 = DYCallSDK(objc_opt_isKindOfClass, 0, r73);
    if ((r74 & 1)) goto label_0x1b619c;
    r75 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((1 != 0) ? DYVal(11 ) : DYVal(16)));
    r76 = DYMsg(g_data_0x88ba40, @selector(viewWithTag:), 0x2329);
    r77 = DYMsg(g_data_0x88ba40, @selector(viewWithTag:), 0x232a);
    r78 = DYMsg(r76, @selector(setEffect:), r75);
    r79 = DYMsg(r76, @selector(setOverrideUserInterfaceStyle:), ((1 != 0) ? 1 : (1 + 1)));
    if (!1) goto label_0x1b6218;
    r80 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r81 = DYMsg(r80, @selector(colorWithAlphaComponent:), ((1 != 0) ? 1 : (1 + 1)));
    goto label_0x1b6240;

label_0x1b6218: ;
    r82 = DYMsg(v0, @selector(whiteColor));
    r83 = DYMsg(r82, @selector(colorWithAlphaComponent:), v2);
    r84 = DYMsg(r83, @selector(CGColor));
    r85 = DYMsg(g_data_0x88ba40, @selector(layer));
    r86 = DYMsg(r85, @selector(setBorderColor:), r84);
    if (!(1 & 1)) goto label_0x1b629c;
    r87 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r84, v3, v4, v5);
    goto label_0x1b62b4;
    r88 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x1b62b4: ;
    r89 = DYMsg(r77, @selector(setTextColor:), v0);
    r90 = DYMsg(0x88b000, @selector(view));
    r91 = DYMsg(g_data_0x88ba40, @selector(superview));
    if (((r91 == r90) & 1)) goto label_0x1b6310;
    r92 = DYMsg(g_data_0x88ba40, @selector(removeFromSuperview));
    r93 = DYMsg(r90, @selector(addSubview:), g_data_0x88ba40);

label_0x1b6310: ;
    r94 = DYMsg(0x88b000, @selector(view));
    r95 = DYMsg(r94, @selector(safeAreaInsets));
    r96 = DYMsg(r90, @selector(bounds));
    if (d2 <= 100) goto label_0x1b6368;
    r97 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r98 = DYMsg(r97, @selector(bounds));

label_0x1b6368: ;
    r99 = DYMsg(g_data_0x88ba40, @selector(setTag:), 0xf1206);
    r100 = DYMsg(g_data_0x88ba40, @selector(setFrame:), CGRectMake(((d8 + -82) + -16), (d10 + d9), 82, 30));
    r101 = DYMsg(g_data_0x88ba40, @selector(bounds));
    r102 = DYMsg(r76, @selector(setFrame:), CGRectMake(((d8 + -82) + -16), (d10 + d9), 82, 30));
    r103 = DYMsg(r76, @selector(contentView));
    r104 = DYMsg(r103, @selector(bounds));
    r105 = DYMsg(r77, @selector(setFrame:), CGRectMake(((d8 + -82) + -16), (d10 + d9), 82, 30));
    r106 = DYMsg(g_data_0x88ba40, @selector(setAutoresizingMask:), 33);
    r107 = DYMsg(g_data_0x88ba40, @selector(layer));
    r108 = DYMsg(r107, @selector(setMask:), 0);
    r109 = DYMsg(g_data_0x88ba40, @selector(setAlpha:), 1);
    r110 = DYMsg(g_data_0x88ba40, @selector(setUserInteractionEnabled:), 1);
    r111 = DYMsg(g_data_0x88ba40, @selector(setHidden:), 0);
    r112 = DYMsg(g_data_0x88ba40, @selector(layer));
    r113 = DYMsg(r112, @selector(setZPosition:), 0);
    r114 = DYMsg(r90, @selector(bringSubviewToFront:), g_data_0x88ba40);
    if (stack_chk_guard != 0x88b000) goto label_0x1b6484;
    return 0x88b000;

label_0x1b6484: ;

label_0x1b6488: ;
    r115 = __Unwind_Resume();

label_0x1b5dc4: ;
label_0x1b5e08: ;
label_0x1b5e58: ;
label_0x1b5e6c: ;
label_0x1b5eb8: ;
label_0x1b619c: ;
label_0x1b6240: ;
label_0x1b629c: ;
    return (DYVal)DYVal();
}

// [0x1b648c..0x1b676c] // Refs: DAIJokerProfile, DAIMiniAppAdSkip
DYVal hook_or_fn_0x1b648c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x30, local_0x58, local_0x8, local_0x80;
    DYVal v0, v29;
    if (!g_data_0x88d590) goto label_0x1b64c4;
    return (g_data_0x88d590)(arg0, arg1, arg2, arg3);

label_0x1b64c4: ;
    r1 = DYMsg(objc_getClass("DAIMiniAppAdSkip"), @selector(handleViewControllerDidAppear:), arg0);
    r2 = hook_or_fn_0x1b19b8(arg0, arg0);
    if (!r2) goto label_0x1b6568;
    (*DYVal(0x88d570)) = /* weak */ arg0;
    r3 = hook_or_fn_0x1b5890(0, arg0, arg0);
    r4 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r4) goto label_0x1b674c;
    if (!g_data_0x88d560) goto label_0x1b674c;
    if ((g_data_0x88be11 & 1)) goto label_0x1b674c;
    r5 = hook_or_fn_0x1b1f2c(g_data_0x88d560, arg0, arg0);
    r6 = DYMsg(g_data_0x88d560, @selector(rawTargetUserModel));
    if (r6) goto label_0x1b6538;
    r7 = hook_or_fn_0x1b845c(r6, arg0, arg0);

label_0x1b6538: ;
    r8 = DYMsg(g_data_0x88d560, @selector(uid));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1b661c;
    r10 = DYMsg(g_data_0x88d560, @selector(uid));
    goto label_0x1b6628;

label_0x1b6568: ;
    r11 = hook_or_fn_0x1b58dc(arg0);
    if (!r11) goto label_0x1b6614;
    (*DYVal(0x88d578)) = /* weak */ r11;
    r12 = hook_or_fn_0x1b5890(r11, r11);
    *(v29 - 0x58) = /* weak */ r11;
    r13 = DYCallSDK(dispatch_time, 0, 0xee6b280);
    r14 = DYCallSDK(dispatch_after, r13, dispatch_main_q, &local_0x30);
    r15 = DYCallSDK(dispatch_time, 0, 0x2cb41780, &local_0x30);
    r16 = DYCallSDK(dispatch_after, r15, dispatch_main_q, &local_0x8);
    goto label_0x1b674c;

label_0x1b661c: ;
    r17 = DYMsg(v0, @selector(nickname));
    r18 = hook_or_fn_0x1b85c0(arg0, 0);
    if (!r18) goto label_0x1b665c;
    if (!g_data_0x88d568) goto label_0x1b665c;
    r19 = DYMsg(g_data_0x88d568, @selector(isEqualToString:), r17);
    goto label_0x1b6660;

label_0x1b665c: ;

label_0x1b6660: ;
    *(dispatch_main_q + 0xe11) = 1;
    g_data_0x88d568 = r17;
    r20 = hook_or_fn_0x1b1fc4(arg0, 0, 1);
    r21 = hook_or_fn_0x1b24a4(arg0, 0, 1);
    r22 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r22) goto label_0x1b66ac;
    r23 = DYMsg(arg0, @selector(viewIfLoaded));
    r24 = hook_or_fn_0x1b2694(r23, 0, 1);

label_0x1b66ac: ;
    *(v29 - 0x58) = /* weak */ arg0;
    r25 = DYCallSDK(dispatch_time, 0, 0x1908b100);
    r26 = DYCallSDK(dispatch_after, r25, dispatch_main_q, &local_0x80);
    r27 = DYCallSDK(dispatch_time, 0, 0x50775d80, &local_0x80);
    r28 = DYCallSDK(dispatch_after, r27, dispatch_main_q, &local_0x58);
    return arg0;

label_0x1b6614: ;
label_0x1b6628: ;
label_0x1b674c: ;
    return (DYVal)DYVal();
}

// [0x1b676c..0x1b67c0]
DYVal hook_or_fn_0x1b676c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!g_data_0x88d598) goto label_0x1b6794;
    return (g_data_0x88d598)(arg0, arg1, arg2, arg3);
    if ((*DYVal(0x88d578)) != arg0) goto label_0x1b67b4;
    (*DYVal(0x88d578)) = /* weak */ 0;
    r1 = hook_or_fn_0x1b5890(0, 0, arg2, arg3);

label_0x1b67b4: ;
    return arg0;

label_0x1b6794: ;
    return (DYVal)DYVal();
}

// [0x1b67c0..0x1b6860] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b67c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(class));
    r2 = hook_or_fn_0x1cbce8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1b6800;
    r3 = (r2)(arg0, arg1, arg2, arg3);
    goto label_0x1b6804;

label_0x1b6800: ;
    r4 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r4) goto label_0x1b6844;
    if (!g_data_0x88d560) goto label_0x1b6844;
    r5 = hook_or_fn_0x1b19b8(arg0);
    if (!r5) goto label_0x1b6844;
    r6 = hook_or_fn_0x1b4820(0);
    if (!r6) goto label_0x1b6844;
    r7 = hook_or_fn_0x1b1f2c(g_data_0x88d560);
    if (r7) goto label_0x1b684c;
    return 0;

label_0x1b6804: ;
label_0x1b6844: ;
label_0x1b684c: ;
    return (DYVal)DYVal();
}

// [0x1b6860..0x1b6bb8] // Refs: DAIJokerProfile, UIView, UIViewController
DYVal hook_or_fn_0x1b6860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal v8;
    r1 = DYMsg(arg0, @selector(class));
    r2 = hook_or_fn_0x1cbce8(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r3) goto label_0x1b6b8c;
    if (!g_data_0x88d560) goto label_0x1b6b8c;
    if (!arg2) goto label_0x1b68ec;
    r4 = hook_or_fn_0x1b0160(arg2, @"isCurrentUser", arg2, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r4, @selector(boolValue), arg2, arg3);
    if (!(r5 & 1)) goto label_0x1b68f4;
    r6 = DYMsg(r4, @selector(boolValue));
    goto label_0x1b68f8;

label_0x1b68ec: ;
    goto label_0x1b6930;

label_0x1b68f4: ;

label_0x1b68f8: ;
    r7 = hook_or_fn_0x1b0160(arg2, @"isMine");
    r8 = DYCallSDK(objc_opt_respondsToSelector, r7, @selector(boolValue));
    if (!(r8 & 1)) goto label_0x1b6928;
    r9 = DYMsg(r7, @selector(boolValue));

label_0x1b6930: ;
    r10 = hook_or_fn_0x1b2eb0();
    r11 = hook_or_fn_0x1b0160(arg3, @"userID");
    r12 = hook_or_fn_0x1b2994(r11, @"userID");
    r13 = DYMsg(r10, @selector(length));
    if (!r13) goto label_0x1b6990;
    r14 = DYMsg(r12, @selector(length));
    if (!r14) goto label_0x1b6990;
    r15 = DYMsg(r12, @selector(isEqualToString:), r10);
    goto label_0x1b6994;

label_0x1b6990: ;
    r16 = hook_or_fn_0x1b2bb8(arg0);
    if ((r16 & 1)) goto label_0x1b6b84;
    r17 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, arg0, r17);
    if (!(r18 & 1)) goto label_0x1b69cc;
    r19 = hook_or_fn_0x1b5b68(arg0, r17);
    if (!r19) goto label_0x1b69cc;
    r20 = hook_or_fn_0x1b19b8(arg0, r17);
    if (!r20) goto label_0x1b6b84;

label_0x1b69cc: ;
    r21 = hook_or_fn_0x1b0160(arg0, @"viewController");
    if (!r21) goto label_0x1b69fc;
    goto label_0x1b6a18;

label_0x1b69fc: ;
    r22 = hook_or_fn_0x1b0160(arg0, @"parentViewController");
    r23 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23);
    if (!(r24 & 1)) goto label_0x1b6a58;
    r25 = hook_or_fn_0x1b2bb8(r22, r23);
    if (!(r25 & 1)) goto label_0x1b6a40;

label_0x1b6a38: ;
    goto label_0x1b6a5c;

label_0x1b6a40: ;
    r26 = hook_or_fn_0x1b5b68(r22);
    if (!r26) goto label_0x1b6a58;
    r27 = hook_or_fn_0x1b19b8(r22);
    if (!(r27 & 1)) goto label_0x1b6a38;

label_0x1b6a58: ;
    if ((v8 & 1)) goto label_0x1b6b84;
    if ((0 & 1)) goto label_0x1b6b84;
    r28 = DYMsg(objc_getClass("UIView"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, arg0, r28);
    if (!(r29 & 1)) goto label_0x1b6a98;
    goto label_0x1b6ab4;

label_0x1b6a98: ;
    r30 = hook_or_fn_0x1b0160(arg0, @"view");

label_0x1b6ab4: ;
    r31 = DYMsg(objc_getClass("UIView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31);
    if (!(r32 & 1)) goto label_0x1b6ad4;
    r33 = hook_or_fn_0x1b8358(r30, r31);
    goto label_0x1b6ad8;

label_0x1b6ad4: ;
    r34 = hook_or_fn_0x1b19b8(arg0);
    if ((r34 & 1)) goto label_0x1b6b4c;
    r35 = DYMsg(arg0, @selector(class));
    r36 = DYCallSDK(NSStringFromClass, r35);
    r37 = DYMsg(r36, @selector(containsString:), @"MyProfile");
    if ((r37 & 1)) goto label_0x1b6b48;
    r38 = DYMsg(r10, @selector(length));
    if (!r38) goto label_0x1b6b44;
    r39 = DYMsg(r12, @selector(length));
    if (!r39) goto label_0x1b6b44;
    r40 = DYMsg(r12, @selector(isEqualToString:), r10);
    if ((v8 & 1)) goto label_0x1b6b48;
    r41 = DYMsg(r10, @selector(length));
    if (r41) goto label_0x1b6b74;
    r42 = hook_or_fn_0x1b7ba4(r41, r10);
    if (r42) goto label_0x1b6b4c;
    goto label_0x1b6b7c;

label_0x1b6b44: ;
    if (!(arg3 & 1)) goto label_0x1b6b28;
    r43 = hook_or_fn_0x1b1f2c(g_data_0x88d560);
    if (!r43) goto label_0x1b6b74;
    goto label_0x1b6b78;

label_0x1b6b74: ;

label_0x1b6b8c: ;
    if (!r2) goto label_0x1b6ba0;
    r44 = (r2)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x1b6928: ;
label_0x1b6994: ;
label_0x1b6a18: ;
label_0x1b6a5c: ;
label_0x1b6ad8: ;
label_0x1b6b28: ;
label_0x1b6b48: ;
label_0x1b6b4c: ;
label_0x1b6b78: ;
label_0x1b6b7c: ;
label_0x1b6b84: ;
label_0x1b6ba0: ;
    return (DYVal)DYVal();
}

// [0x1b6bb8..0x1b6e04] // Refs: DAIJokerProfile, UILabel, UIView
DYVal hook_or_fn_0x1b6bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal cond, v30;
    r1 = DYMsg(arg0, @selector(class));
    r2 = hook_or_fn_0x1cbce8(r1, arg1, arg2, v30);
    if (!r2) goto label_0x1b6bf0;
    r3 = (r2)(arg0, arg1, arg2, v30);
    r4 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r4) goto label_0x1b6df4;
    if (!g_data_0x88d560) goto label_0x1b6df4;
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg2, v30);
    if (((cond != 0) ? DYVal(arg0 ) : DYVal(0))) goto label_0x1b6c90;
    r7 = hook_or_fn_0x1b0160(arg0, @"view", arg2, v30);
    if (!r7) goto label_0x1b6c4c;
    goto label_0x1b6c68;

label_0x1b6c4c: ;
    r8 = hook_or_fn_0x1b0160(arg0, @"socialStatisticView");
    r9 = DYMsg(objc_getClass("UIView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x1b6c88;
    goto label_0x1b6c8c;

label_0x1b6c88: ;
    r11 = hook_or_fn_0x1b0160(arg0, @"isCurrentUser");
    if (!r11) goto label_0x1b6cb8;
    goto label_0x1b6cd4;

label_0x1b6cb8: ;
    r12 = hook_or_fn_0x1b0160(arg0, @"isMine");
    r13 = DYCallSDK(objc_opt_respondsToSelector, r12, @selector(boolValue));
    if (!(r13 & 1)) goto label_0x1b6cf4;
    r14 = DYMsg(r12, @selector(boolValue));
    if ((r14 & 1)) goto label_0x1b6d04;
    goto label_0x1b6dec;

label_0x1b6cf4: ;
    if (!0) goto label_0x1b6dec;
    r15 = hook_or_fn_0x1b8358(0);
    if (!r15) goto label_0x1b6dec;

label_0x1b6d04: ;
    r16 = hook_or_fn_0x1b0160(arg0, @"praiseLabel");
    r17 = hook_or_fn_0x1b0160(arg0, @"followLabel");
    r18 = hook_or_fn_0x1b0160(arg0, @"fansLabel");
    r19 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r16, r19);
    if (!(r20 & 1)) goto label_0x1b6d88;
    r21 = DYMsg(g_data_0x88d560, @selector(totalFavorited));
    r22 = hook_or_fn_0x1b0d2c(r21, r19);
    r23 = DYMsg(r16, @selector(setText:), r22);
    r24 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r17, r24, r22);
    if (!(r25 & 1)) goto label_0x1b6db4;
    r26 = DYMsg(g_data_0x88d560, @selector(followingCount));
    r27 = hook_or_fn_0x1b0d2c(r26, r24, r22);
    r28 = DYMsg(r17, @selector(setText:), r27);
    r29 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r18, r29, r27);
    if (!(r30 & 1)) goto label_0x1b6de0;
    r31 = DYMsg(g_data_0x88d560, @selector(followerCount));
    r32 = hook_or_fn_0x1b0d2c(r31, r29, r27);
    r33 = DYMsg(r18, @selector(setText:), r32);
    return arg0;

label_0x1b6bf0: ;
label_0x1b6c68: ;
label_0x1b6c8c: ;
label_0x1b6c90: ;
label_0x1b6cd4: ;
label_0x1b6d88: ;
label_0x1b6db4: ;
label_0x1b6de0: ;
label_0x1b6dec: ;
label_0x1b6df4: ;
    return (DYVal)DYVal();
}

// [0x1b6e04..0x1b6f64] // Refs: DAIConfig, DAIJokerProfile
DYVal hook_or_fn_0x1b6e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b6f40;
    if ((g_data_0x88be11 & 1)) goto label_0x1b6f40;
    r2 = hook_or_fn_0x1b0160(arg0, @"pageContext", arg2, arg3);
    if (!r2) goto label_0x1b6e58;
    goto label_0x1b6e6c;
    r3 = hook_or_fn_0x1b0160(arg0, @"context", arg2, arg3);
    r4 = hook_or_fn_0x1b0160(r3, @"isCurrentUser", arg2, arg3);
    if (!r4) goto label_0x1b6e90;
    goto label_0x1b6eac;
    r5 = hook_or_fn_0x1b0160(arg0, @"isCurrentUser", arg2, arg3);
    if (!r5) goto label_0x1b6ec8;

label_0x1b6eac: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r5, @selector(boolValue));
    if (!(r6 & 1)) goto label_0x1b6ec8;
    r7 = DYMsg(r5, @selector(boolValue));
    if ((r7 & 1)) goto label_0x1b6ed0;
    goto label_0x1b6f38;

label_0x1b6ec8: ;
    r8 = hook_or_fn_0x1b7ba4();
    if (!r8) goto label_0x1b6f38;

label_0x1b6ed0: ;
    r9 = hook_or_fn_0x1b7ba4();
    if (!r9) goto label_0x1b6f38;
    r10 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(jokerPullRefreshRestore));
    if ((r11 & 1)) goto label_0x1b6f38;
    r12 = DYCallSDK(dispatch_time, 0, 0x17d78400);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, __global_block_0x1b8430);
    r14 = DYCallSDK(dispatch_time, 0, 0x3e95ba80, __global_block_0x1b8430);
    r15 = DYCallSDK(dispatch_after, r14, dispatch_main_q, __global_block_0x1b8404);

label_0x1b6f40: ;
    if (!g_data_0x88d5a0) goto label_0x1b6f54;
    return (g_data_0x88d5a0)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x1b6e58: ;
label_0x1b6e6c: ;
label_0x1b6e90: ;
label_0x1b6f38: ;
label_0x1b6f54: ;
    return (DYVal)DYVal();
}

// [0x1b6f64..0x1b7070] // Refs: DAIConfig, DAIJokerProfile, UIScrollView
DYVal hook_or_fn_0x1b6f64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d1 = 0.0, d10 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b7048;
    if ((g_data_0x88be11 & 1)) goto label_0x1b7048;
    r2 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1b7048;
    r4 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(jokerPullRefreshRestore));
    if (!r5) goto label_0x1b7020;
    r6 = DYMsg(arg2, @selector(adjustedContentInset));
    r7 = DYMsg(arg2, @selector(contentOffset));
    if ((d10 - d1) <= 90) goto label_0x1b7020;
    if (d8 > 0.1) goto label_0x1b7020;
    r8 = hook_or_fn_0x1b8358(arg2, r2, arg2, arg3);
    if (!r8) goto label_0x1b7020;
    r9 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(restoreOriginalProfileWithToast:), 1);

label_0x1b7020: ;
    r10 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r10) goto label_0x1b7048;
    if (!(*DYVal(0x88d570))) goto label_0x1b7048;
    r11 = hook_or_fn_0x1b24a4((*DYVal(0x88d570)));

label_0x1b7048: ;
    if (!g_data_0x88d5a8) goto label_0x1b7060;
    return (g_data_0x88d5a8)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x1b7060: ;
    return (DYVal)DYVal();
}

// [0x1b7070..0x1b7134]
DYVal hook_or_fn_0x1b7070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal w8;
    r1 = hook_or_fn_0x1b823c(arg3, arg1, arg2, arg3);
    if (!r1) goto label_0x1b70b8;
    if (arg2) goto label_0x1b70b8;
    if (!arg3) goto label_0x1b70b8;
    r2 = hook_or_fn_0x1b82e0(arg3, arg1, arg2, arg3);

label_0x1b70b8: ;
    if (!g_data_0x88d5b0) goto label_0x1b70f0;
    r3 = (g_data_0x88d5b0)(arg0, arg1, r2, arg3);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x1b70ec;
    r5 = DYMsg(r3, @selector(isEqualToString:), @"0");
    if (!r5) goto label_0x1b7120;

label_0x1b70f0: ;
    if ((((arg3 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x1b711c;
    r6 = hook_or_fn_0x1b82e0(arg3);
    r7 = hook_or_fn_0x1b0d2c(r6);
    goto label_0x1b7120;
    return @"";

label_0x1b70ec: ;
label_0x1b711c: ;
label_0x1b7120: ;
    return (DYVal)DYVal();
}

// [0x1b7134..0x1b7250] // Refs: NSNumber
DYVal hook_or_fn_0x1b7134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w8;
    r1 = hook_or_fn_0x1b823c(arg3, arg1, arg2, arg3);
    if (!r1) goto label_0x1b71c8;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(longLongValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b7190;
    r3 = DYMsg(arg2, @selector(longLongValue));
    goto label_0x1b7194;

label_0x1b7190: ;

label_0x1b7194: ;
    if (!arg3) goto label_0x1b71c8;
    if (!w8) goto label_0x1b71c8;
    r4 = hook_or_fn_0x1b82e0(arg3);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r4);

label_0x1b71c8: ;
    if (!g_data_0x88d5b8) goto label_0x1b7200;
    r6 = (g_data_0x88d5b8)(arg0, arg1, r5, arg3);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1b71fc;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"0");
    if (!r8) goto label_0x1b7234;

label_0x1b7200: ;
    if ((((arg3 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x1b722c;
    r9 = hook_or_fn_0x1b82e0(arg3);
    r10 = hook_or_fn_0x1b0d2c(r9);
    goto label_0x1b7234;

label_0x1b722c: ;
    return @"";

label_0x1b71fc: ;
label_0x1b7234: ;
    return (DYVal)DYVal();
}

// [0x1b7250..0x1b72b4]
DYVal hook_or_fn_0x1b7250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4;
    if (!v4) goto label_0x1b728c;
    r1 = hook_or_fn_0x1b823c(v4, arg1, arg2, arg3);
    if (!r1) goto label_0x1b728c;
    r2 = hook_or_fn_0x1b44a0(v4, arg1, arg2, arg3);

label_0x1b728c: ;
    if (!g_data_0x88d5c0) goto label_0x1b72a0;
    return (g_data_0x88d5c0)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x1b72a0: ;
    return (DYVal)DYVal();
}

// [0x1b72b4..0x1b7390]
DYVal hook_or_fn_0x1b72b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v5;
    r1 = hook_or_fn_0x1b7cac(arg2, arg3, arg2, arg3);
    if (!v5) goto label_0x1b7340;
    if (r1 == arg3) goto label_0x1b7340;
    r2 = DYMsg(v5, @selector(copy));
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b736c;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r1);
    goto label_0x1b7370;

label_0x1b736c: ;
    return 0;

label_0x1b7340: ;
label_0x1b7370: ;
    return (DYVal)DYVal();
}

// [0x1b7390..0x1b7458]
DYVal hook_or_fn_0x1b7390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v5;
    r1 = hook_or_fn_0x1b7cac(arg2, arg3, arg2, arg3);
    if (!v5) goto label_0x1b7420;
    if (r1 == arg3) goto label_0x1b7420;
    r2 = DYMsg(v5, @selector(copy));
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b743c;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r1);
    return arg1;

label_0x1b7420: ;
label_0x1b743c: ;
    return (DYVal)DYVal();
}

// [0x1b7458..0x1b752c]
DYVal hook_or_fn_0x1b7458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v4;
    r1 = hook_or_fn_0x1b7cac(arg2, arg3, arg2, arg3);
    if (!v4) goto label_0x1b74e4;
    if (r1 == arg3) goto label_0x1b74e4;
    r2 = DYMsg(v4, @selector(copy));
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b7508;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r1);
    goto label_0x1b750c;

label_0x1b7508: ;
    return 0;

label_0x1b74e4: ;
label_0x1b750c: ;
    return (DYVal)DYVal();
}

// [0x1b752c..0x1b75e8]
DYVal hook_or_fn_0x1b752c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v4;
    r1 = hook_or_fn_0x1b7cac(arg2, arg3, arg2, arg3);
    if (!v4) goto label_0x1b75b4;
    if (r1 == arg3) goto label_0x1b75b4;
    r2 = DYMsg(v4, @selector(copy));
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b75cc;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r1);
    return arg1;

label_0x1b75b4: ;
label_0x1b75cc: ;
    return (DYVal)DYVal();
}

// [0x1b75e8..0x1b76dc]
DYVal hook_or_fn_0x1b75e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v6;
    r1 = hook_or_fn_0x1b7cac(arg2, arg3, arg2, arg3);
    if (!v6) goto label_0x1b7680;
    if (r1 == arg3) goto label_0x1b7680;
    r2 = DYMsg(v6, @selector(copy));

label_0x1b7680: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b76b8;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r1);
    goto label_0x1b76bc;

label_0x1b76b8: ;
    return 0;

label_0x1b76bc: ;
    return (DYVal)DYVal();
}

// [0x1b76dc..0x1b77d4]
DYVal hook_or_fn_0x1b76dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v6;
    r1 = hook_or_fn_0x1b7cac(arg2, arg3, arg2, arg3);
    if (!v6) goto label_0x1b7778;
    if (r1 == arg3) goto label_0x1b7778;
    r2 = DYMsg(v6, @selector(copy));

label_0x1b7778: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b77ac;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r1);
    goto label_0x1b77b0;

label_0x1b77ac: ;
    return 0;

label_0x1b77b0: ;
    return (DYVal)DYVal();
}

// [0x1b77d4..0x1b7a48] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b77d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v1, v30;
    if (!arg2) goto label_0x1b7a10;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b7a10;
    if (!g_data_0x88d560) goto label_0x1b7a10;
    r2 = hook_or_fn_0x1b0160(arg2, @"urlString", arg2, v30);
    if (r2) goto label_0x1b7844;
    r3 = hook_or_fn_0x1b0160(arg2, @"URLString", arg2, v30);

label_0x1b7844: ;
    r4 = hook_or_fn_0x1b2994(r3);
    if (r2) goto label_0x1b7860;
    r5 = DYMsg(r4, @selector(containsString:), @"/aweme/v1/aweme/post");
    if (!r5) goto label_0x1b7a0c;
    r6 = hook_or_fn_0x1b0160(arg2, @"params", @"/aweme/v1/aweme/post");
    r7 = hook_or_fn_0x1b7cac(r4, r6, @"/aweme/v1/aweme/post");
    if (!r7) goto label_0x1b78bc;
    if (r7 == r6) goto label_0x1b78bc;
    r8 = hook_or_fn_0x1b2f58(arg2, @"params", r7);

label_0x1b78bc: ;
    r9 = hook_or_fn_0x1b2f04();
    r10 = hook_or_fn_0x1b2eb0(r9);
    r11 = DYMsg(r9, @selector(length));
    if (!r11) goto label_0x1b795c;
    r12 = DYMsg(g_data_0x88d560, @selector(secUid));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x1b7950;
    r14 = DYMsg(r4, @selector(containsString:), r9);
    if (!r14) goto label_0x1b795c;
    r15 = DYMsg(g_data_0x88d560, @selector(secUid));
    r16 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), r9, r15);
    goto label_0x1b7954;

label_0x1b7950: ;
    r17 = DYMsg(r10, @selector(length));
    if (!r17) goto label_0x1b79c8;
    r18 = DYMsg(g_data_0x88d560, @selector(uid));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x1b79bc;
    r20 = DYMsg(r4, @selector(containsString:), r10);
    if (!r20) goto label_0x1b79c8;
    r21 = DYMsg(g_data_0x88d560, @selector(uid));
    r22 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), r10, r21);

label_0x1b79bc: ;
    goto label_0x1b79cc;

label_0x1b79c8: ;

label_0x1b79cc: ;
    r23 = DYMsg(r22, @selector(isEqualToString:), r4);
    if ((r23 & 1)) goto label_0x1b79f8;
    r24 = hook_or_fn_0x1b2f58(arg2, @"urlString", r22);
    r25 = hook_or_fn_0x1b2f58(arg2, @"URLString", r22);
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b7a30;
    r26 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2);
    goto label_0x1b7a34;

label_0x1b7a30: ;
    return 0;

label_0x1b7860: ;
label_0x1b7954: ;
label_0x1b795c: ;
label_0x1b79f8: ;
label_0x1b7a0c: ;
label_0x1b7a10: ;
label_0x1b7a34: ;
    return (DYVal)DYVal();
}

// [0x1b7a48..0x1b7b18] // Refs: DAIJokerProfile, NSNumber
DYVal hook_or_fn_0x1b7a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b7a7c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1b7a80;

label_0x1b7a7c: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2811);
    r3 = DYMsg(r2, @selector(boolValue));
    r4 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r4) goto label_0x1b7afc;
    if (!(r3 & 1)) goto label_0x1b7aec;

label_0x1b7aa8: ;
    r5 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(longLongValue));
    if (!(r5 & 1)) goto label_0x1b7ac4;
    r6 = DYMsg(0, @selector(longLongValue));
    if (r6 > 0) goto label_0x1b7afc;

label_0x1b7ac4: ;
    r7 = hook_or_fn_0x1b4590(arg1, 0);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r7);
    goto label_0x1b7b04;

label_0x1b7aec: ;
    r9 = hook_or_fn_0x1b7ba4();
    if ((r9 & 1)) goto label_0x1b7aa8;
    if (g_data_0x88be11) goto label_0x1b7aa8;
    return 0;

label_0x1b7a80: ;
label_0x1b7afc: ;
label_0x1b7b04: ;
    return (DYVal)DYVal();
}

// [0x1b7b18..0x1b7ba4] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b7b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b7b40;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1b7b44;

label_0x1b7b40: ;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2811);
    r2 = DYMsg(r1, @selector(boolValue));
    if (0 > 0) goto label_0x1b7b94;
    r3 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r3) goto label_0x1b7b94;
    if (!(r2 & 1)) goto label_0x1b7b84;
    r4 = hook_or_fn_0x1b4590(arg1, 0);
    goto label_0x1b7b94;

label_0x1b7b84: ;
    r5 = hook_or_fn_0x1b7ba4();
    if ((r5 & 1)) goto label_0x1b7b74;
    if (g_data_0x88be11) goto label_0x1b7b74;
    return r4;

label_0x1b7b44: ;
label_0x1b7b74: ;
label_0x1b7b94: ;
    return (DYVal)DYVal();
}

// [0x1b7ba4..0x1b7cac]
DYVal hook_or_fn_0x1b7ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!(*DYVal(0x88d570))) goto label_0x1b7c80;
    r1 = DYMsg((*DYVal(0x88d570)), @selector(viewIfLoaded));
    if (!r1) goto label_0x1b7c98;
    r2 = DYMsg((*DYVal(0x88d570)), @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x1b7c80;
    if (!(*DYVal(0x88d578))) goto label_0x1b7c88;
    r4 = DYMsg((*DYVal(0x88d578)), @selector(viewIfLoaded));
    if (!r4) goto label_0x1b7c90;
    r5 = DYMsg((*DYVal(0x88d578)), @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    goto label_0x1b7c94;

label_0x1b7c80: ;
    goto label_0x1b7ca0;

label_0x1b7c88: ;
    goto label_0x1b7ca0;

label_0x1b7c90: ;

label_0x1b7ca0: ;
    return 1;

label_0x1b7c94: ;
label_0x1b7c98: ;
    return (DYVal)DYVal();
}

// [0x1b7cac..0x1b7fa4] // Refs: DAIJokerProfile, NSDictionary, NSString
DYVal hook_or_fn_0x1b7cac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal cond, v1, v30;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b7e4c;
    if (!g_data_0x88d560) goto label_0x1b7e4c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1b7e4c;
    r4 = DYMsg(arg0, @selector(containsString:), @"/aweme/v1/aweme/post");
    if (!(r4 & 1)) goto label_0x1b7e4c;
    r5 = DYMsg(g_data_0x88d560, @selector(secUid));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1b7d18;
    goto label_0x1b7d38;

label_0x1b7d18: ;
    r7 = DYMsg(g_data_0x88d560, @selector(uid));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1b7e4c;

label_0x1b7d38: ;
    r9 = hook_or_fn_0x1b2eb0();
    r10 = hook_or_fn_0x1b2f04(r9);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg1, r11);
    r13 = DYMsg(((cond != 0) ? DYVal(arg1 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"sec_user_id");
    r14 = hook_or_fn_0x1b2994(r13, r11, @"sec_user_id");
    r15 = DYMsg(((cond != 0) ? DYVal(arg1 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"user_id");
    r16 = hook_or_fn_0x1b2994(r15, r11, @"user_id");
    r17 = DYMsg(r14, @selector(length));
    if (!r17) goto label_0x1b7ddc;
    r18 = DYMsg(r10, @selector(length));
    if (!r18) goto label_0x1b7ddc;
    r19 = DYMsg(r14, @selector(isEqualToString:), r10);
    if (!(r19 & 1)) goto label_0x1b7e40;
    r20 = DYMsg(r16, @selector(length));
    if (!r20) goto label_0x1b7e04;
    r21 = DYMsg(r16, @selector(isEqualToString:), @"0");
    if ((r21 & 1)) goto label_0x1b7e04;
    r22 = DYMsg(r9, @selector(length));
    if (!r22) goto label_0x1b7e04;
    r23 = DYMsg(r16, @selector(isEqualToString:), r9);
    if (!(r23 & 1)) goto label_0x1b7e40;
    r24 = DYMsg(r14, @selector(length));
    if (!r24) goto label_0x1b7e1c;
    r25 = DYMsg(r10, @selector(length));
    if (!r25) goto label_0x1b7e1c;
    r26 = DYMsg(r14, @selector(isEqualToString:), r10);
    if ((r26 & 1)) goto label_0x1b7e8c;
    r27 = DYMsg(r16, @selector(length));
    if (!r27) goto label_0x1b7e38;
    r28 = DYMsg(r9, @selector(length));
    if (!r28) goto label_0x1b7e38;
    r29 = DYMsg(r16, @selector(isEqualToString:), r9);
    if ((r29 & 1)) goto label_0x1b7e8c;
    r30 = DYMsg(r14, @selector(length));
    if (!r30) goto label_0x1b7e68;
    goto label_0x1b7f8c;
    return arg1;
    r31 = DYMsg(r16, @selector(length));
    if (!r31) goto label_0x1b7e7c;
    r32 = DYMsg(r16, @selector(isEqualToString:), @"0");
    if (!r32) goto label_0x1b7e40;

label_0x1b7e7c: ;
    r33 = hook_or_fn_0x1b7ba4();
    if ((r33 & 1)) goto label_0x1b7e8c;
    if (!(g_data_0x88be11 & 1)) goto label_0x1b7e40;

label_0x1b7e8c: ;
    r34 = DYMsg(((cond != 0) ? DYVal(arg1 ) : DYVal(NSDictionary0__struct)), @selector(mutableCopy));
    r35 = DYMsg(g_data_0x88d560, @selector(secUid));
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x1b7ed8;
    r37 = DYMsg(g_data_0x88d560, @selector(secUid));
    r38 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), r37, @"sec_user_id");

label_0x1b7ed8: ;
    r39 = DYMsg(g_data_0x88d560, @selector(uid));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x1b7f18;
    r41 = DYMsg(g_data_0x88d560, @selector(uid));
    r42 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), r41, @"user_id");

label_0x1b7f18: ;
    r43 = DYMsg(r34, @selector(objectForKeyedSubscript:), @"source");
    if (!r43) goto label_0x1b7f48;
    r44 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), @"0", @"source");

label_0x1b7f48: ;
    r45 = DYMsg(r34, @selector(objectForKeyedSubscript:), @"count");
    r46 = DYMsg(r45, @selector(longLongValue));
    if ((r46 - 1) > 16) goto label_0x1b7f88;
    r47 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), 0x801240, @"count");

label_0x1b7f88: ;
    goto label_0x1b7e54;

label_0x1b7ddc: ;
label_0x1b7e04: ;
label_0x1b7e1c: ;
label_0x1b7e38: ;
label_0x1b7e40: ;
label_0x1b7e4c: ;
label_0x1b7e54: ;
label_0x1b7e68: ;
label_0x1b7f8c: ;
    return (DYVal)DYVal();
}

// [0x1b7fa4..0x1b7fdc]
DYVal hook_or_fn_0x1b7fa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1b7fdc(arg1, arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x1b7fcc;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return arg1;

label_0x1b7fcc: ;
    return (DYVal)DYVal();
}

// [0x1b7fdc..0x1b8124] // Refs: DAIJokerProfile, NSArray, NSDictionary
DYVal hook_or_fn_0x1b7fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x1b810c;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b810c;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1b802c;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"aweme_list");
    goto label_0x1b80a8;

label_0x1b802c: ;
    r5 = hook_or_fn_0x1b0160(arg0, @"awemeList");
    if (!r5) goto label_0x1b8058;
    goto label_0x1b80a4;

label_0x1b8058: ;
    r6 = hook_or_fn_0x1b0160(arg0, @"list");
    if (!r6) goto label_0x1b8084;
    goto label_0x1b80a0;

label_0x1b8084: ;
    r7 = hook_or_fn_0x1b0160(arg0, @"dataList");
    r8 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x1b80c0;
    goto label_0x1b80c4;

label_0x1b80c0: ;
    r10 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x1b8104;

label_0x1b80d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b80e8;
    r11 = DYCallSDK(objc_enumerationMutation, 0);
    r12 = hook_or_fn_0x1b44a0((*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x1b80dc;
    r13 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x1b80d8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1b8120;
    return arg0;

label_0x1b8120: ;

label_0x1b80a0: ;
label_0x1b80a4: ;
label_0x1b80a8: ;
label_0x1b80c4: ;
label_0x1b80dc: ;
label_0x1b80e8: ;
label_0x1b8104: ;
label_0x1b810c: ;
    return (DYVal)DYVal();
}

// [0x1b8124..0x1b815c]
DYVal hook_or_fn_0x1b8124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1b7fdc(arg1, arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x1b814c;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return arg1;

label_0x1b814c: ;
    return (DYVal)DYVal();
}

// [0x1b815c..0x1b8194]
DYVal hook_or_fn_0x1b815c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1b7fdc(arg1, arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x1b8184;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return arg1;

label_0x1b8184: ;
    return (DYVal)DYVal();
}

// [0x1b8194..0x1b81cc]
DYVal hook_or_fn_0x1b8194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1b7fdc(arg1, arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x1b81bc;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return arg1;

label_0x1b81bc: ;
    return (DYVal)DYVal();
}

// [0x1b81cc..0x1b8204]
DYVal hook_or_fn_0x1b81cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1b7fdc(arg1, arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x1b81f4;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return arg1;

label_0x1b81f4: ;
    return (DYVal)DYVal();
}

// [0x1b8204..0x1b823c]
DYVal hook_or_fn_0x1b8204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1b7fdc(arg1, arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x1b822c;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return arg1;

label_0x1b822c: ;
    return (DYVal)DYVal();
}

// [0x1b823c..0x1b82e0] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b823c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b82bc;
    if (!arg0) goto label_0x1b82c4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x5c2811, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if ((r3 & 1)) goto label_0x1b82b4;
    r4 = hook_or_fn_0x1b0160(arg0, @"statistics", arg2, arg3);
    if (!r4) goto label_0x1b82c4;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, 0x5c2811, arg2, arg3);
    r6 = DYMsg(r5, @selector(boolValue));
    if (!(r6 & 1)) goto label_0x1b82c4;

label_0x1b82b4: ;
    goto label_0x1b82d0;

label_0x1b82bc: ;
    goto label_0x1b82d0;

label_0x1b82c4: ;
    r7 = hook_or_fn_0x1b7ba4();
    return arg0;

label_0x1b82d0: ;
    return (DYVal)DYVal();
}

// [0x1b82e0..0x1b8358]
DYVal hook_or_fn_0x1b82e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1b0160(arg0, @"statistics", arg2, arg3);
    if (!r1) goto label_0x1b8338;
    r2 = hook_or_fn_0x1b0160(r1, @"playCount", arg2, arg3);
    r3 = DYMsg(r2, @selector(longLongValue));
    if (r3 > 0) goto label_0x1b8344;

label_0x1b8338: ;
    r4 = hook_or_fn_0x1b4590(arg0);
    return r4;

label_0x1b8344: ;
    return (DYVal)DYVal();
}

// [0x1b8358..0x1b8404] // Refs: UIViewController
DYVal hook_or_fn_0x1b8358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;

label_0x1b8380: ;
    if (!arg0) goto label_0x1b83f0;
    if (0 > 27) goto label_0x1b83f0;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x1b83c4;
    r3 = hook_or_fn_0x1b2bb8(arg0, r1);
    if ((r3 & 1)) goto label_0x1b83e4;
    r4 = hook_or_fn_0x1b19b8(arg0, r1);
    if ((r4 & 1)) goto label_0x1b83ec;
    r5 = hook_or_fn_0x1b5b68(arg0, r1);
    if ((r5 & 1)) goto label_0x1b83e4;

label_0x1b83c4: ;
    r6 = DYMsg(arg0, @selector(nextResponder));
    goto label_0x1b8380;

label_0x1b83e4: ;
    goto label_0x1b83f0;

label_0x1b83ec: ;
    return 1;

label_0x1b83f0: ;
    return (DYVal)DYVal();
}

// [0x1b8404..0x1b8430] // GlobalBlock struct @ 0x73fe20 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1b8404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b8428;
    r2 = hook_or_fn_0x1b7ba4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1b8428;
    return hook_or_fn_0x1b1830(0, arg1, arg2, arg3);

label_0x1b8428: ;
    return v0;
}

// [0x1b8430..0x1b845c] // GlobalBlock struct @ 0x73fe00 | Refs: DAIJokerProfile
DYVal __global_block_invoke_0x1b8430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b8454;
    r2 = hook_or_fn_0x1b7ba4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1b8454;
    return hook_or_fn_0x1b1830(0, arg1, arg2, arg3);

label_0x1b8454: ;
    return v0;
}

// [0x1b845c..0x1b85c0] // Refs: AWEProfileResponseModel, AWEUserProfileResponseModel, DAIJokerProfile, NSMutableDictionary
DYVal hook_or_fn_0x1b845c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v0, v1;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b85b8;
    if (!g_data_0x88d560) goto label_0x1b85b8;
    r2 = DYMsg(g_data_0x88d560, @selector(rawTargetUserModel));
    if (r2) goto label_0x1b85b8;
    if ((g_data_0x88be10 & 1)) goto label_0x1b85b8;
    r3 = DYMsg(g_data_0x88d560, @selector(secUid));
    r4 = DYMsg(g_data_0x88d560, @selector(uid));
    r5 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (r5) goto label_0x1b8504;
    r6 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(length));
    if (!r6) goto label_0x1b85b0;

label_0x1b8504: ;
    g_data_0x88be10 = 1;
    r7 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r8 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r8) goto label_0x1b8534;
    r9 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @"sec_user_id");
    r10 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(length));
    if (!r10) goto label_0x1b8544;
    r11 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @"user_id");
    r12 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"other_profile", @"source");
    r13 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(length));
    if (DYCallSDK(NSClassFromString, @"AWEUserProfileResponseModel")) goto label_0x1b8570;
    r14 = hook_or_fn_0x1af6c0(@"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r7, DYCallSDK(NSClassFromString, @"AWEProfileResponseModel"), &local_0x8);

label_0x1b85b8: ;
    return v0;

label_0x1b8534: ;
label_0x1b8544: ;
label_0x1b8570: ;
label_0x1b85b0: ;
    return (DYVal)DYVal();
}

// [0x1b85c0..0x1b8788] // Refs: NSMutableArray, UIViewController
DYVal hook_or_fn_0x1b85c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1b8760;
    if (arg1 == 7) goto label_0x1b8760;
    r1 = hook_or_fn_0x1b0160(arg0, @"dataController", v30, arg3);
    if (!r1) goto label_0x1b8608;
    goto label_0x1b8628;

label_0x1b8608: ;
    r2 = hook_or_fn_0x1b0160(arg0, @"postWorkDataController");
    if (!r2) goto label_0x1b8654;

label_0x1b8628: ;
    r3 = DYCallSDK(objc_getAssociatedObject, r2, 0x5c2810);
    r4 = DYMsg(r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x1b8654;
    goto label_0x1b875c;

label_0x1b8654: ;
    r5 = DYMsg(arg0, @selector(childViewControllers));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r5);
    r7 = DYMsg(@[@"tabContainerVC", @"mergedTabContainerVC", @"currentTabVC", @"postWorkVC"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r7) goto label_0x1b8704;

label_0x1b86a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b86b4;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"tabContainerVC", @"mergedTabContainerVC", @"currentTabVC", @"postWorkVC"]);

label_0x1b86b4: ;
    r9 = hook_or_fn_0x1b0160(arg0, v8[0]);
    r10 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x1b86e8;
    r12 = DYMsg(r6, @selector(containsObject:), r9);
    if ((r12 & 1)) goto label_0x1b86e8;
    r13 = DYMsg(r6, @selector(addObject:), r9);
    if ((0 + 1) < r7) goto label_0x1b86a8;
    r14 = DYMsg(@[@"tabContainerVC", @"mergedTabContainerVC", @"currentTabVC", @"postWorkVC"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r14) goto label_0x1b86a4;
    r15 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r15) goto label_0x1b8754;

label_0x1b8718: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b8728;
    r16 = DYCallSDK(objc_enumerationMutation, r6);
    r17 = hook_or_fn_0x1b85c0((*DYVal(v8))[0], (arg1 + 1));
    if ((r17 & 1)) goto label_0x1b8750;
    if ((0 + 1) < r15) goto label_0x1b871c;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r18) goto label_0x1b8718;
    goto label_0x1b8754;

label_0x1b8750: ;
    if (stack_chk_guard != v8) goto label_0x1b8784;
    return 1;

label_0x1b8784: ;

label_0x1b86a8: ;
label_0x1b86e8: ;
label_0x1b8704: ;
label_0x1b871c: ;
label_0x1b8728: ;
label_0x1b8754: ;
label_0x1b875c: ;
label_0x1b8760: ;
    return (DYVal)DYVal();
}

// [0x1b8788..0x1b881c] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b8788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    g_data_0x88be11 = 0;
    if (!*(arg0 + 0x20)) goto label_0x1b8810;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b8810;
    r2 = hook_or_fn_0x1b7ba4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1b8810;
    r3 = hook_or_fn_0x1b1f2c(g_data_0x88d560, arg1, arg2, arg3);
    r4 = hook_or_fn_0x1b85c0(*(arg0 + 0x20), 0, arg2, arg3);
    r5 = hook_or_fn_0x1b1fc4(*(arg0 + 0x20), 0, arg2, arg3);
    r6 = hook_or_fn_0x1b24a4(*(arg0 + 0x20), 0, arg2, arg3);
    r7 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    if (!r7) goto label_0x1b8810;
    r8 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r9 = hook_or_fn_0x1b2694(r8, 0, arg2, arg3);

label_0x1b8810: ;
    return *(arg0 + 0x20);
}

// [0x1b881c..0x1b8898] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b881c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x1b888c;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b888c;
    r2 = hook_or_fn_0x1b7ba4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1b888c;
    r3 = hook_or_fn_0x1b85c0(*(arg0 + 0x20), 0, arg2, arg3);
    r4 = hook_or_fn_0x1b1fc4(*(arg0 + 0x20), 0, arg2, arg3);
    r5 = hook_or_fn_0x1b24a4(*(arg0 + 0x20), 0, arg2, arg3);
    r6 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    if (!r6) goto label_0x1b888c;
    r7 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r8 = hook_or_fn_0x1b2694(r7, 0, arg2, arg3);

label_0x1b888c: ;
    return *(arg0 + 0x20);
}

// [0x1b8898..0x1b88f0]
DYVal hook_or_fn_0x1b8898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x1b88d0;
    if (*(arg0 + 0x20) == (*DYVal(0x88d578))) goto label_0x1b88d8;

label_0x1b88d0: ;
    return v0;
    r1 = hook_or_fn_0x1b5890(*(arg0 + 0x20));
    return *(arg0 + 0x20);

label_0x1b88d8: ;
    return (DYVal)DYVal();
}

// [0x1b88f0..0x1b8948]
DYVal hook_or_fn_0x1b88f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x1b8928;
    if (*(arg0 + 0x20) == (*DYVal(0x88d578))) goto label_0x1b8930;

label_0x1b8928: ;
    return v0;
    r1 = hook_or_fn_0x1b5890(*(arg0 + 0x20));
    return *(arg0 + 0x20);

label_0x1b8930: ;
    return (DYVal)DYVal();
}

// [0x1b8948..0x1b8994]
DYVal hook_or_fn_0x1b8948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x1b8994..0x1b8bb0] // Keys: dai_joker_saved_target_v32 | Refs: DAIJokerProfile, NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x1b8994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0;
    g_data_0x88be10 = 0;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1b89f8;
    if (!g_data_0x88d560) goto label_0x1b89f8;
    r2 = DYMsg(g_data_0x88d560, @selector(uid));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1b8a00;
    r4 = DYMsg(g_data_0x88d560, @selector(uid));
    goto label_0x1b8a20;

label_0x1b89f8: ;
    return v0;

label_0x1b8a00: ;
    r5 = DYMsg(v0, @selector(secUid));
    r6 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(isEqualToString:), arg0[0x20]);
    if (!r6) goto label_0x1b8ba4;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r7, arg0[0x20]);
    if (!(r8 & 1)) goto label_0x1b8a70;
    r9 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"user");
    r10 = hook_or_fn_0x1afbd4(r9, r7, @"user");
    goto label_0x1b8aac;

label_0x1b8a70: ;
    if (!v0) goto label_0x1b8ba4;
    r11 = hook_or_fn_0x1b0160(@"user");
    if (r11) goto label_0x1b8a94;
    r12 = hook_or_fn_0x1b01c8(arg0[0x28], @"user");
    if (!r12) goto label_0x1b8ba4;
    r13 = DYMsg(r12, @selector(uid));
    r14 = DYMsg(r13, @selector(length));
    if (r14) goto label_0x1b8aec;
    r15 = DYMsg(g_data_0x88d560, @selector(uid));
    r16 = DYMsg(r12, @selector(setUid:), r15);

label_0x1b8aec: ;
    r17 = DYMsg(r12, @selector(secUid));
    r18 = DYMsg(r17, @selector(length));
    if (r18) goto label_0x1b8b24;
    r19 = DYMsg(g_data_0x88d560, @selector(secUid));
    r20 = DYMsg(r12, @selector(setSecUid:), r19);

label_0x1b8b24: ;
    g_data_0x88d560 = r12;
    r21 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r22 = DYMsg(r12, @selector(toDictionary));
    r23 = DYMsg(r21, @selector(setObject:forKey:), r22, @"dai_joker_saved_target_v32");
    r24 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r25 = DYMsg(r24, @selector(synchronize));
    r26 = hook_or_fn_0x1b1830((g_data_0x88d568 == 0), r22, @"dai_joker_saved_target_v32");

label_0x1b8ba4: ;
    return ((r5 == 0) ? DYVal(@"" ) : DYVal(r5));

label_0x1b8a20: ;
label_0x1b8a94: ;
label_0x1b8aac: ;
    return (DYVal)DYVal();
}

// [0x1b8bb0..0x1b8bb4] // GlobalBlock struct @ 0x73fc40
DYVal __global_block_invoke_0x1b8bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1b845c(arg0, arg1, arg2, arg3);
}

// [0x1b8c00..0x1b8c2c] // GlobalBlock struct @ 0x73fc20 | Refs: DAIJokerQuickButtonTarget
DYVal __global_block_invoke_0x1b8c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("DAIJokerQuickButtonTarget"), @selector(alloc)), @selector(init));
    g_data_0x88d580 = r1;
    return g_data_0x88d580;
}

// [0x1b8c70..0x1b8c98]
DYVal hook_or_fn_0x1b8c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba50 != -1) goto label_0x1b8c84;
    return arg0;

label_0x1b8c84: ;
    return DYCallSDK(dispatch_once, 0x88ba50, __global_block_0x1b8c98);
}

// [0x1b8c98..0x1b8cfc] // GlobalBlock struct @ 0x73ffa0 | Refs: AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCopyElement
DYVal __global_block_invoke_0x1b8c98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCopyElement")) goto label_0x1b8cf4;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCopyElement"), @selector(elementTapped), arg2, arg3);
    if (!r1) goto label_0x1b8cf4;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCopyElement"), @selector(elementTapped), arg2, arg3);
    return DYins_GatedHookMethod("DKCommentCopyName", DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCopyElement"), @selector(elementTapped), &hook_or_fn_0x1b8cfc);

label_0x1b8cf4: ;
    return v0;
}

// [0x1b8cfc..0x1b8e90] // Keys: DYInsCommentCopyWithoutName | Refs: NSString, UIPasteboard
DYVal hook_or_fn_0x1b8cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0;
    DYVal v30;
    r1 = DKPrefBool(@"DYInsCommentCopyWithoutName", arg1, v30, arg3);
    if (!r1) goto label_0x1b8e58;
    r2 = hook_or_fn_0x1b8e90(arg0, @"commentPageContext", v30, arg3);
    r3 = hook_or_fn_0x1b8e90(r2, @"params", v30, arg3);
    r4 = hook_or_fn_0x1b8e90(r3, @"selectdComment", v30, arg3);
    r5 = hook_or_fn_0x1b8e90(r4, @"author", v30, arg3);
    r6 = hook_or_fn_0x1b8e90(r5, @"nickname", v30, arg3);
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, v30, arg3);
    if (!(r8 & 1)) goto label_0x1b8dbc;
    r9 = DYMsg(r6, @selector(length));
    goto label_0x1b8dc0;

label_0x1b8dbc: ;
    if (!0) goto label_0x1b8e58;
    r10 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r11 = DYMsg(r10, @selector(changeCount));
    return (g_data_0x88d5d0)(arg0, arg1);
    r12 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r13 = DYMsg(r12, @selector(changeCount));
    if (r13 != r11) goto label_0x1b8e7c;
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return 0;

label_0x1b8e58: ;
    return (g_data_0x88d5d0)(r13, r12, g_data_0x88d5d0);
    r15 = hook_or_fn_0x1b8ef0(0, r11, g_data_0x88d5d0);
    return 0;

label_0x1b8dc0: ;
label_0x1b8e7c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIJokerQuickButtonTarget

@implementation DAIJokerQuickButtonTarget

// [0x1adc3c..0x1adc48]
- (void)quickJokerTapped {
    DYMsg(objc_getClass("DAIJokerProfile"), @selector(triggerFromCurrentScreenAuthor));
    return;
}

// [0x1b8bb4..0x1b8c00]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d588 != -1) goto label_0x1b8be8;

label_0x1b8bd0: ;
    return g_data_0x88d580;

label_0x1b8be8: ;
    r1 = DYCallSDK(dispatch_once, 0x88d588, __global_block_0x1b8c00);
    goto label_0x1b8bd0;
    return (id)DYVal();
}

@end
