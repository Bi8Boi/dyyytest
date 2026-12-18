// ============================================================================
//  DIInsIGCommentSheet.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsIGCommentSheet : UIView <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate, UIGestureRecognizerDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>
//  Layout    : Binary Class @ 0x8873c0 | Instance Size: 392 bytes
//  Members   : 54 ivars, 57 properties, 142 methods, 16 helper/hook funcs
//  Class Refs: AVAudioRecorder, AVAudioSession, AWENetworkService, AWERouter, DIInsIGCommentItem, DIInsIGCommentRowCell, NSArray, NSAttributedString (+34 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3a186c..0x3a18c0]
DYVal hook_or_fn_0x3a186c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(dismissSelf));
    r2 = DYCallSDK(dispatch_time, 0, 0xaba9500, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x8, arg3);
    return arg1;
}

// [0x3a18c0..0x3a18ec]
DYVal hook_or_fn_0x3a18c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setReplyTargetItem:), arg1);
    return *(arg0 + 0x20);
}

// [0x3a18ec..0x3a1918]
DYVal hook_or_fn_0x3a18ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(toggleExpandRepliesForItem:), arg1);
    return *(arg0 + 0x20);
}

// [0x3a1918..0x3a1950]
DYVal hook_or_fn_0x3a1918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(toggleLikeForItem:button:), arg1, arg2);
    return *(arg0 + 0x20);
}

// [0x3a1950..0x3a1ac8] // Refs: AWERouter, NSMutableString, TTKRouter
DYVal hook_or_fn_0x3a1950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(uid));
    r2 = DYMsg(arg0[0x20], @selector(secUID));
    r3 = DYMsg(r1, @selector(length));
    if (r3) goto label_0x3a19a0;
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x3a1aa0;

label_0x3a19a0: ;
    r5 = DYMsg(r1, @selector(length));
    r6 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"aweme://user/profile/%@");
    r7 = DYMsg(r2, @selector(length));
    if (!r7) goto label_0x3a19f0;
    r8 = DYMsg(r6, @selector(appendFormat:), @"?sec_uid=%@");

label_0x3a19f0: ;
    if (DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3a1a14;
    r9 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x3a1a9c;

label_0x3a1a38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3a1a48;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);

label_0x3a1a48: ;
    r11 = DYCallSDK(NSSelectorFromString, v8[0]);
    if (((DYCallSDK(NSClassFromString, @"TTKRouter") == 0) & 1)) goto label_0x3a1a88;
    r12 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"TTKRouter"), r11);
    if (!(r12 & 1)) goto label_0x3a1a88;
    r13 = DYMsg(DYCallSDK(NSClassFromString, @"TTKRouter"), r11, r6);
    goto label_0x3a1a9c;
    if (r11 != 1) goto label_0x3a1ac4;
    r14 = DYCallSDK(objc_begin_catch, r13, r11, r6);
    r15 = DYCallSDK(objc_end_catch, r14, r11, r6);
    if ((0 + 1) < r9) goto label_0x3a1a3c;
    r16 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r16) goto label_0x3a1a38;
    if (stack_chk_guard != v8) goto label_0x3a1ac0;
    return r1;

label_0x3a1ac0: ;

label_0x3a1ac4: ;
    r17 = __Unwind_Resume();

label_0x3a1a14: ;
label_0x3a1a3c: ;
label_0x3a1a88: ;
label_0x3a1a9c: ;
label_0x3a1aa0: ;
    return (DYVal)DYVal();
}

// [0x3a1ac8..0x3a1c5c] // Refs: NSDictionary
DYVal hook_or_fn_0x3a1ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comment");
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"comment", arg3);
    if (!(r3 & 1)) goto label_0x3a1c44;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comment");
    if (!r4) goto label_0x3a1c4c;
    if (!*(arg0 + 0x28)) goto label_0x3a1c4c;
    r5 = DYMsg(arg0[0x20], @selector(isSubReply));
    r6 = DYMsg(arg0[0x20], @selector(parentCID));
    r7 = DYMsg(*(arg0 + 0x28), @selector(videoAuthorUID));
    r8 = hook_or_fn_0x3a1f98(r4, r5, r6, r7);
    if (!r8) goto label_0x3a1c48;
    r9 = DYMsg(r8, @selector(cid));
    r10 = DYMsg(arg0[0x20], @selector(setCid:), r9);
    r11 = DYMsg(r8, @selector(nickname));
    r12 = DYMsg(arg0[0x20], @selector(setNickname:), r11);
    r13 = DYMsg(r8, @selector(uid));
    r14 = DYMsg(arg0[0x20], @selector(setUid:), r13);
    r15 = DYMsg(r8, @selector(secUID));
    r16 = DYMsg(arg0[0x20], @selector(setSecUID:), r15);
    r17 = DYMsg(r8, @selector(avatarURLs));
    r18 = DYMsg(arg0[0x20], @selector(setAvatarURLs:), r17);
    r19 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r20 = DYMsg(r19, @selector(reloadData));
    goto label_0x3a1c48;

label_0x3a1c44: ;
    return arg1;

label_0x3a1c48: ;
label_0x3a1c4c: ;
    return (DYVal)DYVal();
}

// [0x3a1c5c..0x3a1e44] // Refs: AWENetworkService
DYVal hook_or_fn_0x3a1c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, tmp5, tmp6;
    DYVal local_0x58, local_0x8;
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x3a1cbc;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3a1cbc;
    r2 = DYMsg(arg1, @selector(hasPrefix:), @"http");
    if (!r2) goto label_0x3a1cf4;
    goto label_0x3a1d10;

label_0x3a1cbc: ;
    if (!arg3) goto label_0x3a1e2c;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x58);
    goto label_0x3a1e28;

label_0x3a1cf4: ;
    r4 = DYMsg(@"https://aweme.snssdk.com", @selector(stringByAppendingString:), arg1);

label_0x3a1d10: ;
    tmp5 = ((arg0 != 0) ? DYVal(@"postWithURLString) : DYVal(params:completion:" : @"getWithURLString:params:completion:"));
    tmp6 = ((arg0 != 0) ? DYVal(@"postWithURLString) : DYVal(params:headers:completion:" : @"getWithURLString:params:headers:completion:"));
    r7 = DYCallSDK(NSSelectorFromString, tmp5);
    r8 = DYCallSDK(NSSelectorFromString, tmp6);
    r9 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r7);
    if (!(r9 & 1)) goto label_0x3a1db0;
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r7, r4);
    goto label_0x3a1e1c;
    r11 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)), r4, ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)));
    if (!(r11 & 1)) goto label_0x3a1df8;
    r12 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)), r4);
    goto label_0x3a1e1c;
    if (((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)) != 1) goto label_0x3a1e40;
    r13 = DYCallSDK(objc_begin_catch, r12, ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)), r4, ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)));
    r14 = DYCallSDK(objc_end_catch, r13, ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)), r4, ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)));

label_0x3a1df8: ;
    if (!arg3) goto label_0x3a1e20;
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x3a1e40: ;
    r16 = __Unwind_Resume();

label_0x3a1db0: ;
label_0x3a1e1c: ;
label_0x3a1e20: ;
label_0x3a1e28: ;
label_0x3a1e2c: ;
    return (DYVal)DYVal();
}

// [0x3a1e44..0x3a1e74] // Refs: NSError
DYVal hook_or_fn_0x3a1e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DICm", -1, 0);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r1, -1);
    return r1;
}

// [0x3a1e74..0x3a1f60] // Refs: NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3a1e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal cond, v30;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (((cond != 0) ? DYVal(arg1 ) : DYVal(0))) goto label_0x3a1f04;
    r3 = DYMsg(objc_getClass("NSData"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x3a1f00;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg1, 0);
    if (!(r7 & 1)) goto label_0x3a1ef8;
    goto label_0x3a1f04;

label_0x3a1f00: ;

label_0x3a1f04: ;
    if (!arg0[0x20]) goto label_0x3a1f4c;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x3a1ef8: ;
label_0x3a1f4c: ;
    return (DYVal)DYVal();
}

// [0x3a1f60..0x3a1f94] // Refs: NSError
DYVal hook_or_fn_0x3a1f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DICm", -2, 0);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r1, -2);
    return r1;
}

// [0x3a1f94..0x3a1f98]
DYVal hook_or_fn_0x3a1f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x20], arg2, v8[0x10]);
}

// [0x3a1f98..0x3a2530] // Refs: DIInsIGCommentItem, NSArray, NSDate, NSDictionary
DYVal hook_or_fn_0x3a1f98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a2050;
    r3 = hook_or_fn_0x3a2530(arg0, @"text", arg2, arg3);
    r4 = DYMsg(r3, @selector(length));
    if (r4) goto label_0x3a2008;

label_0x3a2008: ;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user");
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"user");
    if (!(r7 & 1)) goto label_0x3a2058;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user");
    goto label_0x3a2060;

label_0x3a2050: ;
    goto label_0x3a2508;

label_0x3a2058: ;
    r9 = DYMsg(objc_getClass("DIInsIGCommentItem"), @selector(new));
    r10 = hook_or_fn_0x3a2530(arg0, @"cid");
    r11 = DYMsg(r9, @selector(setCid:), r10);
    r12 = DYMsg(r9, @selector(setParentCID:), ((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)));
    r13 = hook_or_fn_0x3a2530(NSDictionary0__struct, @"uid", ((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)));
    r14 = DYMsg(r9, @selector(setUid:), r13);
    r15 = hook_or_fn_0x3a2530(NSDictionary0__struct, @"sec_uid", r13);
    r16 = DYMsg(r9, @selector(setSecUID:), r15);
    r17 = hook_or_fn_0x3a2530(NSDictionary0__struct, @"nickname", r15);
    r18 = DYMsg(r17, @selector(length));
    r19 = DYMsg(r9, @selector(setNickname:), ((r18 == 0) ? DYVal(@"抖音用户" ) : DYVal(r17)));
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, NSDictionary0__struct, r20, ((r18 == 0) ? DYVal(@"抖音用户" ) : DYVal(r17)));
    if (!(r21 & 1)) goto label_0x3a22c4;
    r22 = DYMsg(@[@"avatar_thumb", @"avatar_medium", @"avatar_larger"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (!r22) goto label_0x3a22c4;

label_0x3a2188: ;
    if ((*DYVal(v8)) == g_data_0x76c3c8) goto label_0x3a21a4;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"avatar_thumb", @"avatar_medium", @"avatar_larger"]);

label_0x3a21a4: ;
    r24 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), v8[0]);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, v8[0]);
    if (!(r26 & 1)) goto label_0x3a229c;
    r27 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"url_list");
    r28 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"url_list");
    if (!(r29 & 1)) goto label_0x3a2294;
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r31 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r31) goto label_0x3a2270;

label_0x3a2220: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3a2230;
    r32 = DYCallSDK(objc_enumerationMutation, r27);
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r33);
    if (!(r34 & 1)) goto label_0x3a2258;
    r35 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"http");
    if (!r35) goto label_0x3a2258;
    r36 = DYMsg(r30, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r31) goto label_0x3a2224;
    r37 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r37) goto label_0x3a2220;
    r38 = DYMsg(r30, @selector(count));
    if (r38) goto label_0x3a22cc;
    if ((0 + 1) < r22) goto label_0x3a2190;
    r39 = DYMsg(@[@"avatar_thumb", @"avatar_medium", @"avatar_larger"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (r39) goto label_0x3a2188;
    goto label_0x3a22e4;
    r40 = DYMsg(r30, @selector(copy));
    r41 = DYMsg(r37, @selector(setAvatarURLs:), r40);
    r42 = DYMsg(r37, @selector(setText:), @"[图片/表情评论]");
    r43 = hook_or_fn_0x3a25dc(@"url_list", @"create_time", @"[图片/表情评论]", (v29 - 0xf0));
    if (r43 < 1) goto label_0x3a2344;
    r44 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r45 = DYMsg(r44, @selector(timeIntervalSince1970));
    if (0.0 <= 60) goto label_0x3a2350;

label_0x3a2344: ;
    goto label_0x3a2408;

label_0x3a2350: ;
    if (d0 <= 3600) goto label_0x3a2378;
    goto label_0x3a23f8;

label_0x3a2378: ;
    if (d0 <= 86400) goto label_0x3a239c;
    goto label_0x3a23f8;

label_0x3a239c: ;
    if (d0 <= 604800) goto label_0x3a23c4;
    goto label_0x3a23f8;

label_0x3a23c4: ;
    if (d0 <= 3.1536e+07) goto label_0x3a23e8;
    goto label_0x3a23f8;

label_0x3a23e8: ;

label_0x3a23f8: ;
    r46 = DYMsg(v0, @selector(stringWithFormat:), v2);

label_0x3a2408: ;
    r47 = DYMsg(@selector(iconOnlyMode), @selector(setTimeText:), r46);
    r48 = hook_or_fn_0x3a2530(@"url_list", @"label_text", r46);
    r49 = DYMsg(r48, @selector(length));
    if (r49) goto label_0x3a2478;
    r50 = DYMsg(@selector(iconOnlyMode), @selector(length));
    if (!r50) goto label_0x3a2478;
    r51 = DYMsg(@selector(iconOnlyMode), @selector(uid));
    r52 = DYMsg(r51, @selector(isEqualToString:), @selector(iconOnlyMode));
    if (!r52) goto label_0x3a2470;

label_0x3a2470: ;
    r53 = DYMsg(@"[图片/表情评论]", @selector(setLabelText:), @"作者");
    r54 = hook_or_fn_0x3a25dc(@"url_list", @"digg_count", @"作者");
    r55 = DYMsg(@"[图片/表情评论]", @selector(setDiggCount:), r54);
    r56 = hook_or_fn_0x3a25dc(@"url_list", @"user_digged", r54);
    r57 = DYMsg(@"[图片/表情评论]", @selector(setUserDigged:), (r56 > 0));
    if (!(arg1 & 1)) goto label_0x3a24b8;
    goto label_0x3a24c8;

label_0x3a24b8: ;
    r58 = hook_or_fn_0x3a25dc(@"url_list", @"reply_comment_total");

label_0x3a24c8: ;
    r59 = DYMsg(@"[图片/表情评论]", @selector(setReplyTotal:), v2);
    r60 = DYMsg(@"[图片/表情评论]", @selector(setIsSubReply:), arg1);
    r61 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r62 = DYMsg(@"[图片/表情评论]", @selector(setLoadedReplies:), r61);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3a252c;
    return @"[图片/表情评论]";

label_0x3a252c: ;

label_0x3a2060: ;
label_0x3a2190: ;
label_0x3a2224: ;
label_0x3a2230: ;
label_0x3a2258: ;
label_0x3a2270: ;
label_0x3a2294: ;
label_0x3a229c: ;
label_0x3a22c4: ;
label_0x3a22cc: ;
label_0x3a22e4: ;
label_0x3a2478: ;
label_0x3a2508: ;
    return (DYVal)DYVal();
}

// [0x3a2530..0x3a25dc] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x3a2530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a2570;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x3a2574;

label_0x3a2570: ;

label_0x3a2574: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x3a2594;
    goto label_0x3a25c4;

label_0x3a2594: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(stringValue));
    if (!(r6 & 1)) goto label_0x3a25bc;
    r7 = DYMsg(0, @selector(stringValue));
    goto label_0x3a25c4;

label_0x3a25bc: ;
    return @"";

label_0x3a25c4: ;
    return (DYVal)DYVal();
}

// [0x3a25dc..0x3a2658] // Refs: NSDictionary
DYVal hook_or_fn_0x3a25dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a261c;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x3a2620;

label_0x3a261c: ;

label_0x3a2620: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(longLongValue));
    if (!(r4 & 1)) goto label_0x3a263c;
    r5 = DYMsg(0, @selector(longLongValue));
    goto label_0x3a2640;

label_0x3a263c: ;
    return 0;

label_0x3a2640: ;
    return (DYVal)DYVal();
}

// [0x3a2658..0x3a2674]
DYVal hook_or_fn_0x3a2658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3a2674..0x3a27fc] // Refs: NSArray
DYVal hook_or_fn_0x3a2674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!*(arg0 + 0x28)) goto label_0x3a27e0;
    r1 = DYMsg(arg0[0x20], @selector(setLoadingReplies:), 0);
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comments");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"comments", arg3);
    if (!(r4 & 1)) goto label_0x3a26dc;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comments");
    goto label_0x3a26e0;

label_0x3a26dc: ;
    r6 = DYMsg(arg0[0x20], @selector(loadedReplies));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r8) goto label_0x3a2794;

label_0x3a270c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3a271c;
    r9 = DYCallSDK(objc_enumerationMutation, 0);
    r10 = DYMsg(arg0[0x20], @selector(cid));
    r11 = DYMsg(*(arg0 + 0x28), @selector(videoAuthorUID));
    r12 = hook_or_fn_0x3a1f98((*DYVal(v8))[0], 1, r10, r11);
    if (!r12) goto label_0x3a277c;
    r13 = DYMsg(arg0[0x20], @selector(loadedReplies));
    r14 = DYMsg(r13, @selector(addObject:), r12);
    if ((0 + 1) < r8) goto label_0x3a2710;
    r15 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r15) goto label_0x3a270c;
    r16 = DYMsg(arg0[0x20], @selector(loadedReplies));
    r17 = DYMsg(r16, @selector(count));
    r18 = DYMsg(arg0[0x20], @selector(setRepliesExpanded:), (r17 != 0));
    r19 = DYMsg(*(arg0 + 0x28), @selector(rebuildFlatRows));
    r20 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r21 = DYMsg(r20, @selector(reloadData));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3a27f8;
    return arg1;

label_0x3a27f8: ;

label_0x3a26e0: ;
label_0x3a2710: ;
label_0x3a271c: ;
label_0x3a277c: ;
label_0x3a2794: ;
label_0x3a27e0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsIGCommentSheet

@implementation DIInsIGCommentSheet

// [0x39c7f4..0x39def4]
- (id)initWithFrame:(CGRect)frame dark:(BOOL)dark authorName:(id)authorName {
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
    DYVal r305;
    DYVal local_0x100, local_0x110, local_0x60, local_0x88, local_0x90, local_0xde, local_0xdf, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v22, v23, v3, v4, v5, v8, w22, w23;
    double d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGCommentSheet")), @selector(initWithFrame:), CGRectMake(frame, dark, authorName, d3));
    if (!r1) goto label_0x39de9c;
    r2 = hook_or_fn_0x3a315c(0, &local_0xdf, &local_0xde, dark);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_darkMode = w22;
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_videoAuthorName = ((dark == 0) ? DYVal(@"" ) : DYVal(dark));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_topComments = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_flatRows = r4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiButtons = r5;
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_hasMore = 1;
    if (!(v23 & 1)) goto label_0x39c93c;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if ((v22 & 1)) goto label_0x39c970;
    goto label_0x39ca38;

label_0x39c93c: ;
    if (!(v22 & 1)) goto label_0x39ca28;
    r7 = DYMsg(v8[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x39cae0;

label_0x39ca28: ;
    r12 = DYMsg(v0, @selector(whiteColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r17 = DYMsg(r1, @selector(bounds));
    r18 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.4, 0.435294, 0.47451, 1));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_dimView = r18;
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r20 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_dimView, @selector(setBackgroundColor:), r19);
    r21 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_dimView, @selector(setAlpha:), 0.0);
    r22 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(dismissSelf));
    r23 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_dimView, @selector(addGestureRecognizer:), r22);
    r24 = DYMsg(r1, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_dimView);
    r25 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView = r25;
    r26 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(setBackgroundColor:), r12);
    r27 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 32);
    r29 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r31 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(layer));
    r32 = DYMsg(r31, @selector(setMaskedCorners:), 3);
    r33 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(setClipsToBounds:), 1);
    if (!w23) goto label_0x39cc70;
    r34 = hook_or_fn_0x45f1dc(0x5c0000, 0, 1, @selector(dismissSelf));
    r35 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r34);
    r36 = DYMsg(r35, @selector(setTag:), 0xf10ba);
    r37 = DYMsg(r35, @selector(setAutoresizingMask:), 18);
    r38 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(bounds));
    r39 = DYMsg(r35, @selector(setFrame:), CGRectMake(32, 0.435294, 0.47451, 0.52));
    r40 = hook_or_fn_0x45f55c(r35, 0x5c0000, 0, @selector(dismissSelf));
    r41 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(insertSubview:atIndex:), r35, 0);

label_0x39cc70: ;
    r42 = DYMsg(r1, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView);
    r43 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_grabberView = r43;
    r44 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_grabberView, @selector(setBackgroundColor:), r14);
    r45 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_grabberView, @selector(layer));
    r46 = DYMsg(r45, @selector(setCornerRadius:), 1.5);
    r47 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_grabberView);
    r48 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_titleLbl = r48;
    r49 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_grabberView, v3);
    r50 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setFont:), r49);
    r51 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setTextColor:), r13);
    r52 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setTextAlignment:), 1);
    r53 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setText:), @"评论");
    r54 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_titleLbl);
    r55 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, v3);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView = r55;
    r56 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setBackgroundColor:), r12);
    r57 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setSeparatorStyle:), 0);
    r58 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setDataSource:), r1);
    r59 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setDelegate:), r1);
    r60 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setKeyboardDismissMode:), 1);
    r61 = DYMsg(objc_getClass("DIInsIGCommentRowCell"), @selector(class));
    r62 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView, @selector(registerClass:forCellReuseIdentifier:), r61, @"igcm");
    r63 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_tableView);
    r64 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_spinner = r64;
    r65 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_spinner, @selector(setColor:), r14);
    r66 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r67 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_spinner);
    r68 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl = r68;
    r69 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_spinner, @"igcm");
    r70 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setFont:), r69);
    r71 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setTextColor:), r14);
    r72 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setTextAlignment:), 1);
    r73 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setHidden:), 1);
    r74 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl);
    r75 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView = r75;
    r76 = DYMsg(r1[((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView], @selector(setBackgroundColor:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emptyLbl);
    r77 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView);
    r78 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerHairline = r78;
    r79 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerHairline, @selector(setBackgroundColor:), r15);
    r80 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerHairline);
    r81 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner = r81;
    if (r34 != 1) goto label_0x39cf20;
    r82 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerHairline, @"igcm", v4, v5);
    goto label_0x39cf3c;

label_0x39cf20: ;
    r83 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r84 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner, @selector(setBackgroundColor:), r83);
    r85 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner, @selector(setHidden:), 1);
    r86 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner);
    r87 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBannerLbl = r87;
    r88 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner, v3);
    r89 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBannerLbl, @selector(setFont:), r88);
    r90 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBannerLbl, @selector(setTextColor:), r14);
    r91 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBannerLbl);
    r92 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyCancelBtn = r92;
    r93 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyCancelBtn, @selector(setTitle:forState:), @"×", 0);
    r94 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyCancelBtn, @selector(setTitleColor:forState:), r14, 0);
    r95 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r14, 0);
    r96 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyCancelBtn, @selector(titleLabel));
    r97 = DYMsg(r96, @selector(setFont:), r95);
    r98 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyCancelBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(cancelReplyTarget), 64);
    r99 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyBanner, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_replyCancelBtn);
    r100 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewStrip = r100;
    r101 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewStrip, @selector(setBackgroundColor:), r12);
    r102 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewStrip, @selector(setHidden:), 1);
    r103 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewStrip);
    r104 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewIV = r104;
    r105 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewIV, @selector(setContentMode:), 2);
    r106 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewIV, @selector(setClipsToBounds:), 1);
    r107 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewIV, @selector(layer));
    r108 = DYMsg(r107, @selector(setCornerRadius:), 8);
    r109 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewStrip, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewIV);
    r110 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn = r110;
    r111 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, @selector(cancelReplyTarget), 64, v5);
    r112 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(setBackgroundColor:), r111);
    r113 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(layer));
    r114 = DYMsg(r113, @selector(setCornerRadius:), 9);
    r115 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(setTitle:forState:), @"×", 0);
    r116 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r117 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(setTitleColor:forState:), r116, 0);
    r118 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r116, 0);
    r119 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(titleLabel));
    r120 = DYMsg(r119, @selector(setFont:), r118);
    r121 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(clearPendingImage), 64);
    r122 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_imagePreviewStrip, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn);
    r123 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar = r123;
    if (!r34) goto label_0x39d1e4;
    r124 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_imageRemoveBtn, @selector(clearPendingImage), 64, v5);
    goto label_0x39d208;

label_0x39d1e4: ;
    r125 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r126 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(setBackgroundColor:), r125);
    r127 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(layer));
    r128 = DYMsg(r127, @selector(setCornerRadius:), 22);
    r129 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(setHidden:), 1);
    r130 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar);
    r131 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voicePulseDot = r131;
    r132 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, v3, v4, v5);
    r133 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voicePulseDot, @selector(setBackgroundColor:), r132);
    r134 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voicePulseDot, @selector(layer));
    r135 = DYMsg(r134, @selector(setCornerRadius:), 5);
    r136 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voicePulseDot);
    r137 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceTimerLbl = r137;
    r138 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voicePulseDot, v3);
    r139 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceTimerLbl, @selector(setFont:), r138);
    r140 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceTimerLbl, @selector(setTextColor:), r13);
    r141 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceTimerLbl, @selector(setText:), @"录音中 00:00");
    r142 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceTimerLbl);
    r143 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceCancelBtn = r143;
    r144 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceCancelBtn, @selector(setTitle:forState:), @"取消", 0);
    r145 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceCancelBtn, @selector(setTitleColor:forState:), r14, 0);
    r146 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r14, 0);
    r147 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceCancelBtn, @selector(titleLabel));
    r148 = DYMsg(r147, @selector(setFont:), r146);
    r149 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceCancelBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(cancelVoiceRecording), 64);
    r150 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceCancelBtn);
    r151 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn = r151;
    r152 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, @selector(cancelVoiceRecording), 64, v5);
    r153 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn, @selector(setBackgroundColor:), r152);
    r154 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn, @selector(layer));
    r155 = DYMsg(r154, @selector(setCornerRadius:), 14);
    r156 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn, @selector(setTitle:forState:), @"发送语音", 0);
    r157 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r158 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn, @selector(setTitleColor:forState:), r157, 0);
    r159 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r157, 0);
    r160 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn, @selector(titleLabel));
    r161 = DYMsg(r160, @selector(setFont:), r159);
    r162 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(finishAndSendVoice), 64);
    r163 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceBar, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_voiceSendBtn);
    r164 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiRow = r164;
    r165 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiRow, @selector(setBackgroundColor:), r12);
    r166 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiRow);
    r167 = DYMsg(@[@"❤️", @"🙌", @"🔥", @"👏", @"😢", @"😍", @"😮", @"😂"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x110, 16);
    if (!r167) goto label_0x39d588;

label_0x39d4e0: ;
    if (@selector(searchChanged) == (*0)) goto label_0x39d4f8;
    r168 = DYCallSDK(objc_enumerationMutation, @[@"❤️", @"🙌", @"🔥", @"👏", @"😢", @"😍", @"😮", @"😂"]);

label_0x39d4f8: ;
    r169 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r170 = DYMsg(r169, @selector(setTitle:forState:), v8[0], 0);
    r171 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 24);
    r172 = DYMsg(r169, @selector(titleLabel));
    r173 = DYMsg(r172, @selector(setFont:), r171);
    r174 = DYMsg(r169, @selector(addTarget:action:forControlEvents:), r1, @selector(handleEmojiTap:), 64);
    r175 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiRow, @selector(addSubview:), r169);
    r176 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiButtons, @selector(addObject:), r169);
    if ((0 + 1) < r167) goto label_0x39d4ec;
    r177 = DYMsg(@[@"❤️", @"🙌", @"🔥", @"👏", @"😢", @"😍", @"😮", @"😂"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x110, 16);
    if (r177) goto label_0x39d4e0;
    r178 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_leftAvatarBtn = r178;
    r179 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_leftAvatarBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleLeftAvatarTap), 64);
    r180 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_leftAvatarBtn);
    r181 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV = r181;
    r182 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(setContentMode:), 2);
    r183 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(setClipsToBounds:), 1);
    r184 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(layer));
    r185 = DYMsg(r184, @selector(setCornerRadius:), 22);
    r186 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(layer));
    r187 = DYMsg(r186, @selector(setBorderWidth:), 0.5);
    if ((0 + 1) != 1) goto label_0x39d654;
    r188 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleLeftAvatarTap));
    goto label_0x39d668;

label_0x39d654: ;
    r189 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x39d668: ;
    r190 = DYMsg(v0, @selector(CGColor));
    r191 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(layer));
    r192 = DYMsg(r191, @selector(setBorderColor:), r190);
    if (!(0 + 1)) goto label_0x39d6c4;
    r193 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r190, v3, v4, v5);
    goto label_0x39d6f4;
    r194 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r190, v3, v4, v5);
    r195 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(setBackgroundColor:), r194);
    r196 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(setUserInteractionEnabled:), 0);
    r197 = hook_or_fn_0x445f08(r196, 0);
    r198 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV, @selector(setImage:), r197);
    *&local_0x88 = /* weak */ r1;
    r199 = hook_or_fn_0x445f44(&local_0x60, &local_0x88, r197);
    r200 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_leftAvatarBtn, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV);
    r201 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r202 = hook_or_fn_0x3a31e4(@"mic", r201, ((DIInsIGCommentSheet *)(id)DYVal(r1))->_myAvatarIV);
    r203 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r202);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge = r203;
    r204 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r202, v3, v4, v5);
    r205 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(setBackgroundColor:), r204);
    r206 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(setContentMode:), 4);
    r207 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(layer));
    r208 = DYMsg(r207, @selector(setCornerRadius:), 9);
    r209 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(layer));
    r210 = DYMsg(r209, @selector(setBorderWidth:), 1.5);
    r211 = DYMsg(r12, @selector(CGColor));
    r212 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(layer));
    r213 = DYMsg(r212, @selector(setBorderColor:), r211);
    r214 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(setClipsToBounds:), 1);
    r215 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge, @selector(setUserInteractionEnabled:), 0);
    r216 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_leftAvatarBtn, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_avatarMicBadge);
    r217 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill = r217;
    r218 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(setBackgroundColor:), r12);
    r219 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(layer));
    r220 = DYMsg(r219, @selector(setCornerRadius:), 22);
    r221 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(layer));
    r222 = DYMsg(r221, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r223 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(layer));
    r224 = DYMsg(r223, @selector(setBorderWidth:), 1);
    r225 = DYMsg(r16, @selector(CGColor));
    r226 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(layer));
    r227 = DYMsg(r226, @selector(setBorderColor:), r225);
    r228 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill);
    r229 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_pillLeftMicBtn = r229;
    r230 = hook_or_fn_0x3a31e4(@"mic", r14, 0);
    r231 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_pillLeftMicBtn, @selector(setImage:forState:), r230, 0);
    r232 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_pillLeftMicBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleVoiceTrigger), 64);
    r233 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_pillLeftMicBtn);
    r234 = DYMsg(dark, @selector(length));
    if (!r234) goto label_0x39d9a0;
    r235 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"为%@添加评论");
    goto label_0x39d9ac;

label_0x39d9a0: ;

label_0x39d9ac: ;
    r236 = DYMsg(objc_getClass("UITextField"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField = r236;
    r237 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setTextColor:), r13);
    r238 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r239 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setFont:), r238);
    r240 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r241 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x100, &local_0xf0, 2);
    r242 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"添加评论…", r241);
    r243 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setAttributedPlaceholder:), r242);
    r244 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setReturnKeyType:), 7);
    r245 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setDelegate:), r1);
    r246 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTextChanged), 0x20000);
    r247 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputField);
    r248 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiToggleBtn = r248;
    r249 = hook_or_fn_0x3a31e4(@"emoji", r14, 0, @selector(handleTextChanged));
    r250 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiToggleBtn, @selector(setImage:forState:), r249, 0);
    r251 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiToggleBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(toggleEmojiPanel), 64);
    r252 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiToggleBtn);
    r253 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_photoBtn = r253;
    r254 = hook_or_fn_0x3a31e4(@"photo", r14, 0, @selector(toggleEmojiPanel));
    r255 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_photoBtn, @selector(setImage:forState:), r254, 0);
    r256 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_photoBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(openPhotoPicker), 64);
    r257 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_photoBtn);
    r258 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn = r258;
    r259 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, @selector(openPhotoPicker), 64, v5);
    r260 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setBackgroundColor:), r259);
    r261 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(layer));
    r262 = DYMsg(r261, @selector(setCornerRadius:), 14);
    r263 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setTitle:forState:), @"↑", 0);
    r264 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r265 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setTitleColor:forState:), r264, 0);
    r266 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r264, 0);
    r267 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(titleLabel));
    r268 = DYMsg(r267, @selector(setFont:), r266);
    r269 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setAlpha:), 0.0);
    r270 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setUserInteractionEnabled:), 0);
    r271 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleSend), 64);
    r272 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_inputPill, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_sendBtn);
    r273 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiPanel = r273;
    r274 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiPanel, @selector(setBackgroundColor:), r12);
    r275 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiPanel, @selector(setHidden:), 1);
    r276 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_composerView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiPanel);
    r277 = DYMsg(@[@"😂", @"❤️", @"🔥", @"😍", @"😭", @"😊", @"🙏", @"👍", @"🎉", @"✨", @"🥰", @"😎", /* +28 more */], @selector(count));
    if (0 >= r277) goto label_0x39dd50;
    r278 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r279 = DYMsg(r278, @selector(setTag:), (0 + 0x1388));
    r280 = DYMsg(@[@"😂", @"❤️", @"🔥", @"😍", @"😭", @"😊", @"🙏", @"👍", @"🎉", @"✨", @"🥰", @"😎", /* +28 more */], @selector(objectAtIndexedSubscript:), ((0 + 0x1388) + -5000));
    r281 = DYMsg(r278, @selector(setTitle:forState:), r280, 0);
    r282 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 26);
    r283 = DYMsg(r278, @selector(titleLabel));
    r284 = DYMsg(r283, @selector(setFont:), r282);
    r285 = DYMsg(r278, @selector(addTarget:action:forControlEvents:), r1, @selector(handleEmojiTap:), 64);
    r286 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_emojiPanel, @selector(addSubview:), r278);
    goto label_0x39dcb0;
    r287 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl = r287;
    r288 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r278, @selector(handleEmojiTap:));
    r289 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(setFont:), r288);
    r290 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r291 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(setTextColor:), r290);
    r292 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r290, @selector(handleEmojiTap:), 64, v5);
    r293 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(setBackgroundColor:), r292);
    r294 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(setTextAlignment:), 1);
    r295 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(layer));
    r296 = DYMsg(r295, @selector(setCornerRadius:), 14);
    r297 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(setClipsToBounds:), 1);
    r298 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl, @selector(setAlpha:), 0.0);
    r299 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsIGCommentSheet *)(id)DYVal(r1))->_tipToastLbl);
    r300 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleSheetPan:));
    r301 = DYMsg(r300, @selector(setDelegate:), r1);
    r302 = DYMsg(((DIInsIGCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addGestureRecognizer:), r300);
    r303 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r304 = DYMsg(r303, @selector(addObserver:selector:name:object:), r1, @selector(handleKeyboard:), DYVal(UIKeyboardWillChangeFrameNotification), 0);
    if (stack_chk_guard != &local_0x60) goto label_0x39dec0;
    return r1;

label_0x39dec0: ;
    goto label_0x39dedc;
    goto label_0x39dedc;
    goto label_0x39dedc;
    goto label_0x39dedc;
    goto label_0x39dedc;
    goto label_0x39dedc;

label_0x39dedc: ;
    goto label_0x39def0;
    r305 = __Unwind_Resume(&local_0x88);

label_0x39c970: ;
label_0x39ca38: ;
label_0x39cae0: ;
label_0x39cf3c: ;
label_0x39d208: ;
label_0x39d4ec: ;
label_0x39d588: ;
label_0x39d6c4: ;
label_0x39d6f4: ;
label_0x39dcb0: ;
label_0x39dd50: ;
label_0x39de9c: ;
label_0x39def0: ;
    return (id)DYVal();
}

// [0x39def4..0x39df5c]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self->_voiceTimer, @selector(invalidate));
    r2 = DYMsg(self->_audioRecorder, @selector(stop));
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(removeObserver:), self);
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGCommentSheet")), @selector(dealloc));
    return;
}

// [0x39df5c..0x39e0d8]
- (void)showTipToast:(id)showTipToast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(showTipToast, @selector(length));
    if (!r1) goto label_0x39e0bc;
    r2 = DYMsg(self, @selector(tipToastLbl));
    r3 = DYMsg(r2, @selector(setText:), showTipToast);
    r4 = DYMsg(self, @selector(sheetView));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, showTipToast);
    r7 = DYMsg(self, @selector(tipToastLbl));
    r8 = DYMsg(r7, @selector(sizeThatFits:), showTipToast);
    r9 = DYMsg(self, @selector(composerView));
    r10 = DYMsg(r9, @selector(frame));
    r11 = DYCallSDK(CGRectGetMinY, r10, showTipToast);
    r12 = DYMsg(self, @selector(tipToastLbl));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake((d8 - (d8 + -48)), -38, d2, 28));
    r14 = DYMsg(self, @selector(sheetView));
    r15 = DYMsg(self, @selector(tipToastLbl));
    r16 = DYMsg(r14, @selector(bringSubviewToFront:), r15);
    r17 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;

label_0x39e0bc: ;
    return;
}

// [0x39e0d8..0x39e110]
- (double)sheetHeightForBoundsH:(double)sheetHeightForBoundsH {
    DYVal r1;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(expandedSheet));
    return (d8 * 0.68);
}

// [0x39e110..0x39eb70]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136;
    double ftmp25 = 0.0;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGCommentSheet")), @selector(layoutSubviews));
    if ((self->_dismissing & 1)) goto label_0x39eb68;
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYMsg(self, @selector(dimView));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r10 = DYMsg(self, @selector(sheetHeightForBoundsH:), v2);
    r11 = DYMsg(self, @selector(sheetView));
    r12 = DYMsg(r11, @selector(setBounds:), v2);
    r13 = DYMsg(self, @selector(sheetView));
    r14 = DYMsg(r13, @selector(setCenter:), v2);
    r15 = DYMsg(self, @selector(grabberView));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake((d8 + -34), 15, 34, 2));
    r17 = DYMsg(self, @selector(titleLbl));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(24, 29, 34, 22));
    r19 = DYMsg(self, @selector(replyTarget));
    r20 = DYMsg(self, @selector(pendingAttachImage));
    r21 = DYMsg(self, @selector(emojiPanelOpen));
    r22 = DYMsg(self, @selector(keyboardH));
    if (210 > 0.0) goto label_0x39e2d0;
    r23 = DYMsg(self, @selector(emojiPanelOpen));

label_0x39e2d0: ;
    r24 = DYMsg(self, @selector(keyboardH));
    ftmp25 = ((d13 - ((d14 + (((d10 + d12) + 42) + 56)) + d1)) - (d14 + (((d10 + d12) + 42) + 56)));
    r26 = DYMsg(self, @selector(composerView));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(0.0, d1, 56, d3));
    r28 = DYMsg(self, @selector(composerHairline));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake(0.0, 0.0, 56, d3));
    r30 = DYMsg(self, @selector(replyTarget));
    r31 = DYMsg(self, @selector(replyBanner));
    r32 = DYMsg(r31, @selector(setHidden:), (r30 == 0));
    r33 = DYMsg(self, @selector(replyTarget));
    if (!r33) goto label_0x39e418;
    r34 = DYMsg(self, @selector(replyBanner));
    r35 = DYMsg(r34, @selector(setFrame:), CGRectMake(0.0, 0.33, 56, 26));
    r36 = DYMsg(self, @selector(replyBannerLbl));
    r37 = DYMsg(r36, @selector(setFrame:), CGRectMake(16, 0.0, 56, 26));
    r38 = DYMsg(self, @selector(replyCancelBtn));
    r39 = DYMsg(r38, @selector(setFrame:), CGRectMake(-40, 0.0, 32, 26));

label_0x39e418: ;
    r40 = DYMsg(self, @selector(pendingAttachImage));
    r41 = DYMsg(self, @selector(imagePreviewStrip));
    r42 = DYMsg(r41, @selector(setHidden:), (r40 == 0));
    r43 = DYMsg(self, @selector(pendingAttachImage));
    if (!r43) goto label_0x39e4dc;
    r44 = DYMsg(self, @selector(imagePreviewStrip));
    r45 = DYMsg(r44, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r46 = DYMsg(self, @selector(imagePreviewIV));
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(16, 7, 48, d3));
    r48 = DYMsg(self, @selector(imageRemoveBtn));
    r49 = DYMsg(r48, @selector(setFrame:), CGRectMake(52, 3, 18, 18));

label_0x39e4dc: ;
    r50 = DYMsg(self, @selector(emojiRow));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake(0.0, d1, d2, 42));
    r52 = DYMsg(self, @selector(emojiButtons));
    r53 = DYMsg(r52, @selector(count));
    if (!r53) goto label_0x39e588;

label_0x39e534: ;
    if (r53 == 0) goto label_0x39e588;
    r54 = DYMsg(self, @selector(emojiButtons));
    r55 = DYMsg(r54, @selector(objectAtIndexedSubscript:), 0);
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(d0, 2, d2, 38));
    goto label_0x39e534;
    r57 = DYMsg(self, @selector(isRecordingVoice));
    r58 = DYMsg(self, @selector(leftAvatarBtn));
    r59 = DYMsg(r58, @selector(setHidden:), r57);
    r60 = DYMsg(self, @selector(isRecordingVoice));
    r61 = DYMsg(self, @selector(voiceBar));
    r62 = DYMsg(r61, @selector(setHidden:), r57);
    r63 = DYMsg(self, @selector(isRecordingVoice));
    r64 = DYMsg(self, @selector(inputPill));
    r65 = DYMsg(r64, @selector(setHidden:), r63);
    r66 = DYMsg(self, @selector(isRecordingVoice));
    if (!r66) goto label_0x39e71c;
    r67 = DYMsg(self, @selector(voiceBar));
    r68 = DYMsg(r67, @selector(setFrame:), CGRectMake(16, 6, d2, 38));
    r69 = DYMsg(self, @selector(voicePulseDot));
    r70 = DYMsg(r69, @selector(setFrame:), CGRectMake(16, 17, 10, 10));
    r71 = DYMsg(self, @selector(voiceTimerLbl));
    r72 = DYMsg(r71, @selector(setFrame:), CGRectMake(34, 0.0, 130, 10));
    r73 = DYMsg(self, @selector(voiceBar));
    r74 = DYMsg(r73, @selector(bounds));
    r75 = DYCallSDK(CGRectGetWidth, r74, r63);
    r76 = DYMsg(self, @selector(voiceSendBtn));
    r77 = DYMsg(r76, @selector(setFrame:), CGRectMake(34, 8, 74, 28));
    r78 = DYMsg(self, @selector(voiceSendBtn));
    r79 = DYMsg(r78, @selector(frame));
    r80 = DYCallSDK(CGRectGetMinX, r79, r63);
    r81 = DYMsg(self, @selector(voiceCancelBtn));
    r82 = DYMsg(r81, @selector(setFrame:), CGRectMake(34, 0.0, 46, 28));
    goto label_0x39e9f8;

label_0x39e71c: ;
    r83 = DYMsg(self, @selector(leftAvatarBtn));
    r84 = DYMsg(r83, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r85 = DYMsg(self, @selector(leftAvatarBtn));
    r86 = DYMsg(r85, @selector(bounds));
    r87 = DYMsg(self, @selector(myAvatarIV));
    r88 = DYMsg(r87, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r89 = DYMsg(self, @selector(avatarMicBadge));
    r90 = DYMsg(r89, @selector(setHidden:), 1);
    r91 = DYMsg(self, @selector(avatarMicBadge));
    r92 = DYMsg(r91, @selector(setFrame:), CGRectMake(26, 26, 18, 18));
    r93 = DYMsg(self, @selector(inputPill));
    r94 = DYMsg(r93, @selector(setFrame:), CGRectMake(68, 140, 18, 18));
    r95 = DYMsg(self, @selector(pillLeftMicBtn));
    r96 = DYMsg(r95, @selector(setHidden:), 1);
    r97 = DYMsg(self, @selector(inputField));
    r98 = DYMsg(r97, @selector(text));
    r99 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r100 = DYMsg(r98, @selector(stringByTrimmingCharactersInSet:), r99);
    r101 = DYMsg(r100, @selector(length));
    if (r101) goto label_0x39e890;
    r102 = DYMsg(self, @selector(pendingAttachImage));
    r103 = DYMsg(self, @selector(sendBtn));
    r104 = DYMsg(r103, @selector(setFrame:), CGRectMake(-44, 8, 18, 28));
    r105 = DYMsg(self, @selector(sendBtn));
    r106 = DYMsg(r105, @selector(setAlpha:), 0.0);
    r107 = DYMsg(self, @selector(sendBtn));
    r108 = DYMsg(r107, @selector(setUserInteractionEnabled:), (r102 != 0));
    r109 = DYMsg(self, @selector(photoBtn));
    r110 = DYMsg(r109, @selector(setFrame:), CGRectMake((d15 + (d15 + -44)), 4, -8, 28));
    r111 = DYMsg(self, @selector(photoBtn));
    r112 = DYMsg(r111, @selector(frame));
    r113 = DYCallSDK(CGRectGetMinX, r112, (r102 != 0));
    r114 = DYMsg(self, @selector(emojiToggleBtn));
    r115 = DYMsg(r114, @selector(setFrame:), CGRectMake((d15 + (d15 + -44)), 4, -8, 28));
    r116 = DYMsg(self, @selector(emojiToggleBtn));
    r117 = DYMsg(r116, @selector(frame));
    r118 = DYCallSDK(CGRectGetMinX, r117, (r102 != 0));
    r119 = DYMsg(self, @selector(inputField));
    r120 = DYMsg(r119, @selector(setFrame:), CGRectMake(16, 4, -8, 28));
    r121 = DYMsg(self, @selector(emojiPanelOpen));
    r122 = DYMsg(self, @selector(emojiPanel));
    r123 = DYMsg(r122, @selector(setHidden:), (r102 != 0));
    r124 = DYMsg(self, @selector(emojiPanelOpen));
    if (!r124) goto label_0x39eae0;
    r125 = DYMsg(self, @selector(emojiPanel));
    r126 = DYMsg(r125, @selector(setFrame:), CGRectMake(0.0, 4, -8, 28));

label_0x39ea68: ;
    r127 = DYMsg(self, @selector(emojiPanel));
    if (0 == 40) goto label_0x39eacc;
    r128 = DYMsg(r127, @selector(viewWithTag:), (0 + 0x1388));
    r129 = DYMsg(r128, @selector(setFrame:), CGRectMake(d0, d1, d2, 42));
    goto label_0x39ea68;

label_0x39eacc: ;
    r130 = DYMsg(r127, @selector(setContentSize:), v2);
    r131 = DYMsg(self, @selector(tableView));
    r132 = DYMsg(r131, @selector(setFrame:), CGRectMake(0.0, 64, d2, d3));
    r133 = DYMsg(self, @selector(spinner));
    r134 = DYMsg(r133, @selector(setCenter:), v2);
    r135 = DYMsg(self, @selector(emptyLbl));
    r136 = DYMsg(r135, @selector(setFrame:), CGRectMake(24, 116, d2, 24));

label_0x39eb68: ;
    return;

label_0x39e588: ;
label_0x39e890: ;
label_0x39e9f8: ;
label_0x39eae0: ;
    return;
}

// [0x39eb70..0x39ec30]
- (void)animateIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v5, v6, v7;
    r1 = DYMsg(self, @selector(layoutIfNeeded));
    r2 = DYMsg(self, @selector(sheetView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3);
    r5 = DYCallSDK(CGAffineTransformMakeTranslation, r2);
    r6 = DYMsg(self, @selector(sheetView));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x50);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x28, &local_0x0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x39ec30..0x39ece4]
- (void)dismissSelf {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    if ((self->_dismissing & 1)) goto label_0x39ece0;
    self->_dismissing = 1;
    r1 = DYMsg(self, @selector(cancelVoiceRecording));
    r2 = DYMsg(self, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(sheetView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, 1);
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10004, &local_0x30, &local_0x8, v5, v6);

label_0x39ece0: ;
    return;
}

// [0x39ece4..0x39edc0]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, gestureRecognizerShouldBegin, r1, gestureRecognizerShouldBegin);
    if (!(r2 & 1)) goto label_0x39ed48;
    r3 = DYMsg(self, @selector(sheetView));
    r4 = DYMsg(gestureRecognizerShouldBegin, @selector(velocityInView:), r3);
    if (gestureRecognizerShouldBegin <= d1) goto label_0x39ed50;
    goto label_0x39edac;

label_0x39ed48: ;
    goto label_0x39edb0;

label_0x39ed50: ;
    r5 = DYMsg(1, @selector(sheetView));
    r6 = DYMsg(gestureRecognizerShouldBegin, @selector(locationInView:), r5);
    if (d9 <= 64) goto label_0x39eda8;
    r7 = DYMsg(1, @selector(tableView));
    r8 = DYMsg(r7, @selector(contentOffset));
    goto label_0x39edac;

label_0x39eda8: ;
    return 1;

label_0x39edac: ;
label_0x39edb0: ;
    return (BOOL)DYVal();
}

// [0x39edc0..0x39f008]
- (void)handleSheetPan:(id)handleSheetPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x28, local_0x80;
    DYVal v5, v6, v7;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(sheetView));
    r2 = DYMsg(handleSheetPan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(sheetView));
    r4 = DYMsg(handleSheetPan, @selector(velocityInView:), r3);
    r5 = DYMsg(handleSheetPan, @selector(state));
    if (r5 != 2) goto label_0x39ee70;
    if (d8 >= 0.0) goto label_0x39ef1c;
    r6 = DYMsg(self, @selector(expandedSheet));
    if ((r6 & 1)) goto label_0x39eff0;
    r7 = DYCallSDK(CGAffineTransformMakeTranslation, r6, r3);
    r8 = DYMsg(self, @selector(sheetView));
    r9 = DYMsg(r8, @selector(setTransform:), &local_0x80);
    goto label_0x39ef84;
    r10 = DYMsg(handleSheetPan, @selector(state));
    if (r10 == 3) goto label_0x39ee88;
    r11 = DYMsg(handleSheetPan, @selector(state));
    if (r11 != 4) goto label_0x39eff0;

label_0x39ee88: ;
    if (d8 > 105) goto label_0x39ef8c;
    if (d9 > 620) goto label_0x39ef8c;
    r12 = DYMsg(r8, @selector(expandedSheet));
    if ((r12 & 1)) goto label_0x39eed4;
    if (d8 > -70) goto label_0x39ef98;
    if (d9 > -600) goto label_0x39ef98;

label_0x39eed4: ;
    goto label_0x39efec;

label_0x39ef1c: ;
    r13 = DYCallSDK(CGAffineTransformMakeTranslation);
    r14 = DYMsg(r8, @selector(sheetView));
    r15 = DYMsg(r14, @selector(setTransform:), &local_0x80);
    r16 = DYMsg(r8, @selector(dimView));
    r17 = DYMsg(r16, @selector(setAlpha:), ((d8 / -420) + 1));
    goto label_0x39eff0;

label_0x39ef8c: ;
    r18 = DYMsg(r16, @selector(dismissSelf));
    goto label_0x39eff0;
    r19 = DYMsg(r16, @selector(setExpandedSheet:), 1);
    r20 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x28, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x39ee70: ;
label_0x39ef84: ;
label_0x39ef98: ;
label_0x39efec: ;
label_0x39eff0: ;
    return;
}

// [0x39f008..0x39f0bc]
- (void)handleKeyboard:(id)handleKeyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v3, v30;
    double d8 = 0.0;
    r1 = DYMsg(handleKeyboard, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, v30, DYVal(UIKeyboardFrameEndUserInfoKey));
    r6 = DYCallSDK(CGRectGetMinY, r5, v30, DYVal(UIKeyboardFrameEndUserInfoKey));
    r7 = DYMsg(self, @selector(setKeyboardH:), DYVal(UIKeyboardFrameEndUserInfoKey));
    if (d8 <= 20) goto label_0x39f084;
    r8 = DYMsg(self, @selector(emojiPanelOpen));
    if (!r8) goto label_0x39f084;
    r9 = DYMsg(self, @selector(setEmojiPanelOpen:), 0);

label_0x39f084: ;
    r10 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x39f0bc..0x39f0d8]
- (void)handleTextChanged {
    DYVal r1;
    r1 = DYMsg(self, @selector(setNeedsLayout));
    DYMsg(self, @selector(layoutIfNeeded));
    return;
}

// [0x39f0d8..0x39f18c]
- (void)handleEmojiTap:(id)handleEmojiTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(handleEmojiTap, @selector(titleForState:), 0);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x39f180;
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(impactOccurred));
    r5 = DYMsg(self, @selector(inputField));
    r6 = DYMsg(r5, @selector(text));
    r7 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(stringByAppendingString:), r1);
    r8 = DYMsg(self, @selector(inputField));
    r9 = DYMsg(r8, @selector(setText:), r7);
    r10 = DYMsg(self, @selector(handleTextChanged));

label_0x39f180: ;
    return;
}

// [0x39f18c..0x39f220]
- (void)toggleEmojiPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(emojiPanelOpen));
    r4 = DYMsg(self, @selector(setEmojiPanelOpen:), 0);
    r5 = DYMsg(self, @selector(emojiPanelOpen));
    if (!r5) goto label_0x39f1d0;
    r6 = DYMsg(self, @selector(endEditing:), 1);
    goto label_0x39f1e8;

label_0x39f1d0: ;
    r7 = DYMsg(self, @selector(inputField));
    r8 = DYMsg(r7, @selector(becomeFirstResponder));

label_0x39f1e8: ;
    r9 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x39f220..0x39f324]
- (void)openPhotoPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(endEditing:), 1);
    r4 = DYMsg(self, @selector(setEmojiPanelOpen:), 0);
    r5 = hook_or_fn_0x3a2d8c(r4, 0);
    r6 = DYMsg(r5, @selector(rootViewController));

label_0x39f270: ;
    r7 = DYMsg(v0, @selector(presentedViewController));
    if (!r7) goto label_0x39f2a8;
    r8 = DYMsg(v0, @selector(presentedViewController));
    goto label_0x39f270;

label_0x39f2a8: ;
    if (!v0) goto label_0x39f318;
    r9 = DYMsg(DYMsg(objc_getClass("PHPickerConfiguration"), @selector(alloc)), @selector(init));
    r10 = DYMsg(r9, @selector(setSelectionLimit:), 1);
    r11 = DYMsg(objc_getClass("PHPickerFilter"), @selector(imagesFilter));
    r12 = DYMsg(r9, @selector(setFilter:), r11);
    r13 = DYMsg(r9, @selector(setPreferredAssetRepresentationMode:), 1);
    r14 = DYMsg(DYMsg(objc_getClass("PHPickerViewController"), @selector(alloc)), @selector(initWithConfiguration:), r9);
    r15 = DYMsg(r14, @selector(setDelegate:), self);
    r16 = DYMsg(r14, @selector(setModalPresentationStyle:), 1);
    r17 = DYMsg(v0, @selector(presentViewController:animated:completion:), r14, 1, 0);

label_0x39f318: ;
    return;
}

// [0x39f324..0x39f49c]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    DYVal v29;
    r1 = DYMsg(didFinishPicking, @selector(firstObject));
    r2 = DYMsg(picker, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    if (!r1) goto label_0x39f474;
    *(v29 - 0x58) = /* weak */ self;
    r3 = DYMsg(r1, @selector(itemProvider));
    r4 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r5 = DYMsg(r3, @selector(canLoadObjectOfClass:), r4);
    if (!r5) goto label_0x39f414;
    r6 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r7 = DYMsg(r3, @selector(loadObjectOfClass:completionHandler:), r6, &local_0x28);
    goto label_0x39f460;

label_0x39f414: ;
    r8 = DYMsg(r3, @selector(hasItemConformingToTypeIdentifier:), @"public.image");
    if (!r8) goto label_0x39f464;
    r9 = DYMsg(r3, @selector(loadDataRepresentationForTypeIdentifier:completionHandler:), @"public.image", &local_0x0);

label_0x39f460: ;
    return;
    goto label_0x39f494;
    r10 = __Unwind_Resume(picker);

label_0x39f464: ;
label_0x39f474: ;
label_0x39f494: ;
    return;
}

// [0x39f49c..0x39f510]
- (void)imagePickerController:(id)imagePickerController didFinishPickingMediaWithInfo:(id)didFinishPickingMediaWithInfo {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(didFinishPickingMediaWithInfo, @selector(objectForKeyedSubscript:), DYVal(UIImagePickerControllerOriginalImage));
    r2 = DYMsg(imagePickerController, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return;
}

// [0x39f510..0x39f518]
- (void)imagePickerControllerDidCancel:(id)imagePickerControllerDidCancel {
    DYMsg(imagePickerControllerDidCancel, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x39f518..0x39f554]
- (void)clearPendingImage {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(setPendingAttachImage:), 0);
    r2 = DYMsg(self, @selector(imagePreviewIV));
    r3 = DYMsg(r2, @selector(setImage:), 0);
    r4 = DYMsg(self, @selector(setNeedsLayout));
    DYMsg(self, @selector(layoutIfNeeded));
    return;
}

// [0x39f554..0x39f558]
- (void)handleLeftAvatarTap {
    return;
}

// [0x39f558..0x39f600]
- (void)handleVoiceTrigger {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(endEditing:), 1);
    r4 = DYMsg(self, @selector(setEmojiPanelOpen:), 0);
    r5 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    *(v29 - 0x18) = /* weak */ self;
    r6 = DYMsg(r5, @selector(requestRecordPermission:), &local_0x0);
    return;
    r7 = __Unwind_Resume(r5, (v29 - 0x18), &local_0x0);
    return;
}

// [0x39f600..0x39f8cc]
- (void)startVoiceRecording {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x38, local_0x40, local_0x48, local_0x68;
    DYVal stack_chk_guard, v30, v4;
    r1 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r2 = DYMsg(r1, @selector(setCategory:withOptions:error:), DYVal(AVAudioSessionCategoryPlayAndRecord), 8, 0);
    r3 = DYMsg(r1, @selector(setActive:error:), 1, 0);
    r4 = DYCallSDK(NSTemporaryDirectory, r3, v30, 1, 0);
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r5, @selector(timeIntervalSince1970));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"dyins_voice_%lld.m4a");
    r8 = DYMsg(r4, @selector(stringByAppendingPathComponent:), r7);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x48, 4);
    r10 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r8);
    r11 = DYMsg(DYMsg(objc_getClass("AVAudioRecorder"), @selector(alloc)), @selector(initWithURL:settings:error:), r10, r9, &local_0x40);
    r12 = DYMsg(self, @selector(setAudioRecorder:), r11);
    r13 = DYMsg(self, @selector(audioRecorder));
    if (!(r13 != 0)) goto label_0x39f7c0;
    r14 = DYMsg(self, @selector(showTipToast:), @"语音录制初始化失败");
    goto label_0x39f88c;

label_0x39f7c0: ;
    r15 = DYMsg(self, @selector(audioRecorder));
    r16 = DYMsg(r15, @selector(record));
    r17 = DYMsg(self, @selector(setIsRecordingVoice:), 1);
    r18 = DYMsg(self, @selector(setVoiceSeconds:), 0);
    r19 = DYMsg(self, @selector(voiceTimerLbl));
    r20 = DYMsg(r19, @selector(setText:), @"录音中 00:00");
    r21 = DYMsg(self, @selector(voiceTimer));
    r22 = DYMsg(r21, @selector(invalidate));
    *&local_0x38 = /* weak */ self;
    r23 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x10, v4);
    r24 = DYMsg(self, @selector(setVoiceTimer:), r23);
    r25 = DYMsg(self, @selector(setNeedsLayout));
    r26 = DYMsg(self, @selector(layoutIfNeeded));
    if (stack_chk_guard != &hook_or_fn_0x3a2a90) goto label_0x39f8ac;
    return;

label_0x39f8ac: ;
    goto label_0x39f8b4;

label_0x39f8b4: ;
    goto label_0x39f8c8;
    r27 = __Unwind_Resume(&local_0x38);

label_0x39f88c: ;
label_0x39f8c8: ;
    return;
}

// [0x39f8cc..0x39f96c]
- (void)cancelVoiceRecording {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(voiceTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setVoiceTimer:), 0);
    r4 = DYMsg(self, @selector(audioRecorder));
    r5 = DYMsg(r4, @selector(isRecording));
    if (!r5) goto label_0x39f934;
    r6 = DYMsg(self, @selector(audioRecorder));
    r7 = DYMsg(r6, @selector(stop));
    r8 = DYMsg(self, @selector(setAudioRecorder:), 0);
    r9 = DYMsg(self, @selector(isRecordingVoice));
    if (!r9) goto label_0x39f964;
    r10 = DYMsg(self, @selector(setIsRecordingVoice:), 0);
    r11 = DYMsg(self, @selector(setNeedsLayout));
    DYMsg(self, @selector(layoutIfNeeded));
    return;

label_0x39f964: ;
    return;

label_0x39f934: ;
    return;
}

// [0x39f96c..0x39f9e4]
- (void)finishAndSendVoice {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(voiceSeconds));
    r2 = DYMsg(self, @selector(cancelVoiceRecording));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[语音评论 %lds]");
    r4 = DYMsg(self, @selector(inputField));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(handleSend));
    return;
}

// [0x39f9e4..0x39faa8]
- (void)setReplyTargetItem:(id)replyTargetItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(setReplyTarget:), replyTargetItem);
    if (!replyTargetItem) goto label_0x39fa44;
    r2 = DYMsg(replyTargetItem, @selector(nickname));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"正在回复 @%@");
    goto label_0x39fa4c;

label_0x39fa44: ;

label_0x39fa4c: ;
    r4 = DYMsg(self, @selector(replyBannerLbl));
    r5 = DYMsg(r4, @selector(setText:), @"");
    if (!replyTargetItem) goto label_0x39fa94;
    r6 = DYMsg(self, @selector(setNeedsLayout));
    r7 = DYMsg(self, @selector(layoutIfNeeded));
    r8 = DYMsg(self, @selector(inputField));
    r9 = DYMsg(r8, @selector(becomeFirstResponder));
    goto label_0x39fa9c;
    r10 = DYMsg(r8, @selector(setNeedsLayout));
    r11 = DYMsg(r8, @selector(layoutIfNeeded));

label_0x39fa9c: ;
    return;

label_0x39fa94: ;
    return;
}

// [0x39faa8..0x39fab0]
- (void)cancelReplyTarget {
    DYMsg(self, @selector(setReplyTargetItem:), 0);
    return;
}

// [0x39fab0..0x39fbac]
- (void)rebuildFlatRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(flatRows));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    r3 = DYMsg(self, @selector(topComments));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x39fb94;

label_0x39faf8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x39fb08;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(self, @selector(flatRows));
    r7 = DYMsg(r6, @selector(addObject:), (*DYVal(v8))[0]);
    r8 = DYMsg((*DYVal(v8))[0], @selector(repliesExpanded));
    if (!r8) goto label_0x39fb80;
    r9 = DYMsg((*DYVal(v8))[0], @selector(loadedReplies));
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x39fb80;
    r11 = DYMsg(self, @selector(flatRows));
    r12 = DYMsg((*DYVal(v8))[0], @selector(loadedReplies));
    r13 = DYMsg(r11, @selector(addObjectsFromArray:), r12);
    if ((0 + 1) < r4) goto label_0x39fafc;
    r14 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x39faf8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x39fba8;
    return;

label_0x39fba8: ;

label_0x39fafc: ;
label_0x39fb08: ;
label_0x39fb80: ;
label_0x39fb94: ;
    return;
}

// [0x39fbac..0x39fdd8]
- (void)loadCommentsReset:(BOOL)loadCommentsReset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x60, local_0x68;
    DYVal stack_chk_guard, v0, v2, v29;
    r1 = DYMsg(self, @selector(isLoading));
    if ((r1 & 1)) goto label_0x39fdac;
    r2 = DYMsg(self, @selector(awemeID));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x39fdac;
    if (!(loadCommentsReset & 1)) goto label_0x39fc40;
    r4 = DYMsg(self, @selector(setIsLoading:), 1);
    r5 = DYMsg(self, @selector(setCursor:), 0);
    r6 = DYMsg(self, @selector(setHasMore:), 1);
    r7 = DYMsg(self, @selector(emptyLbl));
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    r9 = DYMsg(self, @selector(spinner));
    r10 = DYMsg(r9, @selector(startAnimating));
    goto label_0x39fc50;

label_0x39fc40: ;
    r11 = DYMsg(v0, @selector(hasMore));
    if (!r11) goto label_0x39fdac;
    r12 = DYMsg(self, @selector(setIsLoading:), 1);

label_0x39fc50: ;
    r13 = DYMsg(self, @selector(awemeID));
    r14 = DYMsg(self, @selector(cursor));
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r14);
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), &local_0x68, 6);
    *&local_0x60 = /* weak */ self;
    r17 = hook_or_fn_0x3a1c5c(0, @"/aweme/v2/comment/list/", r16, &local_0x0);
    if (stack_chk_guard != &hook_or_fn_0x3a29d4) goto label_0x39fdbc;
    return;

label_0x39fdbc: ;
    goto label_0x39fdd4;
    r18 = __Unwind_Resume(&local_0x60);

label_0x39fdac: ;
label_0x39fdd4: ;
    return;
}

// [0x39fdd8..0x3a00ec]
- (void)applyLoadedCommentDicts:(id)applyLoadedCommentDicts json:(id)json reset:(BOOL)reset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v29, v8;
    if (!reset) goto label_0x39fe18;
    r1 = DYMsg(self, @selector(topComments));
    r2 = DYMsg(r1, @selector(removeAllObjects));

label_0x39fe18: ;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r4 = DYMsg(self, @selector(topComments));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r5) goto label_0x39febc;

label_0x39fe5c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x39fe6c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x39fe6c: ;
    r7 = DYMsg(v8[0], @selector(cid));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x39fea4;
    r9 = DYMsg(v8[0], @selector(cid));
    r10 = DYMsg(r3, @selector(addObject:), r9);
    if ((0 + 1) < r5) goto label_0x39fe60;
    r11 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r11) goto label_0x39fe5c;
    r12 = DYMsg(applyLoadedCommentDicts, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r12) goto label_0x39ffc4;

label_0x39fed4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x39fee4;
    r13 = DYCallSDK(objc_enumerationMutation, applyLoadedCommentDicts);
    r14 = DYMsg(self, @selector(videoAuthorUID));
    r15 = hook_or_fn_0x3a1f98((*DYVal(v8))[0], 0, 0, r14);
    if (!r15) goto label_0x39ffac;
    r16 = DYMsg(r15, @selector(cid));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x39ff5c;
    r18 = DYMsg(r15, @selector(cid));
    r19 = DYMsg(r3, @selector(containsObject:), r18);
    if (!(r19 & 1)) goto label_0x39ff60;
    goto label_0x39ffac;

label_0x39ff60: ;
    r20 = DYMsg(r15, @selector(cid));
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x39ff94;
    r22 = DYMsg(r15, @selector(cid));
    r23 = DYMsg(r3, @selector(addObject:), r22);

label_0x39ff94: ;
    r24 = DYMsg(self, @selector(topComments));
    r25 = DYMsg(r24, @selector(addObject:), r15);
    if ((0 + 1) < r12) goto label_0x39fed8;
    r26 = DYMsg(applyLoadedCommentDicts, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r26) goto label_0x39fed4;
    r27 = hook_or_fn_0x3a25dc(json, @"cursor", &local_0x10, &local_0x90);
    r28 = DYMsg(self, @selector(cursor));
    if (r27 > r28) goto label_0x39fffc;
    r29 = DYMsg(self, @selector(cursor));
    r30 = DYMsg(applyLoadedCommentDicts, @selector(count));
    r31 = DYMsg(self, @selector(setCursor:), (r30 + r29));
    r32 = hook_or_fn_0x3a25dc(json, @"has_more", (r30 + r29), &local_0x90);
    if (r32 < 1) goto label_0x3a0028;
    r33 = DYMsg(applyLoadedCommentDicts, @selector(count));
    goto label_0x3a002c;

label_0x3a0028: ;

label_0x3a002c: ;
    r34 = DYMsg(self, @selector(setHasMore:), v2);
    r35 = DYMsg(self, @selector(rebuildFlatRows));
    r36 = DYMsg(self, @selector(flatRows));
    r37 = DYMsg(r36, @selector(count));
    r38 = DYMsg(self, @selector(emptyLbl));
    r39 = DYMsg(r38, @selector(setHidden:), (r37 != 0));
    r40 = DYMsg(self, @selector(flatRows));
    r41 = DYMsg(r40, @selector(count));
    if (r41) goto label_0x3a00b0;
    r42 = DYMsg(self, @selector(emptyLbl));
    r43 = DYMsg(r42, @selector(setText:), @"还没有评论，快来发表第一条评论");

label_0x3a00b0: ;
    r44 = DYMsg(self, @selector(tableView));
    r45 = DYMsg(r44, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x3a00e8;
    return;

label_0x3a00e8: ;

label_0x39fe60: ;
label_0x39fea4: ;
label_0x39febc: ;
label_0x39fed8: ;
label_0x39fee4: ;
label_0x39ff5c: ;
label_0x39ffac: ;
label_0x39ffc4: ;
label_0x39fffc: ;
    return;
}

// [0x3a00ec..0x3a0304]
- (void)toggleExpandRepliesForItem:(id)toggleExpandRepliesForItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x30, local_0x38, local_0x60;
    DYVal stack_chk_guard, v0, v1, v2, v8;
    if (!toggleExpandRepliesForItem) goto label_0x3a0180;
    r1 = DYMsg(toggleExpandRepliesForItem, @selector(isSubReply));
    if ((r1 & 1)) goto label_0x3a0180;
    r2 = DYMsg(toggleExpandRepliesForItem, @selector(loadingReplies));
    if ((r2 & 1)) goto label_0x3a0180;
    r3 = DYMsg(toggleExpandRepliesForItem, @selector(repliesExpanded));
    if (!r3) goto label_0x3a0134;
    goto label_0x3a0158;

label_0x3a0134: ;
    r4 = DYMsg(toggleExpandRepliesForItem, @selector(loadedReplies));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x3a0194;

label_0x3a0158: ;
    r6 = DYMsg(v0, @selector(setRepliesExpanded:), v2);
    r7 = DYMsg(self, @selector(rebuildFlatRows));
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(reloadData));

label_0x3a017c: ;
    if (stack_chk_guard != v8) goto label_0x3a02e8;
    return;

label_0x3a0194: ;
    r10 = DYMsg(v0, @selector(cid));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x3a02e0;
    r12 = DYMsg(r8, @selector(awemeID));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x3a0180;
    r14 = DYMsg(toggleExpandRepliesForItem, @selector(setLoadingReplies:), 1);
    r15 = DYMsg(r8, @selector(tableView));
    r16 = DYMsg(r15, @selector(reloadData));
    r17 = DYMsg(r8, @selector(awemeID));
    r18 = DYMsg(toggleExpandRepliesForItem, @selector(cid));
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x38, 5);
    *&local_0x30 = /* weak */ r8;
    r20 = hook_or_fn_0x3a1c5c(0, @"/aweme/v1/comment/list/reply/", r19, &local_0x0);
    goto label_0x3a0180;

label_0x3a02e0: ;
    goto label_0x3a017c;

label_0x3a02e8: ;
    goto label_0x3a0300;
    r21 = __Unwind_Resume(&local_0x30);

label_0x3a0180: ;
label_0x3a0300: ;
    return;
}

// [0x3a0304..0x3a04f0]
- (void)toggleLikeForItem:(id)toggleLikeForItem button:(id)button {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v1, v29, v30, v5, v6, v7;
    if (!toggleLikeForItem) goto label_0x3a04d4;
    r1 = DYMsg(toggleLikeForItem, @selector(cid));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3a04d4;
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(impactOccurred));
    r5 = DYMsg(toggleLikeForItem, @selector(userDigged));
    r6 = DYMsg(toggleLikeForItem, @selector(setUserDigged:), 0);
    r7 = DYMsg(toggleLikeForItem, @selector(diggCount));
    r8 = DYMsg(toggleLikeForItem, @selector(setDiggCount:), 0);
    if (!button) goto label_0x3a03f8;
    r9 = DYCallSDK(CGAffineTransformMakeScale, r8, v30, 0, button);
    r10 = DYMsg(button, @selector(setTransform:), &local_0x30);
    r11 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x3a03f8: ;
    r12 = DYMsg(self, @selector(tableView));
    r13 = DYMsg(r12, @selector(reloadData));
    r14 = DYMsg(self, @selector(awemeID));
    r15 = DYMsg(toggleLikeForItem, @selector(cid));
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x58), (v29 - 0x78), 4);
    r17 = hook_or_fn_0x3a1c5c(0, @"/aweme/v1/comment/digg/", r16, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3a04ec;
    return;

label_0x3a04ec: ;

label_0x3a04d4: ;
    return;
}

// [0x3a04f0..0x3a0a98]
- (void)handleSend {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x28, local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v1, v29, v8;
    r1 = DYMsg(self, @selector(inputField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(self, @selector(pendingAttachImage));
    r6 = DYMsg(r4, @selector(length));
    if (r6) goto label_0x3a0574;
    if (!r5) goto label_0x3a0728;

label_0x3a0574: ;
    r7 = DYMsg(self, @selector(awemeID));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x3a0728;
    r9 = DYMsg(r4, @selector(length));
    if (r9) goto label_0x3a05ac;
    if (!r5) goto label_0x3a05ac;

label_0x3a05ac: ;
    r10 = DYMsg(self, @selector(inputField));
    r11 = DYMsg(r10, @selector(setText:), @"");
    r12 = DYMsg(self, @selector(setPendingAttachImage:), 0);
    r13 = DYMsg(self, @selector(imagePreviewIV));
    r14 = DYMsg(r13, @selector(setImage:), 0);
    r15 = DYMsg(self, @selector(setEmojiPanelOpen:), 0);
    r16 = DYMsg(self, @selector(endEditing:), 1);
    r17 = DYMsg(self, @selector(replyTarget));
    r18 = DYMsg(self, @selector(setReplyTarget:), 0);
    r19 = DYMsg(self, @selector(setNeedsLayout));
    r20 = DYMsg(self, @selector(layoutIfNeeded));
    r21 = DYMsg(self, @selector(awemeID));
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x90), 3);
    r23 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r22);
    if (!r17) goto label_0x3a0758;
    r24 = DYMsg(r17, @selector(cid));
    r25 = DYMsg(r24, @selector(length));
    if (((r25 == 0) & 1)) goto label_0x3a0758;
    r26 = DYMsg(r17, @selector(isSubReply));
    if (!r26) goto label_0x3a0730;
    r27 = DYMsg(r17, @selector(parentCID));
    r28 = DYMsg(r27, @selector(length));
    if (((r28 == 0) & 1)) goto label_0x3a0730;
    r29 = DYMsg(r17, @selector(parentCID));
    r30 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), r29, @"reply_id");
    goto label_0x3a0738;

label_0x3a0728: ;
    goto label_0x3a0a64;

label_0x3a0730: ;

label_0x3a0738: ;
    r31 = DYMsg(r17, @selector(cid));
    r32 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), r31, @"reply_id");

label_0x3a0758: ;
    r33 = DYMsg(objc_getClass("DIInsIGCommentItem"), @selector(new));
    r34 = DYMsg(r33, @selector(setNickname:), @"我");
    r35 = DYMsg(r34, @selector(setText:), @"我");
    r36 = DYMsg(r33, @selector(setLocalAttachImage:), r5);
    r37 = DYMsg(r33, @selector(setTimeText:), @"刚刚");
    r38 = DYMsg(r33, @selector(setIsSubReply:), (r17 != 0));
    if (!(r17 != 0)) goto label_0x3a07d4;
    r39 = DYMsg(r17, @selector(isSubReply));
    if (!r39) goto label_0x3a07e4;
    r40 = DYMsg(r17, @selector(parentCID));
    goto label_0x3a07f4;

label_0x3a07d4: ;
    goto label_0x3a07fc;

label_0x3a07e4: ;
    r41 = DYMsg(r17, @selector(cid));

label_0x3a07f4: ;

label_0x3a07fc: ;
    r42 = DYMsg(r33, @selector(setParentCID:), v0);
    if (!0) goto label_0x3a0810;

label_0x3a0810: ;
    if (!r39) goto label_0x3a0818;

label_0x3a0818: ;
    r43 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r44 = DYMsg(r33, @selector(setLoadedReplies:), r43);
    if (!(r17 != 0)) goto label_0x3a08ec;
    r45 = DYMsg(r17, @selector(isSubReply));
    if (!r45) goto label_0x3a0918;
    r46 = DYMsg(self, @selector(topComments));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r47) goto label_0x3a0914;

label_0x3a0880: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3a0890;
    r48 = DYCallSDK(objc_enumerationMutation, r46);

label_0x3a0890: ;
    r49 = DYMsg(v8[0], @selector(cid));
    r50 = DYMsg(r17, @selector(parentCID));
    r51 = DYMsg(r49, @selector(isEqualToString:), r50);
    if (r51) goto label_0x3a090c;
    if ((0 + 1) < r47) goto label_0x3a0884;
    r52 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r52) goto label_0x3a0880;
    goto label_0x3a0914;

label_0x3a08ec: ;
    r53 = DYMsg(self, @selector(topComments));
    r54 = DYMsg(r53, @selector(insertObject:atIndex:), r33, 0);
    goto label_0x3a0950;

label_0x3a0918: ;
    r55 = DYMsg(r53, @selector(loadedReplies));
    r56 = DYMsg(r55, @selector(insertObject:atIndex:), r33, 0);
    r57 = DYMsg(r53, @selector(replyTotal));
    r58 = DYMsg(r53, @selector(setReplyTotal:), (r57 + 1));
    r59 = DYMsg(r53, @selector(setRepliesExpanded:), 1);
    r60 = DYMsg(self, @selector(totalCount));
    r61 = DYMsg(self, @selector(setTotalCount:), (r60 + 1));
    r62 = DYMsg(self, @selector(onCountChanged));
    if (((r62 == 0) & 1)) goto label_0x3a09b0;
    r63 = DYMsg(self, @selector(onCountChanged));
    r64 = DYMsg(self, @selector(totalCount));
    r65 = (v8)(r63, r64, (r60 + 1), 0);

label_0x3a09b0: ;
    r66 = DYMsg(self, @selector(rebuildFlatRows));
    r67 = DYMsg(self, @selector(emptyLbl));
    r68 = DYMsg(r67, @selector(setHidden:), 1);
    r69 = DYMsg(self, @selector(tableView));
    r70 = DYMsg(r69, @selector(reloadData));
    *&local_0x58 = /* weak */ self;
    r71 = hook_or_fn_0x3a1c5c(1, @"/aweme/v1/comment/publish/", r23, &local_0x28);
    if (stack_chk_guard != &hook_or_fn_0x3a1ac8) goto label_0x3a0a7c;
    return;

label_0x3a0a7c: ;
    goto label_0x3a0a94;
    r72 = __Unwind_Resume(&local_0x58);

label_0x3a0884: ;
label_0x3a090c: ;
label_0x3a0914: ;
label_0x3a0950: ;
label_0x3a0a64: ;
label_0x3a0a94: ;
    return;
}

// [0x3a0a98..0x3a0ab0]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(self, @selector(handleSend));
    return 1;
}

// [0x3a0ab0..0x3a0adc]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(flatRows));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x3a0adc..0x3a0b80]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r2 = DYMsg(self, @selector(flatRows));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x3a0b64;
    r4 = DYMsg(self, @selector(flatRows));
    r5 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(tableView, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, v30, r5, heightForRowAtIndexPath);
    r9 = DYMsg(objc_getClass("DIInsIGCommentRowCell"), @selector(heightForItem:width:), r6, heightForRowAtIndexPath);
    goto label_0x3a0b6c;

label_0x3a0b64: ;
    return d0;

label_0x3a0b6c: ;
    return (double)DYVal();
}

// [0x3a0b80..0x3a0d8c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78;
    DYVal v29, v30;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"igcm", cellForRowAtIndexPath);
    r2 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(flatRows));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x3a0d38;
    r5 = DYMsg(self, @selector(flatRows));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(self, @selector(darkMode));
    r9 = DYMsg(r1, @selector(configureWithItem:dark:), r7, r8);
    *(v29 - 0x70) = /* weak */ self;
    r10 = DYMsg(r1, @selector(setOnAuthorTap:), &local_0x78);
    r11 = DYMsg(r1, @selector(setOnReplyTap:), &local_0x50);
    r12 = DYMsg(r1, @selector(setOnExpandTap:), &local_0x28);
    r13 = DYMsg(r1, @selector(setOnLikeTap:), &local_0x0);
    r14 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r15 = DYMsg(self, @selector(flatRows));
    r16 = DYMsg(r15, @selector(count));
    if (r14 < (r16 - 4)) goto label_0x3a0d1c;
    r17 = DYMsg(self, @selector(hasMore));
    if (!r17) goto label_0x3a0d1c;
    r18 = DYMsg(self, @selector(isLoading));
    if ((r18 & 1)) goto label_0x3a0d20;
    r19 = DYMsg(self, @selector(loadCommentsReset:), 0);
    goto label_0x3a0d20;
    return r1;
    goto label_0x3a0d74;
    goto label_0x3a0d78;
    goto label_0x3a0d7c;
    goto label_0x3a0d80;
    r20 = __Unwind_Resume(r1, v30, 0, r8);

label_0x3a0d1c: ;
label_0x3a0d20: ;
label_0x3a0d38: ;
label_0x3a0d74: ;
label_0x3a0d78: ;
label_0x3a0d7c: ;
label_0x3a0d80: ;
    return (id)DYVal();
}

// [0x3a0d8c..0x3a0d98]
- (id)awemeID {
    return self->_awemeID;
}

// [0x3a0d98..0x3a0da4]
- (void)setAwemeID:(id)awemeID {
    self->_awemeID = awemeID;
    return;
}

// [0x3a0da4..0x3a0db0]
- (id)videoAuthorName {
    return self->_videoAuthorName;
}

// [0x3a0db0..0x3a0dbc]
- (void)setVideoAuthorName:(id)videoAuthorName {
    self->_videoAuthorName = videoAuthorName;
    return;
}

// [0x3a0dbc..0x3a0dc8]
- (id)videoAuthorUID {
    return self->_videoAuthorUID;
}

// [0x3a0dc8..0x3a0dd4]
- (void)setVideoAuthorUID:(id)videoAuthorUID {
    self->_videoAuthorUID = videoAuthorUID;
    return;
}

// [0x3a0dd4..0x3a0de0]
- (NSInteger)totalCount {
    return self->_totalCount;
}

// [0x3a0de0..0x3a0dec]
- (void)setTotalCount:(NSInteger)totalCount {
    self->_totalCount = totalCount;
    return;
}

// [0x3a0dec..0x3a0df8]
- (BOOL)darkMode {
    return self->_darkMode;
}

// [0x3a0df8..0x3a0e04]
- (void)setDarkMode:(BOOL)darkMode {
    self->_darkMode = darkMode;
    return;
}

// [0x3a0e04..0x3a0e10]
- (id /* block */)onCountChanged {
    return self->_onCountChanged;
}

// [0x3a0e10..0x3a0e1c]
- (void)setOnCountChanged:(id /* block */)onCountChanged {
    self->_onCountChanged = onCountChanged;
    return;
}

// [0x3a0e1c..0x3a0e28]
- (id)dimView {
    return self->_dimView;
}

// [0x3a0e28..0x3a0e54]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x3a0e54..0x3a0e60]
- (id)sheetView {
    return self->_sheetView;
}

// [0x3a0e60..0x3a0e8c]
- (void)setSheetView:(id)sheetView {
    self->_sheetView = sheetView;
    return;
}

// [0x3a0e8c..0x3a0e98]
- (id)grabberView {
    return self->_grabberView;
}

// [0x3a0e98..0x3a0ec4]
- (void)setGrabberView:(id)grabberView {
    self->_grabberView = grabberView;
    return;
}

// [0x3a0ec4..0x3a0ed0]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x3a0ed0..0x3a0efc]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x3a0efc..0x3a0f08]
- (id)tableView {
    return self->_tableView;
}

// [0x3a0f08..0x3a0f34]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x3a0f34..0x3a0f40]
- (id)spinner {
    return self->_spinner;
}

// [0x3a0f40..0x3a0f6c]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x3a0f6c..0x3a0f78]
- (id)emptyLbl {
    return self->_emptyLbl;
}

// [0x3a0f78..0x3a0fa4]
- (void)setEmptyLbl:(id)emptyLbl {
    self->_emptyLbl = emptyLbl;
    return;
}

// [0x3a0fa4..0x3a0fb0]
- (id)composerView {
    return self->_composerView;
}

// [0x3a0fb0..0x3a0fdc]
- (void)setComposerView:(id)composerView {
    self->_composerView = composerView;
    return;
}

// [0x3a0fdc..0x3a0fe8]
- (id)composerHairline {
    return self->_composerHairline;
}

// [0x3a0fe8..0x3a1014]
- (void)setComposerHairline:(id)composerHairline {
    self->_composerHairline = composerHairline;
    return;
}

// [0x3a1014..0x3a1020]
- (id)replyBanner {
    return self->_replyBanner;
}

// [0x3a1020..0x3a104c]
- (void)setReplyBanner:(id)replyBanner {
    self->_replyBanner = replyBanner;
    return;
}

// [0x3a104c..0x3a1058]
- (id)replyBannerLbl {
    return self->_replyBannerLbl;
}

// [0x3a1058..0x3a1084]
- (void)setReplyBannerLbl:(id)replyBannerLbl {
    self->_replyBannerLbl = replyBannerLbl;
    return;
}

// [0x3a1084..0x3a1090]
- (id)replyCancelBtn {
    return self->_replyCancelBtn;
}

// [0x3a1090..0x3a10bc]
- (void)setReplyCancelBtn:(id)replyCancelBtn {
    self->_replyCancelBtn = replyCancelBtn;
    return;
}

// [0x3a10bc..0x3a10c8]
- (id)imagePreviewStrip {
    return self->_imagePreviewStrip;
}

// [0x3a10c8..0x3a10f4]
- (void)setImagePreviewStrip:(id)imagePreviewStrip {
    self->_imagePreviewStrip = imagePreviewStrip;
    return;
}

// [0x3a10f4..0x3a1100]
- (id)imagePreviewIV {
    return self->_imagePreviewIV;
}

// [0x3a1100..0x3a112c]
- (void)setImagePreviewIV:(id)imagePreviewIV {
    self->_imagePreviewIV = imagePreviewIV;
    return;
}

// [0x3a112c..0x3a1138]
- (id)imageRemoveBtn {
    return self->_imageRemoveBtn;
}

// [0x3a1138..0x3a1164]
- (void)setImageRemoveBtn:(id)imageRemoveBtn {
    self->_imageRemoveBtn = imageRemoveBtn;
    return;
}

// [0x3a1164..0x3a1170]
- (id)pendingAttachImage {
    return self->_pendingAttachImage;
}

// [0x3a1170..0x3a119c]
- (void)setPendingAttachImage:(id)pendingAttachImage {
    self->_pendingAttachImage = pendingAttachImage;
    return;
}

// [0x3a119c..0x3a11a8]
- (id)voiceBar {
    return self->_voiceBar;
}

// [0x3a11a8..0x3a11d4]
- (void)setVoiceBar:(id)voiceBar {
    self->_voiceBar = voiceBar;
    return;
}

// [0x3a11d4..0x3a11e0]
- (id)voicePulseDot {
    return self->_voicePulseDot;
}

// [0x3a11e0..0x3a120c]
- (void)setVoicePulseDot:(id)voicePulseDot {
    self->_voicePulseDot = voicePulseDot;
    return;
}

// [0x3a120c..0x3a1218]
- (id)voiceTimerLbl {
    return self->_voiceTimerLbl;
}

// [0x3a1218..0x3a1244]
- (void)setVoiceTimerLbl:(id)voiceTimerLbl {
    self->_voiceTimerLbl = voiceTimerLbl;
    return;
}

// [0x3a1244..0x3a1250]
- (id)voiceCancelBtn {
    return self->_voiceCancelBtn;
}

// [0x3a1250..0x3a127c]
- (void)setVoiceCancelBtn:(id)voiceCancelBtn {
    self->_voiceCancelBtn = voiceCancelBtn;
    return;
}

// [0x3a127c..0x3a1288]
- (id)voiceSendBtn {
    return self->_voiceSendBtn;
}

// [0x3a1288..0x3a12b4]
- (void)setVoiceSendBtn:(id)voiceSendBtn {
    self->_voiceSendBtn = voiceSendBtn;
    return;
}

// [0x3a12b4..0x3a12c0]
- (id)audioRecorder {
    return self->_audioRecorder;
}

// [0x3a12c0..0x3a12ec]
- (void)setAudioRecorder:(id)audioRecorder {
    self->_audioRecorder = audioRecorder;
    return;
}

// [0x3a12ec..0x3a12f8]
- (id)voiceTimer {
    return self->_voiceTimer;
}

// [0x3a12f8..0x3a1324]
- (void)setVoiceTimer:(id)voiceTimer {
    self->_voiceTimer = voiceTimer;
    return;
}

// [0x3a1324..0x3a1330]
- (NSInteger)voiceSeconds {
    return self->_voiceSeconds;
}

// [0x3a1330..0x3a133c]
- (void)setVoiceSeconds:(NSInteger)voiceSeconds {
    self->_voiceSeconds = voiceSeconds;
    return;
}

// [0x3a133c..0x3a1348]
- (BOOL)isRecordingVoice {
    return self->_isRecordingVoice;
}

// [0x3a1348..0x3a1354]
- (void)setIsRecordingVoice:(BOOL)isRecordingVoice {
    self->_isRecordingVoice = isRecordingVoice;
    return;
}

// [0x3a1354..0x3a1360]
- (id)emojiRow {
    return self->_emojiRow;
}

// [0x3a1360..0x3a138c]
- (void)setEmojiRow:(id)emojiRow {
    self->_emojiRow = emojiRow;
    return;
}

// [0x3a138c..0x3a1398]
- (id)emojiButtons {
    return self->_emojiButtons;
}

// [0x3a1398..0x3a13c4]
- (void)setEmojiButtons:(id)emojiButtons {
    self->_emojiButtons = emojiButtons;
    return;
}

// [0x3a13c4..0x3a13d0]
- (id)leftAvatarBtn {
    return self->_leftAvatarBtn;
}

// [0x3a13d0..0x3a13fc]
- (void)setLeftAvatarBtn:(id)leftAvatarBtn {
    self->_leftAvatarBtn = leftAvatarBtn;
    return;
}

// [0x3a13fc..0x3a1408]
- (id)myAvatarIV {
    return self->_myAvatarIV;
}

// [0x3a1408..0x3a1434]
- (void)setMyAvatarIV:(id)myAvatarIV {
    self->_myAvatarIV = myAvatarIV;
    return;
}

// [0x3a1434..0x3a1440]
- (id)avatarMicBadge {
    return self->_avatarMicBadge;
}

// [0x3a1440..0x3a146c]
- (void)setAvatarMicBadge:(id)avatarMicBadge {
    self->_avatarMicBadge = avatarMicBadge;
    return;
}

// [0x3a146c..0x3a1478]
- (id)inputPill {
    return self->_inputPill;
}

// [0x3a1478..0x3a14a4]
- (void)setInputPill:(id)inputPill {
    self->_inputPill = inputPill;
    return;
}

// [0x3a14a4..0x3a14b0]
- (id)pillLeftMicBtn {
    return self->_pillLeftMicBtn;
}

// [0x3a14b0..0x3a14dc]
- (void)setPillLeftMicBtn:(id)pillLeftMicBtn {
    self->_pillLeftMicBtn = pillLeftMicBtn;
    return;
}

// [0x3a14dc..0x3a14e8]
- (id)inputField {
    return self->_inputField;
}

// [0x3a14e8..0x3a1514]
- (void)setInputField:(id)inputField {
    self->_inputField = inputField;
    return;
}

// [0x3a1514..0x3a1520]
- (id)photoBtn {
    return self->_photoBtn;
}

// [0x3a1520..0x3a154c]
- (void)setPhotoBtn:(id)photoBtn {
    self->_photoBtn = photoBtn;
    return;
}

// [0x3a154c..0x3a1558]
- (id)emojiToggleBtn {
    return self->_emojiToggleBtn;
}

// [0x3a1558..0x3a1584]
- (void)setEmojiToggleBtn:(id)emojiToggleBtn {
    self->_emojiToggleBtn = emojiToggleBtn;
    return;
}

// [0x3a1584..0x3a1590]
- (id)sendBtn {
    return self->_sendBtn;
}

// [0x3a1590..0x3a15bc]
- (void)setSendBtn:(id)sendBtn {
    self->_sendBtn = sendBtn;
    return;
}

// [0x3a15bc..0x3a15c8]
- (id)emojiPanel {
    return self->_emojiPanel;
}

// [0x3a15c8..0x3a15f4]
- (void)setEmojiPanel:(id)emojiPanel {
    self->_emojiPanel = emojiPanel;
    return;
}

// [0x3a15f4..0x3a1600]
- (BOOL)emojiPanelOpen {
    return self->_emojiPanelOpen;
}

// [0x3a1600..0x3a160c]
- (void)setEmojiPanelOpen:(BOOL)emojiPanelOpen {
    self->_emojiPanelOpen = emojiPanelOpen;
    return;
}

// [0x3a160c..0x3a1618]
- (id)tipToastLbl {
    return self->_tipToastLbl;
}

// [0x3a1618..0x3a1644]
- (void)setTipToastLbl:(id)tipToastLbl {
    self->_tipToastLbl = tipToastLbl;
    return;
}

// [0x3a1644..0x3a1650]
- (id)topComments {
    return self->_topComments;
}

// [0x3a1650..0x3a167c]
- (void)setTopComments:(id)topComments {
    self->_topComments = topComments;
    return;
}

// [0x3a167c..0x3a1688]
- (id)flatRows {
    return self->_flatRows;
}

// [0x3a1688..0x3a16b4]
- (void)setFlatRows:(id)flatRows {
    self->_flatRows = flatRows;
    return;
}

// [0x3a16b4..0x3a16c0]
- (id)replyTarget {
    return self->_replyTarget;
}

// [0x3a16c0..0x3a16ec]
- (void)setReplyTarget:(id)replyTarget {
    self->_replyTarget = replyTarget;
    return;
}

// [0x3a16ec..0x3a16f8]
- (NSInteger)cursor {
    return self->_cursor;
}

// [0x3a16f8..0x3a1704]
- (void)setCursor:(NSInteger)cursor {
    self->_cursor = cursor;
    return;
}

// [0x3a1704..0x3a1710]
- (BOOL)hasMore {
    return self->_hasMore;
}

// [0x3a1710..0x3a171c]
- (void)setHasMore:(BOOL)hasMore {
    self->_hasMore = hasMore;
    return;
}

// [0x3a171c..0x3a1728]
- (BOOL)isLoading {
    return self->_isLoading;
}

// [0x3a1728..0x3a1734]
- (void)setIsLoading:(BOOL)isLoading {
    self->_isLoading = isLoading;
    return;
}

// [0x3a1734..0x3a1740]
- (BOOL)expandedSheet {
    return self->_expandedSheet;
}

// [0x3a1740..0x3a174c]
- (void)setExpandedSheet:(BOOL)expandedSheet {
    self->_expandedSheet = expandedSheet;
    return;
}

// [0x3a174c..0x3a1758]
- (double)keyboardH {
    return self->_keyboardH;
}

// [0x3a1758..0x3a1764]
- (void)setKeyboardH:(double)keyboardH {
    self->_keyboardH = keyboardH;
    return;
}


@end
