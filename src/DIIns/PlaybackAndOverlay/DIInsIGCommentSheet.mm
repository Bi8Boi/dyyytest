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
    r1 = [(id)*(arg0 + 0x20) dismissSelf];
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x8, arg3);
    return arg1;
}

// [0x3a18c0..0x3a18ec]
DYVal hook_or_fn_0x3a18c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) setReplyTargetItem:arg1];
    return *(arg0 + 0x20);
}

// [0x3a18ec..0x3a1918]
DYVal hook_or_fn_0x3a18ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) toggleExpandRepliesForItem:arg1];
    return *(arg0 + 0x20);
}

// [0x3a1918..0x3a1950]
DYVal hook_or_fn_0x3a1918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) toggleLikeForItem:arg1 button:arg2];
    return *(arg0 + 0x20);
}

// [0x3a1950..0x3a1ac8] // Refs: AWERouter, NSMutableString, TTKRouter
DYVal hook_or_fn_0x3a1950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] uid];
    r2 = [arg0[0x20] secUID];
    r3 = [(id)r1 length];
    if (r3) goto label_0x3a19a0;
    r4 = [(id)r2 length];
    if (!r4) goto label_0x3a1aa0;

label_0x3a19a0: ;
    r5 = [(id)r1 length];
    r6 = [NSMutableString stringWithFormat:@"aweme://user/profile/%@"];
    r7 = [(id)r2 length];
    if (!r7) goto label_0x3a19f0;
    r8 = [(id)r6 appendFormat:@"?sec_uid=%@"];

label_0x3a19f0: ;
    if (DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x3a1a14;
    r9 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x3a1a9c;

label_0x3a1a38: ;
    if ((*v8) == (*v8)) goto label_0x3a1a48;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);

label_0x3a1a48: ;
    r11 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    if (((DY_SDK_CALL(NSClassFromString, @"TTKRouter") == 0) & 1)) goto label_0x3a1a88;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"TTKRouter"), r11);
    if (!(r12 & 1)) goto label_0x3a1a88;
    r13 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"TTKRouter"), r11, r6);
    goto label_0x3a1a9c;
    if (r11 != 1) goto label_0x3a1ac4;
    r14 = DY_SDK_CALL(objc_begin_catch, r13, r11, r6);
    r15 = DY_SDK_CALL(objc_end_catch, r14, r11, r6);
    if ((0 + 1) < r9) goto label_0x3a1a3c;
    r16 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r16) goto label_0x3a1a38;
    if ((*stack_chk_guard) != v8) goto label_0x3a1ac0;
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"comment"];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"comment", arg3);
    if (!(r3 & 1)) goto label_0x3a1c44;
    r4 = [(id)arg1 objectForKeyedSubscript:@"comment"];
    if (!r4) goto label_0x3a1c4c;
    if (!*(arg0 + 0x28)) goto label_0x3a1c4c;
    r5 = [arg0[0x20] isSubReply];
    r6 = [arg0[0x20] parentCID];
    r7 = [(id)*(arg0 + 0x28) videoAuthorUID];
    r8 = hook_or_fn_0x3a1f98(r4, r5, r6, r7);
    if (!r8) goto label_0x3a1c48;
    r9 = [(id)r8 cid];
    r10 = [arg0[0x20] setCid:r9];
    r11 = [(id)r8 nickname];
    r12 = [arg0[0x20] setNickname:r11];
    r13 = [(id)r8 uid];
    r14 = [arg0[0x20] setUid:r13];
    r15 = [(id)r8 secUID];
    r16 = [arg0[0x20] setSecUID:r15];
    r17 = [(id)r8 avatarURLs];
    r18 = [arg0[0x20] setAvatarURLs:r17];
    r19 = [(id)*(arg0 + 0x28) tableView];
    r20 = [(id)r19 reloadData];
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x3a1cbc;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3a1cbc;
    r2 = [(id)arg1 hasPrefix:@"http"];
    if (!r2) goto label_0x3a1cf4;
    goto label_0x3a1d10;

label_0x3a1cbc: ;
    if (!arg3) goto label_0x3a1e2c;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x58);
    goto label_0x3a1e28;

label_0x3a1cf4: ;
    r4 = [@"https://aweme.snssdk.com" stringByAppendingString:arg1];

label_0x3a1d10: ;
    tmp5 = ((arg0 != 0) ? @"postWithURLString:params:completion:" : @"getWithURLString:params:completion:");
    tmp6 = ((arg0 != 0) ? @"postWithURLString:params:headers:completion:" : @"getWithURLString:params:headers:completion:");
    r7 = DY_SDK_CALL(NSSelectorFromString, tmp5);
    r8 = DY_SDK_CALL(NSSelectorFromString, tmp6);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r7);
    if (!(r9 & 1)) goto label_0x3a1db0;
    r10 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r7, r4);
    goto label_0x3a1e1c;
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), ((arg2 == 0) ? NSDictionary0__struct : arg2), r4, ((arg2 == 0) ? NSDictionary0__struct : arg2));
    if (!(r11 & 1)) goto label_0x3a1df8;
    r12 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), ((arg2 == 0) ? NSDictionary0__struct : arg2), r4);
    goto label_0x3a1e1c;
    if (((arg2 == 0) ? NSDictionary0__struct : arg2) != 1) goto label_0x3a1e40;
    r13 = DY_SDK_CALL(objc_begin_catch, r12, ((arg2 == 0) ? NSDictionary0__struct : arg2), r4, ((arg2 == 0) ? NSDictionary0__struct : arg2));
    r14 = DY_SDK_CALL(objc_end_catch, r13, ((arg2 == 0) ? NSDictionary0__struct : arg2), r4, ((arg2 == 0) ? NSDictionary0__struct : arg2));

label_0x3a1df8: ;
    if (!arg3) goto label_0x3a1e20;
    r15 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = [NSError errorWithDomain:@"DICm" code:-1 userInfo:0];
    return (arg0[0x20][0x10])(arg0[0x20], 0, r1, -1);
    return r1;
}

// [0x3a1e74..0x3a1f60] // Refs: NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3a1e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal cond, v30;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (((cond != 0) ? arg1 : 0)) goto label_0x3a1f04;
    r3 = [NSData class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x3a1f00;
    r5 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg1, 0);
    if (!(r7 & 1)) goto label_0x3a1ef8;
    goto label_0x3a1f04;

label_0x3a1f00: ;

label_0x3a1f04: ;
    if (!arg0[0x20]) goto label_0x3a1f4c;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x3a1ef8: ;
label_0x3a1f4c: ;
    return (DYVal)DYVal();
}

// [0x3a1f60..0x3a1f94] // Refs: NSError
DYVal hook_or_fn_0x3a1f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSError errorWithDomain:@"DICm" code:-2 userInfo:0];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a2050;
    r3 = hook_or_fn_0x3a2530(arg0, @"text", arg2, arg3);
    r4 = [(id)r3 length];
    if (r4) goto label_0x3a2008;

label_0x3a2008: ;
    r5 = [(id)arg0 objectForKeyedSubscript:@"user"];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"user");
    if (!(r7 & 1)) goto label_0x3a2058;
    r8 = [(id)arg0 objectForKeyedSubscript:@"user"];
    goto label_0x3a2060;

label_0x3a2050: ;
    goto label_0x3a2508;

label_0x3a2058: ;
    r9 = [DIInsIGCommentItem new];
    r10 = hook_or_fn_0x3a2530(arg0, @"cid");
    r11 = [(id)r9 setCid:r10];
    r12 = [(id)r9 setParentCID:((arg2 == 0) ? @"" : arg2)];
    r13 = hook_or_fn_0x3a2530(NSDictionary0__struct, @"uid", ((arg2 == 0) ? @"" : arg2));
    r14 = [(id)r9 setUid:r13];
    r15 = hook_or_fn_0x3a2530(NSDictionary0__struct, @"sec_uid", r13);
    r16 = [(id)r9 setSecUID:r15];
    r17 = hook_or_fn_0x3a2530(NSDictionary0__struct, @"nickname", r15);
    r18 = [(id)r17 length];
    r19 = [(id)r9 setNickname:((r18 == 0) ? @"抖音用户" : r17)];
    r20 = [NSDictionary class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, NSDictionary0__struct, r20, ((r18 == 0) ? @"抖音用户" : r17));
    if (!(r21 & 1)) goto label_0x3a22c4;
    r22 = [@[@"avatar_thumb", @"avatar_medium", @"avatar_larger"] countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (!r22) goto label_0x3a22c4;

label_0x3a2188: ;
    if ((*v8) == g_data_0x76c3c8) goto label_0x3a21a4;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatar_thumb", @"avatar_medium", @"avatar_larger"]);

label_0x3a21a4: ;
    r24 = [NSDictionary0__struct objectForKeyedSubscript:v8[0]];
    r25 = [NSDictionary class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, v8[0]);
    if (!(r26 & 1)) goto label_0x3a229c;
    r27 = [(id)r24 objectForKeyedSubscript:@"url_list"];
    r28 = [NSArray class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, @"url_list");
    if (!(r29 & 1)) goto label_0x3a2294;
    r30 = [NSMutableArray array];
    r31 = [(id)r27 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (!r31) goto label_0x3a2270;

label_0x3a2220: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3a2230;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r27);
    r33 = [NSString class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r33);
    if (!(r34 & 1)) goto label_0x3a2258;
    r35 = [(*v8)[0] hasPrefix:@"http"];
    if (!r35) goto label_0x3a2258;
    r36 = [(id)r30 addObject:(*v8)[0]];
    if ((0 + 1) < r31) goto label_0x3a2224;
    r37 = [(id)r27 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (r37) goto label_0x3a2220;
    r38 = [(id)r30 count];
    if (r38) goto label_0x3a22cc;
    if ((0 + 1) < r22) goto label_0x3a2190;
    r39 = [@[@"avatar_thumb", @"avatar_medium", @"avatar_larger"] countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (r39) goto label_0x3a2188;
    goto label_0x3a22e4;
    r40 = [(id)r30 copy];
    r41 = [(id)r37 setAvatarURLs:r40];
    r42 = [(id)r37 setText:@"[图片/表情评论]"];
    r43 = hook_or_fn_0x3a25dc(@"url_list", @"create_time", @"[图片/表情评论]", (v29 - 0xf0));
    if (r43 < 1) goto label_0x3a2344;
    r44 = [NSDate date];
    r45 = [(id)r44 timeIntervalSince1970];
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
    r46 = [(id)v0 stringWithFormat:v2];

label_0x3a2408: ;
    r47 = [@selector(iconOnlyMode) setTimeText:r46];
    r48 = hook_or_fn_0x3a2530(@"url_list", @"label_text", r46);
    r49 = [(id)r48 length];
    if (r49) goto label_0x3a2478;
    r50 = [@selector(iconOnlyMode) length];
    if (!r50) goto label_0x3a2478;
    r51 = [@selector(iconOnlyMode) uid];
    r52 = [(id)r51 isEqualToString:@selector(iconOnlyMode)];
    if (!r52) goto label_0x3a2470;

label_0x3a2470: ;
    r53 = [@"[图片/表情评论]" setLabelText:@"作者"];
    r54 = hook_or_fn_0x3a25dc(@"url_list", @"digg_count", @"作者");
    r55 = [@"[图片/表情评论]" setDiggCount:r54];
    r56 = hook_or_fn_0x3a25dc(@"url_list", @"user_digged", r54);
    r57 = [@"[图片/表情评论]" setUserDigged:(r56 > 0)];
    if (!(arg1 & 1)) goto label_0x3a24b8;
    goto label_0x3a24c8;

label_0x3a24b8: ;
    r58 = hook_or_fn_0x3a25dc(@"url_list", @"reply_comment_total");

label_0x3a24c8: ;
    r59 = [@"[图片/表情评论]" setReplyTotal:v2];
    r60 = [@"[图片/表情评论]" setIsSubReply:arg1];
    r61 = [NSMutableArray array];
    r62 = [@"[图片/表情评论]" setLoadedReplies:r61];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3a252c;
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a2570;
    r3 = [(id)arg0 objectForKeyedSubscript:arg1];
    goto label_0x3a2574;

label_0x3a2570: ;

label_0x3a2574: ;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x3a2594;
    goto label_0x3a25c4;

label_0x3a2594: ;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(stringValue));
    if (!(r6 & 1)) goto label_0x3a25bc;
    r7 = [0 stringValue];
    goto label_0x3a25c4;

label_0x3a25bc: ;
    return @"";

label_0x3a25c4: ;
    return (DYVal)DYVal();
}

// [0x3a25dc..0x3a2658] // Refs: NSDictionary
DYVal hook_or_fn_0x3a25dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a261c;
    r3 = [(id)arg0 objectForKeyedSubscript:arg1];
    goto label_0x3a2620;

label_0x3a261c: ;

label_0x3a2620: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(longLongValue));
    if (!(r4 & 1)) goto label_0x3a263c;
    r5 = [0 longLongValue];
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
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x3a2674..0x3a27fc] // Refs: NSArray
DYVal hook_or_fn_0x3a2674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!*(arg0 + 0x28)) goto label_0x3a27e0;
    r1 = [arg0[0x20] setLoadingReplies:0];
    r2 = [(id)arg1 objectForKeyedSubscript:@"comments"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"comments", arg3);
    if (!(r4 & 1)) goto label_0x3a26dc;
    r5 = [(id)arg1 objectForKeyedSubscript:@"comments"];
    goto label_0x3a26e0;

label_0x3a26dc: ;
    r6 = [arg0[0x20] loadedReplies];
    r7 = [(id)r6 removeAllObjects];
    r8 = [0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r8) goto label_0x3a2794;

label_0x3a270c: ;
    if ((*v8) == (*v8)) goto label_0x3a271c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, 0);
    r10 = [arg0[0x20] cid];
    r11 = [(id)*(arg0 + 0x28) videoAuthorUID];
    r12 = hook_or_fn_0x3a1f98((*v8)[0], 1, r10, r11);
    if (!r12) goto label_0x3a277c;
    r13 = [arg0[0x20] loadedReplies];
    r14 = [(id)r13 addObject:r12];
    if ((0 + 1) < r8) goto label_0x3a2710;
    r15 = [0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r15) goto label_0x3a270c;
    r16 = [arg0[0x20] loadedReplies];
    r17 = [(id)r16 count];
    r18 = [arg0[0x20] setRepliesExpanded:(r17 != 0)];
    r19 = [(id)*(arg0 + 0x28) rebuildFlatRows];
    r20 = [(id)*(arg0 + 0x28) tableView];
    r21 = [(id)r20 reloadData];
    if ((*stack_chk_guard) != (*v8)) goto label_0x3a27f8;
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
    r1 = [super initWithFrame:CGRectMake(frame, dark, authorName, d3)];
    if (!r1) goto label_0x39de9c;
    r2 = hook_or_fn_0x3a315c(0, &local_0xdf, &local_0xde, dark);
    r1->_darkMode = w22;
    r1->_videoAuthorName = ((dark == 0) ? @"" : dark);
    r3 = [NSMutableArray array];
    r1->_topComments = r3;
    r4 = [NSMutableArray array];
    r1->_flatRows = r4;
    r5 = [NSMutableArray array];
    r1->_emojiButtons = r5;
    r1->_hasMore = 1;
    if (!(v23 & 1)) goto label_0x39c93c;
    r6 = [UIColor clearColor];
    if ((v22 & 1)) goto label_0x39c970;
    goto label_0x39ca38;

label_0x39c93c: ;
    if (!(v22 & 1)) goto label_0x39ca28;
    r7 = [v8[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r9 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r10 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r11 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x39cae0;

label_0x39ca28: ;
    r12 = [(id)v0 whiteColor];
    r13 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r14 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r15 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r16 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r17 = [(id)r1 bounds];
    r18 = [[UIView alloc] initWithFrame:CGRectMake(0.4, 0.435294, 0.47451, 1)];
    r1->_dimView = r18;
    r19 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r20 = [r1->_dimView setBackgroundColor:r19];
    r21 = [r1->_dimView setAlpha:0.0];
    r22 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(dismissSelf)];
    r23 = [r1->_dimView addGestureRecognizer:r22];
    r24 = [(id)r1 addSubview:r1->_dimView];
    r25 = [UIView new];
    r1->_sheetView = r25;
    r26 = [r1->_sheetView setBackgroundColor:r12];
    r27 = [r1->_sheetView layer];
    r28 = [(id)r27 setCornerRadius:32];
    r29 = [r1->_sheetView layer];
    r30 = [(id)r29 setCornerCurve:(*kCACornerCurveContinuous)];
    r31 = [r1->_sheetView layer];
    r32 = [(id)r31 setMaskedCorners:3];
    r33 = [r1->_sheetView setClipsToBounds:1];
    if (!w23) goto label_0x39cc70;
    r34 = hook_or_fn_0x45f1dc(0x5c0000, 0, 1, @selector(dismissSelf));
    r35 = [[UIVisualEffectView alloc] initWithEffect:r34];
    r36 = [(id)r35 setTag:0xf10ba];
    r37 = [(id)r35 setAutoresizingMask:18];
    r38 = [r1->_sheetView bounds];
    r39 = [(id)r35 setFrame:CGRectMake(32, 0.435294, 0.47451, 0.52)];
    r40 = hook_or_fn_0x45f55c(r35, 0x5c0000, 0, @selector(dismissSelf));
    r41 = [r1->_sheetView insertSubview:r35 atIndex:0];

label_0x39cc70: ;
    r42 = [(id)r1 addSubview:r1->_sheetView];
    r43 = [UIView new];
    r1->_grabberView = r43;
    r44 = [r1->_grabberView setBackgroundColor:r14];
    r45 = [r1->_grabberView layer];
    r46 = [(id)r45 setCornerRadius:1.5];
    r47 = [r1->_sheetView addSubview:r1->_grabberView];
    r48 = [UILabel new];
    r1->_titleLbl = r48;
    r49 = [UIFont systemFontOfSize:r1->_grabberView weight:v3];
    r50 = [r1->_titleLbl setFont:r49];
    r51 = [r1->_titleLbl setTextColor:r13];
    r52 = [r1->_titleLbl setTextAlignment:1];
    r53 = [r1->_titleLbl setText:@"评论"];
    r54 = [r1->_sheetView addSubview:r1->_titleLbl];
    r55 = [[UITableView alloc] initWithFrame:0 style:v3];
    r1->_tableView = r55;
    r56 = [r1->_tableView setBackgroundColor:r12];
    r57 = [r1->_tableView setSeparatorStyle:0];
    r58 = [r1->_tableView setDataSource:r1];
    r59 = [r1->_tableView setDelegate:r1];
    r60 = [r1->_tableView setKeyboardDismissMode:1];
    r61 = [DIInsIGCommentRowCell class];
    r62 = [r1->_tableView registerClass:r61 forCellReuseIdentifier:@"igcm"];
    r63 = [r1->_sheetView addSubview:r1->_tableView];
    r64 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r64;
    r65 = [r1->_spinner setColor:r14];
    r66 = [r1->_spinner setHidesWhenStopped:1];
    r67 = [r1->_sheetView addSubview:r1->_spinner];
    r68 = [UILabel new];
    r1->_emptyLbl = r68;
    r69 = [UIFont systemFontOfSize:r1->_spinner weight:@"igcm"];
    r70 = [r1->_emptyLbl setFont:r69];
    r71 = [r1->_emptyLbl setTextColor:r14];
    r72 = [r1->_emptyLbl setTextAlignment:1];
    r73 = [r1->_emptyLbl setHidden:1];
    r74 = [r1->_sheetView addSubview:r1->_emptyLbl];
    r75 = [UIView new];
    r1->_composerView = r75;
    r76 = [r1[r1->_composerView] setBackgroundColor:r1->_emptyLbl];
    r77 = [r1->_sheetView addSubview:r1->_composerView];
    r78 = [UIView new];
    r1->_composerHairline = r78;
    r79 = [r1->_composerHairline setBackgroundColor:r15];
    r80 = [r1->_composerView addSubview:r1->_composerHairline];
    r81 = [UIView new];
    r1->_replyBanner = r81;
    if (r34 != 1) goto label_0x39cf20;
    r82 = [UIColor colorWithRed:r1->_composerHairline green:@"igcm" blue:v4 alpha:v5];
    goto label_0x39cf3c;

label_0x39cf20: ;
    r83 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r84 = [r1->_replyBanner setBackgroundColor:r83];
    r85 = [r1->_replyBanner setHidden:1];
    r86 = [r1->_composerView addSubview:r1->_replyBanner];
    r87 = [UILabel new];
    r1->_replyBannerLbl = r87;
    r88 = [UIFont systemFontOfSize:r1->_replyBanner weight:v3];
    r89 = [r1->_replyBannerLbl setFont:r88];
    r90 = [r1->_replyBannerLbl setTextColor:r14];
    r91 = [r1->_replyBanner addSubview:r1->_replyBannerLbl];
    r92 = [UIButton buttonWithType:0];
    r1->_replyCancelBtn = r92;
    r93 = [r1->_replyCancelBtn setTitle:@"×" forState:0];
    r94 = [r1->_replyCancelBtn setTitleColor:r14 forState:0];
    r95 = [UIFont systemFontOfSize:r14 weight:0];
    r96 = [r1->_replyCancelBtn titleLabel];
    r97 = [(id)r96 setFont:r95];
    r98 = [r1->_replyCancelBtn addTarget:r1 action:@selector(cancelReplyTarget) forControlEvents:64];
    r99 = [r1->_replyBanner addSubview:r1->_replyCancelBtn];
    r100 = [UIView new];
    r1->_imagePreviewStrip = r100;
    r101 = [r1->_imagePreviewStrip setBackgroundColor:r12];
    r102 = [r1->_imagePreviewStrip setHidden:1];
    r103 = [r1->_composerView addSubview:r1->_imagePreviewStrip];
    r104 = [UIImageView new];
    r1->_imagePreviewIV = r104;
    r105 = [r1->_imagePreviewIV setContentMode:2];
    r106 = [r1->_imagePreviewIV setClipsToBounds:1];
    r107 = [r1->_imagePreviewIV layer];
    r108 = [(id)r107 setCornerRadius:8];
    r109 = [r1->_imagePreviewStrip addSubview:r1->_imagePreviewIV];
    r110 = [UIButton buttonWithType:0];
    r1->_imageRemoveBtn = r110;
    r111 = [UIColor colorWithRed:0 green:@selector(cancelReplyTarget) blue:64 alpha:v5];
    r112 = [r1->_imageRemoveBtn setBackgroundColor:r111];
    r113 = [r1->_imageRemoveBtn layer];
    r114 = [(id)r113 setCornerRadius:9];
    r115 = [r1->_imageRemoveBtn setTitle:@"×" forState:0];
    r116 = [UIColor whiteColor];
    r117 = [r1->_imageRemoveBtn setTitleColor:r116 forState:0];
    r118 = [UIFont systemFontOfSize:r116 weight:0];
    r119 = [r1->_imageRemoveBtn titleLabel];
    r120 = [(id)r119 setFont:r118];
    r121 = [r1->_imageRemoveBtn addTarget:r1 action:@selector(clearPendingImage) forControlEvents:64];
    r122 = [r1->_imagePreviewStrip addSubview:r1->_imageRemoveBtn];
    r123 = [UIView new];
    r1->_voiceBar = r123;
    if (!r34) goto label_0x39d1e4;
    r124 = [UIColor colorWithRed:r1->_imageRemoveBtn green:@selector(clearPendingImage) blue:64 alpha:v5];
    goto label_0x39d208;

label_0x39d1e4: ;
    r125 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r126 = [r1->_voiceBar setBackgroundColor:r125];
    r127 = [r1->_voiceBar layer];
    r128 = [(id)r127 setCornerRadius:22];
    r129 = [r1->_voiceBar setHidden:1];
    r130 = [r1->_composerView addSubview:r1->_voiceBar];
    r131 = [UIView new];
    r1->_voicePulseDot = r131;
    r132 = [UIColor colorWithRed:r1->_voiceBar green:v3 blue:v4 alpha:v5];
    r133 = [r1->_voicePulseDot setBackgroundColor:r132];
    r134 = [r1->_voicePulseDot layer];
    r135 = [(id)r134 setCornerRadius:5];
    r136 = [r1->_voiceBar addSubview:r1->_voicePulseDot];
    r137 = [UILabel new];
    r1->_voiceTimerLbl = r137;
    r138 = [UIFont monospacedDigitSystemFontOfSize:r1->_voicePulseDot weight:v3];
    r139 = [r1->_voiceTimerLbl setFont:r138];
    r140 = [r1->_voiceTimerLbl setTextColor:r13];
    r141 = [r1->_voiceTimerLbl setText:@"录音中 00:00"];
    r142 = [r1->_voiceBar addSubview:r1->_voiceTimerLbl];
    r143 = [UIButton buttonWithType:1];
    r1->_voiceCancelBtn = r143;
    r144 = [r1->_voiceCancelBtn setTitle:@"取消" forState:0];
    r145 = [r1->_voiceCancelBtn setTitleColor:r14 forState:0];
    r146 = [UIFont systemFontOfSize:r14 weight:0];
    r147 = [r1->_voiceCancelBtn titleLabel];
    r148 = [(id)r147 setFont:r146];
    r149 = [r1->_voiceCancelBtn addTarget:r1 action:@selector(cancelVoiceRecording) forControlEvents:64];
    r150 = [r1->_voiceBar addSubview:r1->_voiceCancelBtn];
    r151 = [UIButton buttonWithType:0];
    r1->_voiceSendBtn = r151;
    r152 = [UIColor colorWithRed:0 green:@selector(cancelVoiceRecording) blue:64 alpha:v5];
    r153 = [r1->_voiceSendBtn setBackgroundColor:r152];
    r154 = [r1->_voiceSendBtn layer];
    r155 = [(id)r154 setCornerRadius:14];
    r156 = [r1->_voiceSendBtn setTitle:@"发送语音" forState:0];
    r157 = [UIColor whiteColor];
    r158 = [r1->_voiceSendBtn setTitleColor:r157 forState:0];
    r159 = [UIFont systemFontOfSize:r157 weight:0];
    r160 = [r1->_voiceSendBtn titleLabel];
    r161 = [(id)r160 setFont:r159];
    r162 = [r1->_voiceSendBtn addTarget:r1 action:@selector(finishAndSendVoice) forControlEvents:64];
    r163 = [r1->_voiceBar addSubview:r1->_voiceSendBtn];
    r164 = [UIView new];
    r1->_emojiRow = r164;
    r165 = [r1->_emojiRow setBackgroundColor:r12];
    r166 = [r1->_composerView addSubview:r1->_emojiRow];
    r167 = [@[@"❤️", @"🙌", @"🔥", @"👏", @"😢", @"😍", @"😮", @"😂"] countByEnumeratingWithState:&local_0x90 objects:&local_0x110 count:16];
    if (!r167) goto label_0x39d588;

label_0x39d4e0: ;
    if (@selector(searchChanged) == (*0)) goto label_0x39d4f8;
    r168 = DY_SDK_CALL(objc_enumerationMutation, @[@"❤️", @"🙌", @"🔥", @"👏", @"😢", @"😍", @"😮", @"😂"]);

label_0x39d4f8: ;
    r169 = [UIButton buttonWithType:0];
    r170 = [(id)r169 setTitle:v8[0] forState:0];
    r171 = [UIFont systemFontOfSize:24];
    r172 = [(id)r169 titleLabel];
    r173 = [(id)r172 setFont:r171];
    r174 = [(id)r169 addTarget:r1 action:@selector(handleEmojiTap:) forControlEvents:64];
    r175 = [r1->_emojiRow addSubview:r169];
    r176 = [r1->_emojiButtons addObject:r169];
    if ((0 + 1) < r167) goto label_0x39d4ec;
    r177 = [@[@"❤️", @"🙌", @"🔥", @"👏", @"😢", @"😍", @"😮", @"😂"] countByEnumeratingWithState:&local_0x90 objects:&local_0x110 count:16];
    if (r177) goto label_0x39d4e0;
    r178 = [UIButton buttonWithType:0];
    r1->_leftAvatarBtn = r178;
    r179 = [r1->_leftAvatarBtn addTarget:r1 action:@selector(handleLeftAvatarTap) forControlEvents:64];
    r180 = [r1->_composerView addSubview:r1->_leftAvatarBtn];
    r181 = [UIImageView new];
    r1->_myAvatarIV = r181;
    r182 = [r1->_myAvatarIV setContentMode:2];
    r183 = [r1->_myAvatarIV setClipsToBounds:1];
    r184 = [r1->_myAvatarIV layer];
    r185 = [(id)r184 setCornerRadius:22];
    r186 = [r1->_myAvatarIV layer];
    r187 = [(id)r186 setBorderWidth:0.5];
    if ((0 + 1) != 1) goto label_0x39d654;
    r188 = [UIColor colorWithWhite:1 alpha:@selector(handleLeftAvatarTap)];
    goto label_0x39d668;

label_0x39d654: ;
    r189 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x39d668: ;
    r190 = [(id)v0 CGColor];
    r191 = [r1->_myAvatarIV layer];
    r192 = [(id)r191 setBorderColor:r190];
    if (!(0 + 1)) goto label_0x39d6c4;
    r193 = [UIColor colorWithRed:r190 green:v3 blue:v4 alpha:v5];
    goto label_0x39d6f4;
    r194 = [UIColor colorWithRed:r190 green:v3 blue:v4 alpha:v5];
    r195 = [r1->_myAvatarIV setBackgroundColor:r194];
    r196 = [r1->_myAvatarIV setUserInteractionEnabled:0];
    r197 = hook_or_fn_0x445f08(r196, 0);
    r198 = [r1->_myAvatarIV setImage:r197];
    *&local_0x88 = /* weak */ r1;
    r199 = hook_or_fn_0x445f44(&local_0x60, &local_0x88, r197);
    r200 = [r1->_leftAvatarBtn addSubview:r1->_myAvatarIV];
    r201 = [UIColor whiteColor];
    r202 = hook_or_fn_0x3a31e4(@"mic", r201, r1->_myAvatarIV);
    r203 = [[UIImageView alloc] initWithImage:r202];
    r1->_avatarMicBadge = r203;
    r204 = [UIColor colorWithRed:r202 green:v3 blue:v4 alpha:v5];
    r205 = [r1->_avatarMicBadge setBackgroundColor:r204];
    r206 = [r1->_avatarMicBadge setContentMode:4];
    r207 = [r1->_avatarMicBadge layer];
    r208 = [(id)r207 setCornerRadius:9];
    r209 = [r1->_avatarMicBadge layer];
    r210 = [(id)r209 setBorderWidth:1.5];
    r211 = [(id)r12 CGColor];
    r212 = [r1->_avatarMicBadge layer];
    r213 = [(id)r212 setBorderColor:r211];
    r214 = [r1->_avatarMicBadge setClipsToBounds:1];
    r215 = [r1->_avatarMicBadge setUserInteractionEnabled:0];
    r216 = [r1->_leftAvatarBtn addSubview:r1->_avatarMicBadge];
    r217 = [UIView new];
    r1->_inputPill = r217;
    r218 = [r1->_inputPill setBackgroundColor:r12];
    r219 = [r1->_inputPill layer];
    r220 = [(id)r219 setCornerRadius:22];
    r221 = [r1->_inputPill layer];
    r222 = [(id)r221 setCornerCurve:(*kCACornerCurveContinuous)];
    r223 = [r1->_inputPill layer];
    r224 = [(id)r223 setBorderWidth:1];
    r225 = [(id)r16 CGColor];
    r226 = [r1->_inputPill layer];
    r227 = [(id)r226 setBorderColor:r225];
    r228 = [r1->_composerView addSubview:r1->_inputPill];
    r229 = [UIButton buttonWithType:0];
    r1->_pillLeftMicBtn = r229;
    r230 = hook_or_fn_0x3a31e4(@"mic", r14, 0);
    r231 = [r1->_pillLeftMicBtn setImage:r230 forState:0];
    r232 = [r1->_pillLeftMicBtn addTarget:r1 action:@selector(handleVoiceTrigger) forControlEvents:64];
    r233 = [r1->_inputPill addSubview:r1->_pillLeftMicBtn];
    r234 = dark.length;
    if (!r234) goto label_0x39d9a0;
    r235 = [NSString stringWithFormat:@"为%@添加评论"];
    goto label_0x39d9ac;

label_0x39d9a0: ;

label_0x39d9ac: ;
    r236 = [UITextField new];
    r1->_inputField = r236;
    r237 = [r1->_inputField setTextColor:r13];
    r238 = [UIFont systemFontOfSize:14];
    r239 = [r1->_inputField setFont:r238];
    r240 = [UIFont systemFontOfSize:14];
    r241 = [NSDictionary dictionaryWithObjects:&local_0x100 forKeys:&local_0xf0 count:2];
    r242 = [[NSAttributedString alloc] initWithString:@"添加评论…" attributes:r241];
    r243 = [r1->_inputField setAttributedPlaceholder:r242];
    r244 = [r1->_inputField setReturnKeyType:7];
    r245 = [r1->_inputField setDelegate:r1];
    r246 = [r1->_inputField addTarget:r1 action:@selector(handleTextChanged) forControlEvents:0x20000];
    r247 = [r1->_inputPill addSubview:r1->_inputField];
    r248 = [UIButton buttonWithType:0];
    r1->_emojiToggleBtn = r248;
    r249 = hook_or_fn_0x3a31e4(@"emoji", r14, 0, @selector(handleTextChanged));
    r250 = [r1->_emojiToggleBtn setImage:r249 forState:0];
    r251 = [r1->_emojiToggleBtn addTarget:r1 action:@selector(toggleEmojiPanel) forControlEvents:64];
    r252 = [r1->_inputPill addSubview:r1->_emojiToggleBtn];
    r253 = [UIButton buttonWithType:0];
    r1->_photoBtn = r253;
    r254 = hook_or_fn_0x3a31e4(@"photo", r14, 0, @selector(toggleEmojiPanel));
    r255 = [r1->_photoBtn setImage:r254 forState:0];
    r256 = [r1->_photoBtn addTarget:r1 action:@selector(openPhotoPicker) forControlEvents:64];
    r257 = [r1->_inputPill addSubview:r1->_photoBtn];
    r258 = [UIButton buttonWithType:0];
    r1->_sendBtn = r258;
    r259 = [UIColor colorWithRed:0 green:@selector(openPhotoPicker) blue:64 alpha:v5];
    r260 = [r1->_sendBtn setBackgroundColor:r259];
    r261 = [r1->_sendBtn layer];
    r262 = [(id)r261 setCornerRadius:14];
    r263 = [r1->_sendBtn setTitle:@"↑" forState:0];
    r264 = [UIColor whiteColor];
    r265 = [r1->_sendBtn setTitleColor:r264 forState:0];
    r266 = [UIFont systemFontOfSize:r264 weight:0];
    r267 = [r1->_sendBtn titleLabel];
    r268 = [(id)r267 setFont:r266];
    r269 = [r1->_sendBtn setAlpha:0.0];
    r270 = [r1->_sendBtn setUserInteractionEnabled:0];
    r271 = [r1->_sendBtn addTarget:r1 action:@selector(handleSend) forControlEvents:64];
    r272 = [r1->_inputPill addSubview:r1->_sendBtn];
    r273 = [UIScrollView new];
    r1->_emojiPanel = r273;
    r274 = [r1->_emojiPanel setBackgroundColor:r12];
    r275 = [r1->_emojiPanel setHidden:1];
    r276 = [r1->_composerView addSubview:r1->_emojiPanel];
    r277 = [@[@"😂", @"❤️", @"🔥", @"😍", @"😭", @"😊", @"🙏", @"👍", @"🎉", @"✨", @"🥰", @"😎", /* +28 more */] count];
    if (0 >= r277) goto label_0x39dd50;
    r278 = [UIButton buttonWithType:0];
    r279 = [(id)r278 setTag:(0 + 0x1388)];
    r280 = [@[@"😂", @"❤️", @"🔥", @"😍", @"😭", @"😊", @"🙏", @"👍", @"🎉", @"✨", @"🥰", @"😎", /* +28 more */] objectAtIndexedSubscript:((0 + 0x1388) + -5000)];
    r281 = [(id)r278 setTitle:r280 forState:0];
    r282 = [UIFont systemFontOfSize:26];
    r283 = [(id)r278 titleLabel];
    r284 = [(id)r283 setFont:r282];
    r285 = [(id)r278 addTarget:r1 action:@selector(handleEmojiTap:) forControlEvents:64];
    r286 = [r1->_emojiPanel addSubview:r278];
    goto label_0x39dcb0;
    r287 = [UILabel new];
    r1->_tipToastLbl = r287;
    r288 = [UIFont systemFontOfSize:r278 weight:@selector(handleEmojiTap:)];
    r289 = [r1->_tipToastLbl setFont:r288];
    r290 = [UIColor whiteColor];
    r291 = [r1->_tipToastLbl setTextColor:r290];
    r292 = [UIColor colorWithRed:r290 green:@selector(handleEmojiTap:) blue:64 alpha:v5];
    r293 = [r1->_tipToastLbl setBackgroundColor:r292];
    r294 = [r1->_tipToastLbl setTextAlignment:1];
    r295 = [r1->_tipToastLbl layer];
    r296 = [(id)r295 setCornerRadius:14];
    r297 = [r1->_tipToastLbl setClipsToBounds:1];
    r298 = [r1->_tipToastLbl setAlpha:0.0];
    r299 = [r1->_sheetView addSubview:r1->_tipToastLbl];
    r300 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleSheetPan:)];
    r301 = [(id)r300 setDelegate:r1];
    r302 = [r1->_sheetView addGestureRecognizer:r300];
    r303 = NSNotificationCenter.defaultCenter;
    r304 = [(id)r303 addObserver:r1 selector:@selector(handleKeyboard:) name:(*UIKeyboardWillChangeFrameNotification) object:0];
    if ((*stack_chk_guard) != &local_0x60) goto label_0x39dec0;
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
    r1 = [self->_voiceTimer invalidate];
    r2 = [self->_audioRecorder stop];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 removeObserver:self];
    r5 = [super dealloc];
    return;
}

// [0x39df5c..0x39e0d8]
- (void)showTipToast:(id)showTipToast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    double d2 = 0.0, d8 = 0.0;
    r1 = showTipToast.length;
    if (!r1) goto label_0x39e0bc;
    r2 = [self tipToastLbl];
    r3 = [(id)r2 setText:showTipToast];
    r4 = [self sheetView];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, showTipToast);
    r7 = [self tipToastLbl];
    r8 = [(id)r7 sizeThatFits:showTipToast];
    r9 = [self composerView];
    r10 = [(id)r9 frame];
    r11 = DY_SDK_CALL(CGRectGetMinY, r10, showTipToast);
    r12 = [self tipToastLbl];
    r13 = [(id)r12 setFrame:CGRectMake((d8 - (d8 + -48)), -38, d2, 28)];
    r14 = [self sheetView];
    r15 = [self tipToastLbl];
    r16 = [(id)r14 bringSubviewToFront:r15];
    r17 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;

label_0x39e0bc: ;
    return;
}

// [0x39e0d8..0x39e110]
- (double)sheetHeightForBoundsH:(double)sheetHeightForBoundsH {
    DYVal r1;
    double d8 = 0.0;
    r1 = [self expandedSheet];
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
    r1 = [super layoutSubviews];
    if ((self->_dismissing & 1)) goto label_0x39eb68;
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self safeAreaInsets];
    r7 = [self bounds];
    r8 = [self dimView];
    r9 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
    r10 = [self sheetHeightForBoundsH:v2];
    r11 = [self sheetView];
    r12 = [(id)r11 setBounds:v2];
    r13 = [self sheetView];
    r14 = [(id)r13 setCenter:v2];
    r15 = [self grabberView];
    r16 = [(id)r15 setFrame:CGRectMake((d8 + -34), 15, 34, 2)];
    r17 = [self titleLbl];
    r18 = [(id)r17 setFrame:CGRectMake(24, 29, 34, 22)];
    r19 = [self replyTarget];
    r20 = [self pendingAttachImage];
    r21 = [self emojiPanelOpen];
    r22 = [self keyboardH];
    if (210 > 0.0) goto label_0x39e2d0;
    r23 = [self emojiPanelOpen];

label_0x39e2d0: ;
    r24 = [self keyboardH];
    ftmp25 = ((d13 - ((d14 + (((d10 + d12) + 42) + 56)) + d1)) - (d14 + (((d10 + d12) + 42) + 56)));
    r26 = [self composerView];
    r27 = [(id)r26 setFrame:CGRectMake(0.0, d1, 56, d3)];
    r28 = [self composerHairline];
    r29 = [(id)r28 setFrame:CGRectMake(0.0, 0.0, 56, d3)];
    r30 = [self replyTarget];
    r31 = [self replyBanner];
    r32 = [(id)r31 setHidden:(r30 == 0)];
    r33 = [self replyTarget];
    if (!r33) goto label_0x39e418;
    r34 = [self replyBanner];
    r35 = [(id)r34 setFrame:CGRectMake(0.0, 0.33, 56, 26)];
    r36 = [self replyBannerLbl];
    r37 = [(id)r36 setFrame:CGRectMake(16, 0.0, 56, 26)];
    r38 = [self replyCancelBtn];
    r39 = [(id)r38 setFrame:CGRectMake(-40, 0.0, 32, 26)];

label_0x39e418: ;
    r40 = [self pendingAttachImage];
    r41 = [self imagePreviewStrip];
    r42 = [(id)r41 setHidden:(r40 == 0)];
    r43 = [self pendingAttachImage];
    if (!r43) goto label_0x39e4dc;
    r44 = [self imagePreviewStrip];
    r45 = [(id)r44 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r46 = [self imagePreviewIV];
    r47 = [(id)r46 setFrame:CGRectMake(16, 7, 48, d3)];
    r48 = [self imageRemoveBtn];
    r49 = [(id)r48 setFrame:CGRectMake(52, 3, 18, 18)];

label_0x39e4dc: ;
    r50 = [self emojiRow];
    r51 = [(id)r50 setFrame:CGRectMake(0.0, d1, d2, 42)];
    r52 = [self emojiButtons];
    r53 = [(id)r52 count];
    if (!r53) goto label_0x39e588;

label_0x39e534: ;
    if (r53 == 0) goto label_0x39e588;
    r54 = [self emojiButtons];
    r55 = [(id)r54 objectAtIndexedSubscript:0];
    r56 = [(id)r55 setFrame:CGRectMake(d0, 2, d2, 38)];
    goto label_0x39e534;
    r57 = [self isRecordingVoice];
    r58 = [self leftAvatarBtn];
    r59 = [(id)r58 setHidden:r57];
    r60 = [self isRecordingVoice];
    r61 = [self voiceBar];
    r62 = [(id)r61 setHidden:r57];
    r63 = [self isRecordingVoice];
    r64 = [self inputPill];
    r65 = [(id)r64 setHidden:r63];
    r66 = [self isRecordingVoice];
    if (!r66) goto label_0x39e71c;
    r67 = [self voiceBar];
    r68 = [(id)r67 setFrame:CGRectMake(16, 6, d2, 38)];
    r69 = [self voicePulseDot];
    r70 = [(id)r69 setFrame:CGRectMake(16, 17, 10, 10)];
    r71 = [self voiceTimerLbl];
    r72 = [(id)r71 setFrame:CGRectMake(34, 0.0, 130, 10)];
    r73 = [self voiceBar];
    r74 = [(id)r73 bounds];
    r75 = DY_SDK_CALL(CGRectGetWidth, r74, r63);
    r76 = [self voiceSendBtn];
    r77 = [(id)r76 setFrame:CGRectMake(34, 8, 74, 28)];
    r78 = [self voiceSendBtn];
    r79 = [(id)r78 frame];
    r80 = DY_SDK_CALL(CGRectGetMinX, r79, r63);
    r81 = [self voiceCancelBtn];
    r82 = [(id)r81 setFrame:CGRectMake(34, 0.0, 46, 28)];
    goto label_0x39e9f8;

label_0x39e71c: ;
    r83 = [self leftAvatarBtn];
    r84 = [(id)r83 setFrame:CGRectMake(16, d1, d2, d3)];
    r85 = [self leftAvatarBtn];
    r86 = [(id)r85 bounds];
    r87 = [self myAvatarIV];
    r88 = [(id)r87 setFrame:CGRectMake(16, d1, d2, d3)];
    r89 = [self avatarMicBadge];
    r90 = [(id)r89 setHidden:1];
    r91 = [self avatarMicBadge];
    r92 = [(id)r91 setFrame:CGRectMake(26, 26, 18, 18)];
    r93 = [self inputPill];
    r94 = [(id)r93 setFrame:CGRectMake(68, 140, 18, 18)];
    r95 = [self pillLeftMicBtn];
    r96 = [(id)r95 setHidden:1];
    r97 = [self inputField];
    r98 = [(id)r97 text];
    r99 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r100 = [(id)r98 stringByTrimmingCharactersInSet:r99];
    r101 = [(id)r100 length];
    if (r101) goto label_0x39e890;
    r102 = [self pendingAttachImage];
    r103 = [self sendBtn];
    r104 = [(id)r103 setFrame:CGRectMake(-44, 8, 18, 28)];
    r105 = [self sendBtn];
    r106 = [(id)r105 setAlpha:0.0];
    r107 = [self sendBtn];
    r108 = [(id)r107 setUserInteractionEnabled:(r102 != 0)];
    r109 = [self photoBtn];
    r110 = [(id)r109 setFrame:CGRectMake((d15 + (d15 + -44)), 4, -8, 28)];
    r111 = [self photoBtn];
    r112 = [(id)r111 frame];
    r113 = DY_SDK_CALL(CGRectGetMinX, r112, (r102 != 0));
    r114 = [self emojiToggleBtn];
    r115 = [(id)r114 setFrame:CGRectMake((d15 + (d15 + -44)), 4, -8, 28)];
    r116 = [self emojiToggleBtn];
    r117 = [(id)r116 frame];
    r118 = DY_SDK_CALL(CGRectGetMinX, r117, (r102 != 0));
    r119 = [self inputField];
    r120 = [(id)r119 setFrame:CGRectMake(16, 4, -8, 28)];
    r121 = [self emojiPanelOpen];
    r122 = [self emojiPanel];
    r123 = [(id)r122 setHidden:(r102 != 0)];
    r124 = [self emojiPanelOpen];
    if (!r124) goto label_0x39eae0;
    r125 = [self emojiPanel];
    r126 = [(id)r125 setFrame:CGRectMake(0.0, 4, -8, 28)];

label_0x39ea68: ;
    r127 = [self emojiPanel];
    if (0 == 40) goto label_0x39eacc;
    r128 = [(id)r127 viewWithTag:(0 + 0x1388)];
    r129 = [(id)r128 setFrame:CGRectMake(d0, d1, d2, 42)];
    goto label_0x39ea68;

label_0x39eacc: ;
    r130 = [(id)r127 setContentSize:v2];
    r131 = [self tableView];
    r132 = [(id)r131 setFrame:CGRectMake(0.0, 64, d2, d3)];
    r133 = [self spinner];
    r134 = [(id)r133 setCenter:v2];
    r135 = [self emptyLbl];
    r136 = [(id)r135 setFrame:CGRectMake(24, 116, d2, 24)];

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
    r1 = [self layoutIfNeeded];
    r2 = [self sheetView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3);
    r5 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r2);
    r6 = [self sheetView];
    r7 = [(id)r6 setTransform:&local_0x50];
    r8 = [UIView animateWithDuration:0x20000 delay:&local_0x28 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x39ec30..0x39ece4]
- (void)dismissSelf {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    if ((self->_dismissing & 1)) goto label_0x39ece0;
    self->_dismissing = 1;
    r1 = [self cancelVoiceRecording];
    r2 = [self endEditing:1];
    r3 = [self sheetView];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, 1);
    r6 = [UIView animateWithDuration:0x10004 delay:&local_0x30 options:&local_0x8 animations:v5 completion:v6];

label_0x39ece0: ;
    return;
}

// [0x39ece4..0x39edc0]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d9 = 0.0;
    r1 = [UIPanGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, gestureRecognizerShouldBegin, r1, gestureRecognizerShouldBegin);
    if (!(r2 & 1)) goto label_0x39ed48;
    r3 = [self sheetView];
    r4 = [gestureRecognizerShouldBegin velocityInView:r3];
    if (gestureRecognizerShouldBegin <= d1) goto label_0x39ed50;
    goto label_0x39edac;

label_0x39ed48: ;
    goto label_0x39edb0;

label_0x39ed50: ;
    r5 = [1 sheetView];
    r6 = [gestureRecognizerShouldBegin locationInView:r5];
    if (d9 ls 64) goto label_0x39eda8;
    r7 = [1 tableView];
    r8 = [(id)r7 contentOffset];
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
    r1 = [self sheetView];
    r2 = [handleSheetPan translationInView:r1];
    r3 = [self sheetView];
    r4 = [handleSheetPan velocityInView:r3];
    r5 = [handleSheetPan state];
    if (r5 != 2) goto label_0x39ee70;
    if (d8 >= 0.0) goto label_0x39ef1c;
    r6 = [self expandedSheet];
    if ((r6 & 1)) goto label_0x39eff0;
    r7 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r6, r3);
    r8 = [self sheetView];
    r9 = [(id)r8 setTransform:&local_0x80];
    goto label_0x39ef84;
    r10 = [handleSheetPan state];
    if (r10 == 3) goto label_0x39ee88;
    r11 = [handleSheetPan state];
    if (r11 != 4) goto label_0x39eff0;

label_0x39ee88: ;
    if (d8 > 105) goto label_0x39ef8c;
    if (d9 > 620) goto label_0x39ef8c;
    r12 = [(id)r8 expandedSheet];
    if ((r12 & 1)) goto label_0x39eed4;
    if (d8 > -70) goto label_0x39ef98;
    if (d9 > -600) goto label_0x39ef98;

label_0x39eed4: ;
    goto label_0x39efec;

label_0x39ef1c: ;
    r13 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r14 = [(id)r8 sheetView];
    r15 = [(id)r14 setTransform:&local_0x80];
    r16 = [(id)r8 dimView];
    r17 = [(id)r16 setAlpha:((d8 / -420) + 1)];
    goto label_0x39eff0;

label_0x39ef8c: ;
    r18 = [(id)r16 dismissSelf];
    goto label_0x39eff0;
    r19 = [(id)r16 setExpandedSheet:1];
    r20 = [UIView animateWithDuration:0 delay:&local_0x28 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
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
    r1 = [handleKeyboard userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, v30, (*UIKeyboardFrameEndUserInfoKey));
    r6 = DY_SDK_CALL(CGRectGetMinY, r5, v30, (*UIKeyboardFrameEndUserInfoKey));
    r7 = [self setKeyboardH:(*UIKeyboardFrameEndUserInfoKey)];
    if (d8 <= 20) goto label_0x39f084;
    r8 = [self emojiPanelOpen];
    if (!r8) goto label_0x39f084;
    r9 = [self setEmojiPanelOpen:0];

label_0x39f084: ;
    r10 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x39f0bc..0x39f0d8]
- (void)handleTextChanged {
    DYVal r1;
    r1 = [self setNeedsLayout];
    [self layoutIfNeeded];
    return;
}

// [0x39f0d8..0x39f18c]
- (void)handleEmojiTap:(id)handleEmojiTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [handleEmojiTap titleForState:0];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x39f180;
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 impactOccurred];
    r5 = [self inputField];
    r6 = [(id)r5 text];
    r7 = [((r6 == 0) ? @"" : r6) stringByAppendingString:r1];
    r8 = [self inputField];
    r9 = [(id)r8 setText:r7];
    r10 = [self handleTextChanged];

label_0x39f180: ;
    return;
}

// [0x39f18c..0x39f220]
- (void)toggleEmojiPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v3;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self emojiPanelOpen];
    r4 = [self setEmojiPanelOpen:0];
    r5 = [self emojiPanelOpen];
    if (!r5) goto label_0x39f1d0;
    r6 = [self endEditing:1];
    goto label_0x39f1e8;

label_0x39f1d0: ;
    r7 = [self inputField];
    r8 = [(id)r7 becomeFirstResponder];

label_0x39f1e8: ;
    r9 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x39f220..0x39f324]
- (void)openPhotoPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self endEditing:1];
    r4 = [self setEmojiPanelOpen:0];
    r5 = hook_or_fn_0x3a2d8c(r4, 0);
    r6 = [(id)r5 rootViewController];

label_0x39f270: ;
    r7 = [(id)v0 presentedViewController];
    if (!r7) goto label_0x39f2a8;
    r8 = [(id)v0 presentedViewController];
    goto label_0x39f270;

label_0x39f2a8: ;
    if (!v0) goto label_0x39f318;
    r9 = [[PHPickerConfiguration alloc] init];
    r10 = [(id)r9 setSelectionLimit:1];
    r11 = [PHPickerFilter imagesFilter];
    r12 = [(id)r9 setFilter:r11];
    r13 = [(id)r9 setPreferredAssetRepresentationMode:1];
    r14 = [[PHPickerViewController alloc] initWithConfiguration:r9];
    r15 = [(id)r14 setDelegate:self];
    r16 = [(id)r14 setModalPresentationStyle:1];
    r17 = [(id)v0 presentViewController:r14 animated:1 completion:0];

label_0x39f318: ;
    return;
}

// [0x39f324..0x39f49c]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    DYVal v29;
    r1 = didFinishPicking.firstObject;
    r2 = [picker dismissViewControllerAnimated:1 completion:0];
    if (!r1) goto label_0x39f474;
    *(v29 - 0x58) = /* weak */ self;
    r3 = [(id)r1 itemProvider];
    r4 = [UIImage class];
    r5 = [(id)r3 canLoadObjectOfClass:r4];
    if (!r5) goto label_0x39f414;
    r6 = [UIImage class];
    r7 = [(id)r3 loadObjectOfClass:r6 completionHandler:&local_0x28];
    goto label_0x39f460;

label_0x39f414: ;
    r8 = [(id)r3 hasItemConformingToTypeIdentifier:@"public.image"];
    if (!r8) goto label_0x39f464;
    r9 = [(id)r3 loadDataRepresentationForTypeIdentifier:@"public.image" completionHandler:&local_0x0];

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
    r1 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerOriginalImage)];
    r2 = [imagePickerController dismissViewControllerAnimated:1 completion:&local_0x0];
    return;
}

// [0x39f510..0x39f518]
- (void)imagePickerControllerDidCancel:(id)imagePickerControllerDidCancel {
    [imagePickerControllerDidCancel dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x39f518..0x39f554]
- (void)clearPendingImage {
    DYVal r1, r2, r3, r4;
    r1 = [self setPendingAttachImage:0];
    r2 = [self imagePreviewIV];
    r3 = [(id)r2 setImage:0];
    r4 = [self setNeedsLayout];
    [self layoutIfNeeded];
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r2 = [(id)r1 impactOccurred];
    r3 = [self endEditing:1];
    r4 = [self setEmojiPanelOpen:0];
    r5 = [AVAudioSession sharedInstance];
    *(v29 - 0x18) = /* weak */ self;
    r6 = [(id)r5 requestRecordPermission:&local_0x0];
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
    r1 = [AVAudioSession sharedInstance];
    r2 = [(id)r1 setCategory:(*AVAudioSessionCategoryPlayAndRecord) withOptions:8 error:0];
    r3 = [(id)r1 setActive:1 error:0];
    r4 = DY_SDK_CALL(NSTemporaryDirectory, r3, v30, 1, 0);
    r5 = [NSDate date];
    r6 = [(id)r5 timeIntervalSince1970];
    r7 = [NSString stringWithFormat:@"dyins_voice_%lld.m4a"];
    r8 = [(id)r4 stringByAppendingPathComponent:r7];
    r9 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x48 count:4];
    r10 = [NSURL fileURLWithPath:r8];
    r11 = [[AVAudioRecorder alloc] initWithURL:r10 settings:r9 error:&local_0x40];
    r12 = [self setAudioRecorder:r11];
    r13 = [self audioRecorder];
    if (!(r13 != 0)) goto label_0x39f7c0;
    r14 = [self showTipToast:@"语音录制初始化失败"];
    goto label_0x39f88c;

label_0x39f7c0: ;
    r15 = [self audioRecorder];
    r16 = [(id)r15 record];
    r17 = [self setIsRecordingVoice:1];
    r18 = [self setVoiceSeconds:0];
    r19 = [self voiceTimerLbl];
    r20 = [(id)r19 setText:@"录音中 00:00"];
    r21 = [self voiceTimer];
    r22 = [(id)r21 invalidate];
    *&local_0x38 = /* weak */ self;
    r23 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x10 block:v4];
    r24 = [self setVoiceTimer:r23];
    r25 = [self setNeedsLayout];
    r26 = [self layoutIfNeeded];
    if ((*stack_chk_guard) != &hook_or_fn_0x3a2a90) goto label_0x39f8ac;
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
    r1 = [self voiceTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setVoiceTimer:0];
    r4 = [self audioRecorder];
    r5 = [(id)r4 isRecording];
    if (!r5) goto label_0x39f934;
    r6 = [self audioRecorder];
    r7 = [(id)r6 stop];
    r8 = [self setAudioRecorder:0];
    r9 = [self isRecordingVoice];
    if (!r9) goto label_0x39f964;
    r10 = [self setIsRecordingVoice:0];
    r11 = [self setNeedsLayout];
    [self layoutIfNeeded];
    return;

label_0x39f964: ;
    return;

label_0x39f934: ;
    return;
}

// [0x39f96c..0x39f9e4]
- (void)finishAndSendVoice {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self voiceSeconds];
    r2 = [self cancelVoiceRecording];
    r3 = [NSString stringWithFormat:@"[语音评论 %lds]"];
    r4 = [self inputField];
    r5 = [(id)r4 setText:r3];
    r6 = [self handleSend];
    return;
}

// [0x39f9e4..0x39faa8]
- (void)setReplyTargetItem:(id)replyTargetItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self setReplyTarget:replyTargetItem];
    if (!replyTargetItem) goto label_0x39fa44;
    r2 = [replyTargetItem nickname];
    r3 = [NSString stringWithFormat:@"正在回复 @%@"];
    goto label_0x39fa4c;

label_0x39fa44: ;

label_0x39fa4c: ;
    r4 = [self replyBannerLbl];
    r5 = [(id)r4 setText:@""];
    if (!replyTargetItem) goto label_0x39fa94;
    r6 = [self setNeedsLayout];
    r7 = [self layoutIfNeeded];
    r8 = [self inputField];
    r9 = [(id)r8 becomeFirstResponder];
    goto label_0x39fa9c;
    r10 = [(id)r8 setNeedsLayout];
    r11 = [(id)r8 layoutIfNeeded];

label_0x39fa9c: ;
    return;

label_0x39fa94: ;
    return;
}

// [0x39faa8..0x39fab0]
- (void)cancelReplyTarget {
    [self setReplyTargetItem:0];
    return;
}

// [0x39fab0..0x39fbac]
- (void)rebuildFlatRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self flatRows];
    r2 = [(id)r1 removeAllObjects];
    r3 = [self topComments];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x39fb94;

label_0x39faf8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x39fb08;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [self flatRows];
    r7 = [(id)r6 addObject:(*v8)[0]];
    r8 = [(*v8)[0] repliesExpanded];
    if (!r8) goto label_0x39fb80;
    r9 = [(*v8)[0] loadedReplies];
    r10 = [(id)r9 count];
    if (!r10) goto label_0x39fb80;
    r11 = [self flatRows];
    r12 = [(*v8)[0] loadedReplies];
    r13 = [(id)r11 addObjectsFromArray:r12];
    if ((0 + 1) < r4) goto label_0x39fafc;
    r14 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x39faf8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x39fba8;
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
    r1 = [self isLoading];
    if ((r1 & 1)) goto label_0x39fdac;
    r2 = [self awemeID];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x39fdac;
    if (!(loadCommentsReset & 1)) goto label_0x39fc40;
    r4 = [self setIsLoading:1];
    r5 = [self setCursor:0];
    r6 = [self setHasMore:1];
    r7 = [self emptyLbl];
    r8 = [(id)r7 setHidden:1];
    r9 = [self spinner];
    r10 = [(id)r9 startAnimating];
    goto label_0x39fc50;

label_0x39fc40: ;
    r11 = [(id)v0 hasMore];
    if (!r11) goto label_0x39fdac;
    r12 = [self setIsLoading:1];

label_0x39fc50: ;
    r13 = [self awemeID];
    r14 = [self cursor];
    r15 = [NSNumber numberWithLongLong:r14];
    r16 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:&local_0x68 count:6];
    *&local_0x60 = /* weak */ self;
    r17 = hook_or_fn_0x3a1c5c(0, @"/aweme/v2/comment/list/", r16, &local_0x0);
    if ((*stack_chk_guard) != &hook_or_fn_0x3a29d4) goto label_0x39fdbc;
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
    r1 = [self topComments];
    r2 = [(id)r1 removeAllObjects];

label_0x39fe18: ;
    r3 = [NSMutableSet set];
    r4 = [self topComments];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x39febc;

label_0x39fe5c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x39fe6c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x39fe6c: ;
    r7 = [v8[0] cid];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x39fea4;
    r9 = [v8[0] cid];
    r10 = [(id)r3 addObject:r9];
    if ((0 + 1) < r5) goto label_0x39fe60;
    r11 = [(id)r4 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x39fe5c;
    r12 = [applyLoadedCommentDicts countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r12) goto label_0x39ffc4;

label_0x39fed4: ;
    if ((*v8) == (*v8)) goto label_0x39fee4;
    r13 = DY_SDK_CALL(objc_enumerationMutation, applyLoadedCommentDicts);
    r14 = [self videoAuthorUID];
    r15 = hook_or_fn_0x3a1f98((*v8)[0], 0, 0, r14);
    if (!r15) goto label_0x39ffac;
    r16 = [(id)r15 cid];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x39ff5c;
    r18 = [(id)r15 cid];
    r19 = [(id)r3 containsObject:r18];
    if (!(r19 & 1)) goto label_0x39ff60;
    goto label_0x39ffac;

label_0x39ff60: ;
    r20 = [(id)r15 cid];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x39ff94;
    r22 = [(id)r15 cid];
    r23 = [(id)r3 addObject:r22];

label_0x39ff94: ;
    r24 = [self topComments];
    r25 = [(id)r24 addObject:r15];
    if ((0 + 1) < r12) goto label_0x39fed8;
    r26 = [applyLoadedCommentDicts countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r26) goto label_0x39fed4;
    r27 = hook_or_fn_0x3a25dc(json, @"cursor", &local_0x10, &local_0x90);
    r28 = [self cursor];
    if (r27 > r28) goto label_0x39fffc;
    r29 = [self cursor];
    r30 = applyLoadedCommentDicts.count;
    r31 = [self setCursor:(r30 + r29)];
    r32 = hook_or_fn_0x3a25dc(json, @"has_more", (r30 + r29), &local_0x90);
    if (r32 < 1) goto label_0x3a0028;
    r33 = applyLoadedCommentDicts.count;
    goto label_0x3a002c;

label_0x3a0028: ;

label_0x3a002c: ;
    r34 = [self setHasMore:v2];
    r35 = [self rebuildFlatRows];
    r36 = [self flatRows];
    r37 = [(id)r36 count];
    r38 = [self emptyLbl];
    r39 = [(id)r38 setHidden:(r37 != 0)];
    r40 = [self flatRows];
    r41 = [(id)r40 count];
    if (r41) goto label_0x3a00b0;
    r42 = [self emptyLbl];
    r43 = [(id)r42 setText:@"还没有评论，快来发表第一条评论"];

label_0x3a00b0: ;
    r44 = [self tableView];
    r45 = [(id)r44 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x3a00e8;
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
    r1 = [toggleExpandRepliesForItem isSubReply];
    if ((r1 & 1)) goto label_0x3a0180;
    r2 = [toggleExpandRepliesForItem loadingReplies];
    if ((r2 & 1)) goto label_0x3a0180;
    r3 = [toggleExpandRepliesForItem repliesExpanded];
    if (!r3) goto label_0x3a0134;
    goto label_0x3a0158;

label_0x3a0134: ;
    r4 = [toggleExpandRepliesForItem loadedReplies];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x3a0194;

label_0x3a0158: ;
    r6 = [(id)v0 setRepliesExpanded:v2];
    r7 = [self rebuildFlatRows];
    r8 = [self tableView];
    r9 = [(id)r8 reloadData];

label_0x3a017c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3a02e8;
    return;

label_0x3a0194: ;
    r10 = [(id)v0 cid];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x3a02e0;
    r12 = [(id)r8 awemeID];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x3a0180;
    r14 = [toggleExpandRepliesForItem setLoadingReplies:1];
    r15 = [(id)r8 tableView];
    r16 = [(id)r15 reloadData];
    r17 = [(id)r8 awemeID];
    r18 = [toggleExpandRepliesForItem cid];
    r19 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x38 count:5];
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
    r1 = [toggleLikeForItem cid];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3a04d4;
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 impactOccurred];
    r5 = [toggleLikeForItem userDigged];
    r6 = [toggleLikeForItem setUserDigged:0];
    r7 = [toggleLikeForItem diggCount];
    r8 = [toggleLikeForItem setDiggCount:0];
    if (!button) goto label_0x3a03f8;
    r9 = DY_SDK_CALL(CGAffineTransformMakeScale, r8, v30, 0, button);
    r10 = [button setTransform:&local_0x30];
    r11 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x3a03f8: ;
    r12 = [self tableView];
    r13 = [(id)r12 reloadData];
    r14 = [self awemeID];
    r15 = [toggleLikeForItem cid];
    r16 = [NSDictionary dictionaryWithObjects:(v29 - 0x58) forKeys:(v29 - 0x78) count:4];
    r17 = hook_or_fn_0x3a1c5c(0, @"/aweme/v1/comment/digg/", r16, 0);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3a04ec;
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
    r1 = [self inputField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [self pendingAttachImage];
    r6 = [(id)r4 length];
    if (r6) goto label_0x3a0574;
    if (!r5) goto label_0x3a0728;

label_0x3a0574: ;
    r7 = [self awemeID];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x3a0728;
    r9 = [(id)r4 length];
    if (r9) goto label_0x3a05ac;
    if (!r5) goto label_0x3a05ac;

label_0x3a05ac: ;
    r10 = [self inputField];
    r11 = [(id)r10 setText:@""];
    r12 = [self setPendingAttachImage:0];
    r13 = [self imagePreviewIV];
    r14 = [(id)r13 setImage:0];
    r15 = [self setEmojiPanelOpen:0];
    r16 = [self endEditing:1];
    r17 = [self replyTarget];
    r18 = [self setReplyTarget:0];
    r19 = [self setNeedsLayout];
    r20 = [self layoutIfNeeded];
    r21 = [self awemeID];
    r22 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x90) count:3];
    r23 = [NSMutableDictionary dictionaryWithDictionary:r22];
    if (!r17) goto label_0x3a0758;
    r24 = [(id)r17 cid];
    r25 = [(id)r24 length];
    if (((r25 == 0) & 1)) goto label_0x3a0758;
    r26 = [(id)r17 isSubReply];
    if (!r26) goto label_0x3a0730;
    r27 = [(id)r17 parentCID];
    r28 = [(id)r27 length];
    if (((r28 == 0) & 1)) goto label_0x3a0730;
    r29 = [(id)r17 parentCID];
    r30 = [(id)r23 setObject:r29 forKeyedSubscript:@"reply_id"];
    goto label_0x3a0738;

label_0x3a0728: ;
    goto label_0x3a0a64;

label_0x3a0730: ;

label_0x3a0738: ;
    r31 = [(id)r17 cid];
    r32 = [(id)r23 setObject:r31 forKeyedSubscript:@"reply_id"];

label_0x3a0758: ;
    r33 = [DIInsIGCommentItem new];
    r34 = [(id)r33 setNickname:@"我"];
    r35 = [(id)r34 setText:@"我"];
    r36 = [(id)r33 setLocalAttachImage:r5];
    r37 = [(id)r33 setTimeText:@"刚刚"];
    r38 = [(id)r33 setIsSubReply:(r17 != 0)];
    if (!(r17 != 0)) goto label_0x3a07d4;
    r39 = [(id)r17 isSubReply];
    if (!r39) goto label_0x3a07e4;
    r40 = [(id)r17 parentCID];
    goto label_0x3a07f4;

label_0x3a07d4: ;
    goto label_0x3a07fc;

label_0x3a07e4: ;
    r41 = [(id)r17 cid];

label_0x3a07f4: ;

label_0x3a07fc: ;
    r42 = [(id)r33 setParentCID:v0];
    if (!0) goto label_0x3a0810;

label_0x3a0810: ;
    if (!r39) goto label_0x3a0818;

label_0x3a0818: ;
    r43 = [NSMutableArray array];
    r44 = [(id)r33 setLoadedReplies:r43];
    if (!(r17 != 0)) goto label_0x3a08ec;
    r45 = [(id)r17 isSubReply];
    if (!r45) goto label_0x3a0918;
    r46 = [self topComments];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r47) goto label_0x3a0914;

label_0x3a0880: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3a0890;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x3a0890: ;
    r49 = [v8[0] cid];
    r50 = [(id)r17 parentCID];
    r51 = [(id)r49 isEqualToString:r50];
    if (r51) goto label_0x3a090c;
    if ((0 + 1) < r47) goto label_0x3a0884;
    r52 = [(id)r46 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r52) goto label_0x3a0880;
    goto label_0x3a0914;

label_0x3a08ec: ;
    r53 = [self topComments];
    r54 = [(id)r53 insertObject:r33 atIndex:0];
    goto label_0x3a0950;

label_0x3a0918: ;
    r55 = [(id)r53 loadedReplies];
    r56 = [(id)r55 insertObject:r33 atIndex:0];
    r57 = [(id)r53 replyTotal];
    r58 = [(id)r53 setReplyTotal:(r57 + 1)];
    r59 = [(id)r53 setRepliesExpanded:1];
    r60 = [self totalCount];
    r61 = [self setTotalCount:(r60 + 1)];
    r62 = [self onCountChanged];
    if (((r62 == 0) & 1)) goto label_0x3a09b0;
    r63 = [self onCountChanged];
    r64 = [self totalCount];
    r65 = (v8)(r63, r64, (r60 + 1), 0);

label_0x3a09b0: ;
    r66 = [self rebuildFlatRows];
    r67 = [self emptyLbl];
    r68 = [(id)r67 setHidden:1];
    r69 = [self tableView];
    r70 = [(id)r69 reloadData];
    *&local_0x58 = /* weak */ self;
    r71 = hook_or_fn_0x3a1c5c(1, @"/aweme/v1/comment/publish/", r23, &local_0x28);
    if ((*stack_chk_guard) != &hook_or_fn_0x3a1ac8) goto label_0x3a0a7c;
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
    r1 = [self handleSend];
    return 1;
}

// [0x3a0ab0..0x3a0adc]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self flatRows];
    r2 = [(id)r1 count];
    return r2;
}

// [0x3a0adc..0x3a0b80]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d0 = 0.0;
    r1 = [heightForRowAtIndexPath row];
    r2 = [self flatRows];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x3a0b64;
    r4 = [self flatRows];
    r5 = [heightForRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = tableView.bounds;
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, v30, r5, heightForRowAtIndexPath);
    r9 = [DIInsIGCommentRowCell heightForItem:r6 width:heightForRowAtIndexPath];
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
    r1 = [tableView dequeueReusableCellWithIdentifier:@"igcm" forIndexPath:cellForRowAtIndexPath];
    r2 = [cellForRowAtIndexPath row];
    r3 = [self flatRows];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x3a0d38;
    r5 = [self flatRows];
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [self darkMode];
    r9 = [(id)r1 configureWithItem:r7 dark:r8];
    *(v29 - 0x70) = /* weak */ self;
    r10 = [(id)r1 setOnAuthorTap:&local_0x78];
    r11 = [(id)r1 setOnReplyTap:&local_0x50];
    r12 = [(id)r1 setOnExpandTap:&local_0x28];
    r13 = [(id)r1 setOnLikeTap:&local_0x0];
    r14 = [cellForRowAtIndexPath row];
    r15 = [self flatRows];
    r16 = [(id)r15 count];
    if (r14 < (r16 - 4)) goto label_0x3a0d1c;
    r17 = [self hasMore];
    if (!r17) goto label_0x3a0d1c;
    r18 = [self isLoading];
    if ((r18 & 1)) goto label_0x3a0d20;
    r19 = [self loadCommentsReset:0];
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

// [0x3a1764..0x3a186c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
