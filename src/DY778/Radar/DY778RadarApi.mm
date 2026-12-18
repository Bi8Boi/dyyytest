// ============================================================================
//  DY778RadarApi.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarApi : NSObject
//  Layout    : Binary Class @ 0x886498 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 5 methods, 24 helper/hook funcs
//  Class Refs: AWEIMUserDBManager, AWESearchUserManager, DY778RadarLinkResolver, DY778RadarLookupRequest, DY778RadarNetwork, HTSServiceCenter, NSArray, NSCharacterSet (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x30b350..0x30b4bc]
DYVal hook_or_fn_0x30b350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = [arg0[0x20] current];
    if (!(r1 & 1)) goto label_0x30b394;
    if (!arg2) goto label_0x30b3a0;
    r2 = hook_or_fn_0x30dd20(arg2, arg1, arg2, v30);
    if (!r2) goto label_0x30b398;
    r3 = [arg0[0x20] rawPage:0 cursor:@(9007199261256542)];
    goto label_0x30b4ac;

label_0x30b394: ;
    r4 = [arg0[0x20] finish:0 error:arg2];
    goto label_0x30b4ac;

label_0x30b3a0: ;
    r5 = [(id)arg1 objectForKeyedSubscript:@"count"];
    r6 = [(id)r5 unsignedIntegerValue];
    r7 = [arg0[0x20] recognized];
    r8 = [arg0[0x20] setRecognized:(r7 + r6)];
    r9 = [(id)arg1 objectForKeyedSubscript:@"profile"];
    r10 = [(id)r9 objectForKeyedSubscript:@"uid"];
    r11 = hook_or_fn_0x312eb0(r10, @"uid");
    if (!r11) goto label_0x30b424;
    r12 = [arg0[0x20] profile:r9];
    goto label_0x30b4a8;

label_0x30b424: ;
    if (arg0[0x30] hi 1) goto label_0x30b4a0;
    r13 = [(id)arg1 objectForKeyedSubscript:@"more"];
    r14 = [(id)r13 boolValue];
    if (!(r14 & 1)) goto label_0x30b49c;
    r15 = [(id)arg1 objectForKeyedSubscript:@"cursor"];
    r16 = [(id)r15 longLongValue];
    r17 = [arg0[0x28] longLongValue];
    if (r16 <= r17) goto label_0x30b4a0;
    r18 = [arg0[0x20] nativePage:(arg0[0x30] + 1)];
    goto label_0x30b4a8;

label_0x30b4a0: ;
    r19 = [arg0[0x20] rawPage:0 cursor:@(9007199261256542)];
    return arg1;

label_0x30b398: ;
label_0x30b49c: ;
label_0x30b4a8: ;
label_0x30b4ac: ;
    return (DYVal)DYVal();
}

// [0x30b4bc..0x30b558]
DYVal hook_or_fn_0x30b4bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg2;
}

// [0x30b558..0x30b5a4]
DYVal hook_or_fn_0x30b558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x312bd4(arg0[0x20], @"task", arg2, arg3);
    r2 = hook_or_fn_0x31301c(r1, @"cancel", NSArray0__struct, arg3);
    return r1;
}

// [0x30b5a4..0x30b7e0] // Refs: NSDictionary, NSError, NSNumber
DYVal hook_or_fn_0x30b5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard, v30;
    return (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    if (!arg0[0x38]) goto label_0x30b6d0;
    r1 = [arg0[0x20] current];
    if (!(r1 & 1)) goto label_0x30b6d0;
    r2 = [NSError class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x30b704;
    if (!arg0[0x28]) goto label_0x30b704;
    r4 = hook_or_fn_0x313cb0(502, @"抖音搜索回调格式不可识别。", arg2, arg3);
    if (r4) goto label_0x30b70c;
    r5 = hook_or_fn_0x312bd4(*(arg0 + 0x48), @"userArray", arg2, arg3);
    r6 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r7 = [arg0[0x20] handle];
    r8 = hook_or_fn_0x30eb58(r6, r7, &local_0x0, &local_0x8);
    if (!0) goto label_0x30b71c;
    return (arg0[0x40][0x10])(arg0[0x40], 0, 0, &local_0x8);
    goto label_0x30b7c0;

label_0x30b6d0: ;
    r9 = hook_or_fn_0x313cb0(-999, @"用户搜索已暂停。");
    return (arg0[0x40][0x10])(arg0[0x40], 0, r9);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x30b7dc;
    return r9;
    if (!0) goto label_0x30b618;

label_0x30b70c: ;
    return (r9[0x40][0x10])(r9[0x40], 0, 0);
    goto label_0x30b7c8;
    r10 = [(id)r8 mutableCopy];
    r11 = hook_or_fn_0x312bd4(arg0[0x40], @"hasMore", 0);
    r12 = [(id)r11 boolValue];
    r13 = [NSNumber numberWithBool:r12];
    r14 = [(id)r10 setObject:r13 forKeyedSubscript:@"more"];
    r15 = hook_or_fn_0x312bd4(arg0[0x40], @"cursor", r13, @"more");
    r16 = hook_or_fn_0x312dd4(r15, @"cursor", r13, @"more");
    r17 = [(id)r10 setObject:((r16 == 0) ? @(9007199261256542) : r16) forKeyedSubscript:@"cursor"];
    return (r9[0x40][0x10])(r9[0x40], r10, 0, @"cursor");
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x30b7dc;
    return 0;

label_0x30b7dc: ;

label_0x30b618: ;
label_0x30b704: ;
label_0x30b71c: ;
label_0x30b7c0: ;
label_0x30b7c8: ;
    return (DYVal)DYVal();
}

// [0x30b7e0..0x30b80c]
DYVal hook_or_fn_0x30b7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 7, arg3);
}

// [0x30b80c..0x30b888] // Refs: DY778RadarLinkResolver
DYVal hook_or_fn_0x30b80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [DY778RadarLinkResolver new];
    r2 = [(id)r1 open:arg0[0x20] current:arg2 completion:arg1];
    return &local_0x8;
}

// [0x30b888..0x30b8d4]
DYVal hook_or_fn_0x30b888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg2) goto label_0x30b8bc;
    r1 = [arg0[0x20] current];
    if (!(r1 & 1)) goto label_0x30b8bc;
    r2 = [arg0[0x20] profile:arg1];
    goto label_0x30b8c4;

label_0x30b8bc: ;
    r3 = [arg0[0x20] finish:0 error:arg2];
    return arg1;

label_0x30b8c4: ;
    return (DYVal)DYVal();
}

// [0x30b8d4..0x30b8dc]
DYVal hook_or_fn_0x30b8d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] cancel];
}

// [0x30b8dc..0x30b8e0]
DYVal hook_or_fn_0x30b8dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] finish:arg1 error:arg2];
}

// [0x30b8e0..0x30baa4] // Refs: DY778RadarNetwork
DYVal hook_or_fn_0x30b8e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal v1;
    r1 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r2 = hook_or_fn_0x312d38(r1, arg1, @"uid", arg3);
    r3 = [(id)arg0 objectForKeyedSubscript:@"secUID"];
    r4 = hook_or_fn_0x312d38(r3, arg1, @"secUID", arg3);
    r5 = [(id)r2 length];
    if (r5) goto label_0x30b95c;
    r6 = [(id)r4 length];
    if (!r6) goto label_0x30ba5c;
    r7 = [(id)r2 length];
    if (!r7) goto label_0x30b980;
    r8 = hook_or_fn_0x312eb0(r2, arg1, @"secUID", arg3);
    if (!r8) goto label_0x30ba5c;
    r9 = [(id)r2 isEqual:@"0"];
    if ((r9 & 1)) goto label_0x30ba5c;
    r10 = [(id)r4 length];
    if (!r10) goto label_0x30b994;
    r11 = hook_or_fn_0x30e360(r4, arg1, @"0", arg3);
    if (!(r11 & 1)) goto label_0x30ba5c;

label_0x30b994: ;
    r12 = [@{@"source": @"other_profile"} mutableCopy];
    r13 = [(id)r2 length];
    if (!r13) goto label_0x30b9bc;
    r14 = [(id)r12 setObject:r2 forKeyedSubscript:@"user_id"];
    r15 = [(id)r4 length];
    if (!r15) goto label_0x30b9d4;
    r16 = [(id)r12 setObject:r4 forKeyedSubscript:@"sec_user_id"];
    r17 = [DY778RadarNetwork shared];
    r18 = hook_or_fn_0x30abc0(@"/aweme/v1/user/profile/other/", r4, @"sec_user_id");
    r19 = [(id)r17 get:r18 parameters:r12 owner:arg2 completion:&local_0x8];
    goto label_0x30ba80;

label_0x30ba5c: ;
    r20 = hook_or_fn_0x313cb0(400, @"用户标识无效，请重新输入。");
    return (arg3[0x10])(arg3, 0, r20);
    return arg0;

label_0x30b95c: ;
label_0x30b980: ;
label_0x30b9bc: ;
label_0x30b9d4: ;
label_0x30ba80: ;
    return (DYVal)DYVal();
}

// [0x30baa4..0x30bb08]
DYVal hook_or_fn_0x30baa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (!arg2) goto label_0x30bacc;
    goto label_0x30baec;

label_0x30bacc: ;
    r1 = hook_or_fn_0x30f548(0, &local_0x8);

label_0x30baec: ;
    return (arg0[0x30][0x10])(arg0[0x30], r1, 0);
    return 0;
}

// [0x30c460..0x30cbf8] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x30c460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x100, local_0x118, local_0x130, local_0x1b0, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x30c4ec;
    r3 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"data", v30);
    if (!(r5 & 1)) goto label_0x30c4f4;
    r6 = [(id)arg1 objectForKeyedSubscript:@"data"];
    goto label_0x30c4fc;

label_0x30c4ec: ;
    goto label_0x30c500;
    r7 = hook_or_fn_0x312ca0(arg1, @[@"aweme_list", @"awemes"]);
    if (!arg2) goto label_0x30c530;
    goto label_0x30cae4;
    r8 = [NSArray class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x30cac4;
    r10 = [NSMutableArray array];
    r11 = [NSMutableSet set];
    r12 = [(id)r7 countByEnumeratingWithState:&local_0xc0 objects:&local_0x130 count:16];
    if (!r12) goto label_0x30ca18;

label_0x30c5b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x30c5cc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x30c5cc: ;
    r14 = hook_or_fn_0x312ca0(v8[0], @[@"aweme_id", @"itemID"]);
    r15 = hook_or_fn_0x312d38(r14, @[@"aweme_id", @"itemID"]);
    r16 = hook_or_fn_0x312eb0(r15, @[@"aweme_id", @"itemID"]);
    if (!r16) goto label_0x30c994;
    r17 = hook_or_fn_0x312bd4(v8[0], @"author");
    r18 = hook_or_fn_0x313370(r17, @"author");
    r19 = hook_or_fn_0x312bd4(v8[0], @"video");
    r20 = hook_or_fn_0x312ca0(v8[0], @[@"desc", @"descriptionString"]);
    r21 = hook_or_fn_0x312d38(r20, @[@"desc", @"descriptionString"]);
    r22 = [(id)r21 length];
    if (r22 < 0x9c5) goto label_0x30c6d0;
    r23 = [(id)r21 substringToIndex:0x9c4];
    r24 = [(id)r23 stringByAppendingString:@"…"];

label_0x30c6d0: ;
    r25 = [((r18 == 0) ? NSDictionary0__struct : r18) objectForKeyedSubscript:@"name"];
    r26 = hook_or_fn_0x312d38(r25, @"name");
    r27 = [((r18 == 0) ? NSDictionary0__struct : r18) objectForKeyedSubscript:@"avatar"];
    r28 = hook_or_fn_0x312d38(r27, @"avatar");
    r29 = [((r18 == 0) ? NSDictionary0__struct : r18) objectForKeyedSubscript:@"handle"];
    r30 = hook_or_fn_0x312d38(r29, @"handle");
    r31 = [((r18 == 0) ? NSDictionary0__struct : r18) objectForKeyedSubscript:@"uid"];
    r32 = hook_or_fn_0x312d38(r31, @"uid");
    r33 = [((r18 == 0) ? NSDictionary0__struct : r18) objectForKeyedSubscript:@"secUID"];
    r34 = hook_or_fn_0x312d38(r33, @"secUID");
    r35 = hook_or_fn_0x312ca0(v8[0], @[@"create_time", @"createTime"], @"secUID");
    r36 = hook_or_fn_0x312dd4(r35, @[@"create_time", @"createTime"], @"secUID");
    r37 = [@"https://www.douyin.com/video/" stringByAppendingString:r15];
    r38 = hook_or_fn_0x312ca0(r19, @[@"cover", @"origin_cover"], r15);
    r39 = hook_or_fn_0x313b08(r38, @[@"cover", @"origin_cover"], r15);
    r40 = hook_or_fn_0x312ca0(v8[0], @[@"aweme_type", @"awemeType"], r15);
    r41 = hook_or_fn_0x312dd4(r40, @[@"aweme_type", @"awemeType"], r15);
    r42 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:&local_0x1b0 count:11];
    goto label_0x30c998;

label_0x30c994: ;
    if (!0) goto label_0x30caf4;
    r43 = [0 objectForKeyedSubscript:@"id"];
    r44 = [(id)r36 containsObject:r43];
    if ((r44 & 1)) goto label_0x30c9f8;
    r45 = [0 objectForKeyedSubscript:@"id"];
    r46 = [(id)r36 addObject:r45];
    r47 = [(id)r10 addObject:0];
    if ((0 + 1) < r12) goto label_0x30c5bc;
    r48 = [(id)r38 countByEnumeratingWithState:&local_0xc0 objects:&local_0x130 count:16];
    if (r48) goto label_0x30c5b4;
    r49 = [v8[0] objectForKeyedSubscript:@"max_cursor"];
    r50 = hook_or_fn_0x312dd4(r49, @"max_cursor", &local_0x130);
    r51 = [v8[0] objectForKeyedSubscript:@"has_more"];
    r52 = hook_or_fn_0x312dd4(r51, @"has_more", &local_0x130);
    if (!r52) goto label_0x30ca98;
    r53 = [(id)r52 boolValue];
    if (!r53) goto label_0x30cb28;
    if (!r50) goto label_0x30ca98;
    r54 = [(id)r50 isEqual:g_data_0x76b708];
    if (!r54) goto label_0x30cb28;

label_0x30ca98: ;
    r55 = hook_or_fn_0x313cb0(502, @"喜欢列表分页暂不可用，保留上次基线。");
    return (g_data_0x76b710[0x10])(g_data_0x76b710, 0, r55);
    goto label_0x30cbb4;

label_0x30cac4: ;
    r56 = hook_or_fn_0x313cb0(502, @"喜欢列表暂不可读，保留上次记录。");
    return (r55[0x28][0x10])(r55[0x28], 0, r56);
    if (r48) goto label_0x30cbd0;
    goto label_0x30cbcc;

label_0x30caf4: ;
    r57 = hook_or_fn_0x313cb0(502, @"喜欢作品资料不完整，保留上次基线。");
    return (v8[0x28][0x10])(v8[0x28], 0, r57);
    goto label_0x30cbbc;

label_0x30cb28: ;
    if (r38) goto label_0x30cb54;

label_0x30cb54: ;
    r58 = [(id)r57 boolValue];
    r59 = [NSNumber numberWithBool:r58];
    r60 = [NSDictionary dictionaryWithObjects:&local_0x118 forKeys:&local_0x100 count:3];
    return (r55[0x28][0x10])(r55[0x28], r60, 0, &local_0x100);

label_0x30cbb4: ;

label_0x30cbcc: ;
    if ((*stack_chk_guard) != v8) goto label_0x30cbf4;
    return r55[0x28];

label_0x30cbf4: ;

label_0x30c4f4: ;
label_0x30c4fc: ;
label_0x30c500: ;
label_0x30c530: ;
label_0x30c5bc: ;
label_0x30c998: ;
label_0x30c9f8: ;
label_0x30ca18: ;
label_0x30cae4: ;
label_0x30cbbc: ;
label_0x30cbd0: ;
    return (DYVal)DYVal();
}

// [0x30cbf8..0x30cc60]
DYVal hook_or_fn_0x30cbf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg2) goto label_0x30cc20;
    goto label_0x30cc3c;

label_0x30cc20: ;
    r1 = [(id)arg1 objectForKeyedSubscript:@"users"];

label_0x30cc3c: ;
    r2 = (arg0[0x20][0x10])(arg0[0x20], r1, arg2);
    if (arg2) goto label_0x30cc50;
    return arg1;

label_0x30cc50: ;
    return (DYVal)DYVal();
}

// [0x30cc60..0x30cf94] // GlobalBlock struct @ 0x747088 | Refs: AWEIMUserDBManager, HTSServiceCenter, NSArray
DYVal __global_block_invoke_0x30cc60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x88, local_0xc0;
    DYVal stack_chk_guard, v29, v8, w1;
    r1 = [@[@"sharedInstance", @"defaultManager", @"manager"] countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe8) count:16];
    if (!r1) goto label_0x30cd14;

label_0x30ccc8: ;

label_0x30cccc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x30ccdc;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedInstance", @"defaultManager", @"manager"]);

label_0x30ccdc: ;
    r3 = hook_or_fn_0x31301c(DY_SDK_CALL(NSClassFromString, @"AWEIMUserDBManager"), v8[0], NSArray0__struct);
    if (r3) goto label_0x30cd90;
    if ((0 + 1) < r1) goto label_0x30cccc;
    r4 = [@[@"sharedInstance", @"defaultManager", @"manager"] countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe8) count:16];
    if (r4) goto label_0x30ccc8;

label_0x30cd14: ;
    r5 = hook_or_fn_0x31301c(DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), @"defaultCenter", NSArray0__struct);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMUserDBManager")) goto label_0x30cd80;
    r6 = [NSArray arrayWithObjects:(v29 - 0xf0) count:1];
    r7 = hook_or_fn_0x31301c(r5, @"getService:", r6, 1);
    if (r7) goto label_0x30cd88;
    r8 = [DY_SDK_CALL(NSClassFromString, @"AWEIMUserDBManager") new];
    if (!r8) goto label_0x30cf48;

label_0x30cd90: ;
    r9 = hook_or_fn_0x21179c();
    r10 = hook_or_fn_0x211e74(r9);
    r11 = (&local_0x88[0x10])(&local_0x88);
    if (!(r11 & 1)) goto label_0x30cee0;
    r12 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0);
    r13 = DY_SDK_CALL(dispatch_async, r12, &local_0x0);
    goto label_0x30cf08;

label_0x30cee0: ;
    r14 = hook_or_fn_0x313cb0(-999, @"联系人仍在切换账号，请稍后刷新。");
    return (v8)(arg1, 0, r14);
    if ((*stack_chk_guard) != v8) goto label_0x30cf74;
    return 0;

label_0x30cf48: ;
    r15 = hook_or_fn_0x313cb0(503, @"当前抖音版本的联系人服务不可用。");
    return (v8)(arg1, 0, r15);
    goto label_0x30cf24;

label_0x30cf74: ;
    if (w1 != 1) goto label_0x30cf90;
    r16 = DY_SDK_CALL(objc_begin_catch);
    r17 = DY_SDK_CALL(objc_end_catch, r16);
    goto label_0x30cd88;

label_0x30cf90: ;
    r18 = __Unwind_Resume();

label_0x30cd80: ;
label_0x30cd88: ;
label_0x30cf08: ;
label_0x30cf24: ;
    return (DYVal)DYVal();
}

// [0x30cf94..0x30d008]
DYVal hook_or_fn_0x30cf94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x312bd4(arg0[0x20], @"currentDataBaseUid", arg2, arg3);
    r2 = hook_or_fn_0x312d38(r1, @"currentDataBaseUid", arg2, arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x30cff4;
    r4 = [(id)r2 isEqual:arg0[0x28]];
    if (!r4) goto label_0x30cff4;
    r5 = hook_or_fn_0x211eb8(r4, @"currentDataBaseUid", arg0[0x28], arg3);
    goto label_0x30cff8;

label_0x30cff4: ;
    return 0;

label_0x30cff8: ;
    return (DYVal)DYVal();
}

// [0x30d008..0x30d0d0] // Refs: NSArray
DYVal hook_or_fn_0x30d008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v30;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x30d03c;
    r3 = [(id)arg1 copy];
    goto label_0x30d040;

label_0x30d03c: ;
    r4 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0);
    r5 = DY_SDK_CALL(dispatch_async, r4, &local_0x8);
    return arg1;

label_0x30d040: ;
    return (DYVal)DYVal();
}

// [0x30d0d0..0x30d2b4] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x30d0d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x50, local_0x8;
    DYVal cond, stack_chk_guard, v30;
    return (arg0[0x28][0x10])(arg0[0x28], v30, arg2, arg3);
    if (!arg0[0x28]) goto label_0x30d14c;
    r1 = hook_or_fn_0x31301c(arg0[0x20], @"localContactList", NSArray0__struct, arg3);
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, NSArray0__struct, arg3);
    r4 = [((cond != 0) ? r1 : 0) count];
    if (!r4) goto label_0x30d154;
    r5 = [((cond != 0) ? r1 : 0) copy];
    goto label_0x30d214;

label_0x30d14c: ;
    goto label_0x30d220;

label_0x30d154: ;
    r6 = hook_or_fn_0x312f84(arg0[0x20], @"localContactListWithReadScene:", "@", "q");
    if (!r6) goto label_0x30d20c;

label_0x30d17c: ;
    if (0 == 7) goto label_0x30d20c;
    r7 = [NSNumber numberWithInteger:0];
    r8 = [NSArray arrayWithObjects:&local_0x50 count:1];
    r9 = hook_or_fn_0x31301c(arg0[0x20], @"localContactListWithReadScene:", r8, 1);
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, r8, 1);
    if (!(r11 & 1)) goto label_0x30d200;
    r12 = [(id)r9 count];
    if (r12) goto label_0x30d29c;

label_0x30d200: ;
    goto label_0x30d17c;
    r13 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x30d2b0;
    return r9;
    r14 = [(id)r9 copy];
    goto label_0x30d214;

label_0x30d2b0: ;

label_0x30d20c: ;
label_0x30d214: ;
label_0x30d220: ;
label_0x30d29c: ;
    return (DYVal)DYVal();
}

// [0x30d2b4..0x30d2dc]
DYVal hook_or_fn_0x30d2b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
}

// [0x30d2dc..0x30d454] // Refs: NSArray
DYVal hook_or_fn_0x30d2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal stack_chk_guard, v20, v21, v29, v8;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!(arg0[0x30] & 1)) goto label_0x30d3ec;
    r1 = [arg0[0x20] count];
    if (r1) goto label_0x30d424;
    r2 = hook_or_fn_0x312f84(arg0[0x28], @"localContactListWithReadScene:completion:", "v", "q@");
    if (!r2) goto label_0x30d424;
    r3 = [&local_0x8 copy];
    r4 = [NSArray arrayWithObjects:(v29 - 0x38) count:2];
    r5 = hook_or_fn_0x31301c(v20, @"localContactListWithReadScene:completion:", r4, 2);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x30d450;
    return v21;

label_0x30d3ec: ;
    r6 = hook_or_fn_0x313cb0(-999, @"联系人读取已暂停。");
    return (r3[0x38][0x10])(r3[0x38], 0, r6);
    if ((*stack_chk_guard) != r3[0x38][0x10]) goto label_0x30d450;
    return r6;

label_0x30d424: ;
    if ((*stack_chk_guard) != v8) goto label_0x30d450;
    return (r6[0x40][0x10])(r6[0x40], r6[0x20], r6[0x40][0x10]);

label_0x30d450: ;
    return (DYVal)DYVal();
}

// [0x30d454..0x30d4d0]
DYVal hook_or_fn_0x30d454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x30d4d0..0x30d4f4]
DYVal hook_or_fn_0x30d4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
}

// [0x30d4f4..0x30d54c]
DYVal hook_or_fn_0x30d4f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!(arg0[0x30] & 1)) goto label_0x30d528;
    if (arg0[0x20]) goto label_0x30d51c;

label_0x30d51c: ;
    return (v0[0x10])(v0[0x10]);

label_0x30d528: ;
    r1 = hook_or_fn_0x313cb0(-999, @"联系人读取已暂停。");
    return (arg0[0x38][0x10])(arg0[0x38], 0, r1);
    return r1;
}

// [0x30d54c..0x30da50] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x30d54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x100, local_0x30, local_0x40, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    return (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    if (!(arg0[0x38] & 1)) goto label_0x30d584;
    r1 = [arg0[0x20] count];
    if (!r1) goto label_0x30d5b0;
    goto label_0x30d76c;

label_0x30d584: ;
    r2 = hook_or_fn_0x313cb0(-999, @"联系人读取已暂停。");
    return (arg0[0x40][0x10])(arg0[0x40], 0, r2);
    if ((*stack_chk_guard) != arg0[0x40][0x10]) goto label_0x30da4c;
    return r2;
    r3 = hook_or_fn_0x312f84(r2[0x28], @"fetchFriendAndFollowedUsersWithLimits:readScene:", "@", "qq");
    if (!r3) goto label_0x30d73c;
    r4 = [@[0x801e10, @(9007199261256542), 0x801e40] countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x30d730;

label_0x30d60c: ;

label_0x30d610: ;
    if ((*v8) == (*arg0[0x40][0x10])) goto label_0x30d628;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[0x801e10, @(9007199261256542), 0x801e40]);

label_0x30d628: ;
    r6 = [@[@(9007199261256542), @(9007199261256542)] countByEnumeratingWithState:&local_0xc0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x30d700;

label_0x30d658: ;

label_0x30d65c: ;
    if ((*v8) == (*v8)) goto label_0x30d674;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@(9007199261256542), @(9007199261256542)]);

label_0x30d674: ;
    r8 = [NSArray arrayWithObjects:&local_0x30 count:2];
    r9 = hook_or_fn_0x31301c(r2[0x28], @"fetchFriendAndFollowedUsersWithLimits:readScene:", r8, 2);
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, r8, 2);
    if (!(r11 & 1)) goto label_0x30d6d8;
    r12 = [(id)r9 count];
    if (r12) goto label_0x30d744;
    if ((0 + 1) < r6) goto label_0x30d65c;
    r13 = [@[@(9007199261256542), @(9007199261256542)] countByEnumeratingWithState:&local_0xc0 objects:&local_0x40 count:16];
    if (r13) goto label_0x30d658;

label_0x30d700: ;
    if ((v8[0] + 1) < v8) goto label_0x30d610;
    r14 = [@[0x801e10, @(9007199261256542), 0x801e40] countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe0) count:16];
    if (r14) goto label_0x30d60c;
    goto label_0x30d74c;

label_0x30d73c: ;
    goto label_0x30d754;
    r15 = [(id)r9 copy];
    if (r15) goto label_0x30d764;

label_0x30d76c: ;
    if (!r2[0x20]) goto label_0x30d9f4;
    return (r2[0x38][0x10])(r2[0x38]);
    if (!r2[0x38]) goto label_0x30d9f4;
    r16 = [NSMutableArray array];
    r17 = [NSMutableArray array];
    r18 = [NSMutableSet set];
    r19 = [r2[0x20] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r19) goto label_0x30d984;

label_0x30d7f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x30d808;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r2[0x20]);

label_0x30d808: ;
    r21 = hook_or_fn_0x313370(v8[0]);
    if (!r21) goto label_0x30d8ac;
    r22 = [(id)r21 objectForKeyedSubscript:@"uid"];
    r23 = [(id)r22 isEqual:r2[0x30]];
    if (!r23) goto label_0x30d850;

label_0x30d848: ;
    goto label_0x30d8ac;
    r24 = [(id)r21 objectForKeyedSubscript:@"uid"];
    r25 = [(id)r18 containsObject:r24];
    if ((r25 & 1)) goto label_0x30d8ac;
    r26 = hook_or_fn_0x312bd4(v8[0], @"blockStatus", r24);
    r27 = hook_or_fn_0x312dd4(r26, @"blockStatus", r24);
    r28 = [(id)r27 boolValue];
    if (!(r28 & 1)) goto label_0x30d8bc;
    if ((0 + 1) < r19) goto label_0x30d7fc;
    goto label_0x30d974;
    r29 = [(id)r21 objectForKeyedSubscript:@"uid"];
    r30 = [(id)r18 addObject:r29];
    r31 = [(id)r16 addObject:r21];
    r32 = hook_or_fn_0x312bd4(v8[0], @"followStatus", r21);
    r33 = hook_or_fn_0x312dd4(r32, @"followStatus", r21);
    r34 = [(id)r33 integerValue];
    if (r34 != 2) goto label_0x30d968;
    r35 = hook_or_fn_0x312bd4(v8[0], @"followerStatus", r21);
    r36 = hook_or_fn_0x312dd4(r35, @"followerStatus", r21);
    r37 = [(id)r36 integerValue];
    if (r37 != 1) goto label_0x30d8ac;
    r38 = [(id)r17 addObject:r21];
    goto label_0x30d8ac;
    goto label_0x30d848;

label_0x30d974: ;
    r39 = [r2[0x20] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r39) goto label_0x30d7f8;
    r40 = [NSDictionary dictionaryWithObjects:&local_0x100 forKeys:&local_0xc0 count:2];
    if (!r40) goto label_0x30d9f8;
    goto label_0x30da1c;

label_0x30d9f4: ;

label_0x30d9f8: ;
    r41 = hook_or_fn_0x313cb0(502, @"联系人尚未就绪，可先打开抖音消息页，再返回刷新。");

label_0x30da1c: ;
    return (r40[0x40][0x10])(r40[0x40], 0, r41);
    if (!1) goto label_0x30da30;
    if ((*stack_chk_guard) != r40[0x40][0x10]) goto label_0x30da4c;
    return r2[0x20];

label_0x30da4c: ;

label_0x30d5b0: ;
label_0x30d6d8: ;
label_0x30d730: ;
label_0x30d744: ;
label_0x30d74c: ;
label_0x30d754: ;
label_0x30d764: ;
label_0x30d7fc: ;
label_0x30d850: ;
label_0x30d8ac: ;
label_0x30d8bc: ;
label_0x30d968: ;
label_0x30d984: ;
label_0x30da30: ;
    return (DYVal)DYVal();
}

// [0x30da50..0x30dd20] // Refs: NSArray, NSError
DYVal hook_or_fn_0x30da50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x60, local_0x80;
    DYVal stack_chk_guard, v0, v10, v8, v9;
    r1 = [NSError class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30dce0;

label_0x30da98: ;
    if (!arg0) goto label_0x30dcf0;
    if (v9 hi 3) goto label_0x30dcf0;
    r3 = [(id)arg0 code];
    r4 = [v10[0xba0] numberWithInteger:r3];
    r5 = [(id)arg0 userInfo];
    r6 = [(id)r5 objectForKeyedSubscript:@"status_code"];
    r7 = [(id)arg0 userInfo];
    r8 = [(id)r7 objectForKeyedSubscript:@"statusCode"];
    r9 = [(id)arg0 userInfo];
    r10 = [(id)r9 objectForKeyedSubscript:@"httpStatus"];
    r11 = [NSArray arrayWithObjects:&local_0x60 count:4];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (!r12) goto label_0x30dc80;

label_0x30dbb8: ;
    if (@selector(instances) == @selector(iconOnlyMode)) goto label_0x30dbd4;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, @selector(instances)[0], @selector(integerValue));
    if (!(r14 & 1)) goto label_0x30dc20;
    r15 = [@selector(instances)[0] integerValue];
    if ((r15 - 0x191) != 28) goto label_0x30dc2c;
    if (r15 != -0x3e7) goto label_0x30dc24;
    goto label_0x30dc30;

label_0x30dc20: ;

label_0x30dc24: ;
    goto label_0x30dc30;

label_0x30dc2c: ;

label_0x30dc30: ;
    if ((v0 - 0x191) hi 28) goto label_0x30dc50;
    if ((v0 - 0x191) != 28) goto label_0x30dce8;

label_0x30dc50: ;
    if (v0 == -0x3e7) goto label_0x30dce8;
    if ((0 + 1) < r12) goto label_0x30dbc8;
    r16 = [(id)r11 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (r16) goto label_0x30dbb8;
    r17 = [(id)arg0 userInfo];
    r18 = [(id)r17 objectForKeyedSubscript:&local_0x20];
    r19 = [NSError class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, &local_0x20, &local_0x80);
    goto label_0x30da98;

label_0x30dce0: ;
    goto label_0x30dcf8;
    if ((*stack_chk_guard) != v8) goto label_0x30dd1c;
    return v0;

label_0x30dd1c: ;

label_0x30dbc8: ;
label_0x30dbd4: ;
label_0x30dc80: ;
label_0x30dce8: ;
label_0x30dcf0: ;
label_0x30dcf8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RadarApi

@implementation DY778RadarApi

// [0x30bb08..0x30bb1c]
+ (void)profile:(id)profile owner:(id)owner completion:(id /* block */)completion {
    hook_or_fn_0x30b8e0(profile, 0, owner, completion);
    return;
}

// [0x30bb1c..0x30bb2c]
+ (void)resolveHandle:(id)resolveHandle owner:(id)owner completion:(id /* block */)completion {
    [self resolveInput:resolveHandle mode:0 owner:owner completion:completion];
    return;
}

// [0x30bb2c..0x30c00c]
+ (void)resolveInput:(id)resolveInput mode:(NSInteger)mode owner:(id)owner completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x20, local_0x28, local_0x30;
    DYVal stack_chk_guard, v0, w1;
    r1 = [DY778RadarLookupRequest new];
    r2 = hook_or_fn_0x21179c(r1, resolveInput, mode);
    r3 = [(id)r1 setAccount:r2];
    r4 = hook_or_fn_0x211e74(r2, r2, mode);
    r5 = [(id)r1 setAccountGeneration:r4];
    r6 = [(id)r1 setOwner:owner];
    r7 = [(id)r1 setCompletion:completion];
    r8 = hook_or_fn_0x312d38(resolveInput, completion, mode);
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [(id)r8 stringByTrimmingCharactersInSet:r9];
    if (mode == 2) goto label_0x30bca8;
    if (mode == 1) goto label_0x30bc74;
    if (mode) goto label_0x30bcbc;
    r11 = [(id)r10 hasPrefix:@"@"];
    if (!r11) goto label_0x30bc28;
    r12 = [(id)r10 substringFromIndex:1];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x30bcdc;
    r14 = [(id)r12 length];
    if (r14 hi 64) goto label_0x30bcdc;
    r15 = hook_or_fn_0x30e2f8(r12, @"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-", 1, mode);
    if (!r15) goto label_0x30bcdc;
    r16 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x28 count:1];
    goto label_0x30bca0;

label_0x30bc74: ;
    r17 = hook_or_fn_0x30e288(r12);
    if (!r17) goto label_0x30bcfc;
    r18 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x28 count:1];

label_0x30bca0: ;
    goto label_0x30bd20;
    r19 = [(id)r12 length];
    if (!r19) goto label_0x30bcbc;
    r20 = [(id)r12 length];
    if (r20 ls 0x2000) goto label_0x30bde0;

label_0x30bcbc: ;
    r21 = hook_or_fn_0x313cb0(400, @"请选择查找方式并输入对应内容。");
    goto label_0x30bd18;

label_0x30bcdc: ;
    r22 = hook_or_fn_0x313cb0(400, @"请输入主页显示的完整抖音号，不是昵称。");
    goto label_0x30bd18;

label_0x30bcfc: ;
    r23 = hook_or_fn_0x313cb0(400, @"请输入 4 至 24 位数字的用户 UID。");

label_0x30bd18: ;
    if (!0) goto label_0x30bd64;
    r24 = [(id)r1 current];
    if (!(r24 & 1)) goto label_0x30bd64;
    if (!mode) goto label_0x30bd94;
    r25 = [0 objectForKeyedSubscript:@"uid"];
    if (!r25) goto label_0x30bec8;
    goto label_0x30bef0;
    r26 = [(id)r1 finish:0 error:v0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x30bff0;
    return;

label_0x30bd94: ;
    r27 = [0 objectForKeyedSubscript:@"handle"];
    r28 = [(id)r1 setHandle:r27];
    r29 = [DY_SDK_CALL(NSClassFromString, @"AWESearchUserManager") new];
    r30 = [(id)r1 setManager:r29];
    r31 = [(id)r1 nativePage:0];
    goto label_0x30bd6c;

label_0x30bde0: ;
    r32 = [NSRegularExpression regularExpressionWithPattern:@"https?://[^\\s<>\"']+" options:1 error:0];
    r33 = [(id)v0 length];
    r34 = [(id)r32 matchesInString:v0 options:0 range:0];
    r35 = [(id)r34 count];
    if (r35 != 1) goto label_0x30befc;
    r36 = [(id)r34 firstObject];
    r37 = [(id)r36 range];
    r38 = [(id)v0 substringWithRange:r37];
    r39 = [NSCharacterSet characterSetWithCharactersInString:@"。，、；！!？?）)】]}>；;”’"];
    r40 = [(id)r38 length];
    if (!r40) goto label_0x30bf24;
    r41 = [(id)r38 length];
    r42 = [(id)r38 characterAtIndex:(r41 - 1)];
    r43 = [(id)r39 characterIsMember:r42];
    if (!r43) goto label_0x30bf24;
    r44 = [(id)r38 length];
    r45 = [(id)r38 substringToIndex:(r44 - 1)];
    goto label_0x30be80;

label_0x30bec8: ;
    r46 = [(id)r45 objectForKeyedSubscript:@"secUID"];
    if (((r46 == 0) & 1)) goto label_0x30bf8c;
    r47 = [(id)r1 profile:r45];
    goto label_0x30bd6c;

label_0x30befc: ;
    r48 = hook_or_fn_0x313cb0(400, @"请粘贴一条主页分享链接，或包含该链接的分享文案。");
    goto label_0x30bfe4;

label_0x30bf24: ;
    r49 = [NSURL URLWithString:r45];
    r50 = hook_or_fn_0x30e62c(r49, &local_0x20, r45);
    if (!r50) goto label_0x30bfd0;
    r51 = [(id)r50 mutableCopy];
    r52 = [(id)r49 absoluteString];
    r53 = [(id)r51 setObject:r52 forKeyedSubscript:@"url"];
    goto label_0x30bfd4;

label_0x30bf8c: ;
    r54 = [(id)r51 objectForKeyedSubscript:@"url"];
    r55 = [NSURL URLWithString:r54];
    r56 = [(id)r1 link:r55];
    goto label_0x30bd6c;

label_0x30bfd0: ;
    goto label_0x30bd20;

label_0x30bff0: ;
    if (w1 != 1) goto label_0x30c008;
    r57 = DY_SDK_CALL(objc_begin_catch);
    r58 = DY_SDK_CALL(objc_end_catch, r57);
    goto label_0x30bdd4;

label_0x30c008: ;
    r59 = __Unwind_Resume();

label_0x30bc28: ;
label_0x30bca8: ;
label_0x30bd20: ;
label_0x30bd64: ;
label_0x30bd6c: ;
label_0x30bdd4: ;
label_0x30be80: ;
label_0x30bef0: ;
label_0x30bfd4: ;
label_0x30bfe4: ;
    return;
}

// [0x30c00c..0x30c09c]
+ (void)friendsForOwner:(id)friendsForOwner completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [DY778RadarNetwork shared];
    r2 = [(id)r1 perform:@"AWEIMUserDBManager.localContactList" owner:friendsForOwner start:__global_block_0x30cc60 completion:&local_0x8];
    return;
}

// [0x30c09c..0x30c460]
+ (void)likes:(id)likes cursor:(id)cursor owner:(id)owner completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x40;
    DYVal stack_chk_guard, v0, v1;
    r1 = [likes objectForKeyedSubscript:@"uid"];
    r2 = hook_or_fn_0x312eb0(r1, @"uid", cursor);
    if (!(r2 & 1)) goto label_0x30c1ac;
    r3 = [likes objectForKeyedSubscript:@"uid"];
    r4 = hook_or_fn_0x30b0c8(r3, @"uid", cursor);
    r5 = hook_or_fn_0x312f34(r4, @"pageSize", @(9007199261256542), cursor);
    r6 = hook_or_fn_0x312f34(r4, @"count", @(9007199261256542), cursor);
    r7 = hook_or_fn_0x312f34(r4, @"maxCursor", cursor, cursor);
    r8 = hook_or_fn_0x312f34(r4, @"minCursor", @(9007199261256542), cursor);
    r9 = hook_or_fn_0x31301c(r4, @"likeRequestURL", NSArray0__struct, cursor);
    r10 = [NSURL class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, NSArray0__struct, cursor);
    if (!(r11 & 1)) goto label_0x30c1d4;
    r12 = [(id)r9 absoluteString];
    goto label_0x30c1e4;

label_0x30c1ac: ;
    r13 = hook_or_fn_0x313cb0(400, @"账号标识无效，请重新添加。");
    (completion[0x10])(completion, 0, r13);
    return;
    goto label_0x30c438;

label_0x30c1d4: ;
    r14 = hook_or_fn_0x312d38(r9);

label_0x30c1e4: ;
    r15 = [NSURL URLWithString:v0];
    r16 = [(id)r15 scheme];
    r17 = [(id)r16 isEqualToString:@"https"];
    if (!(r17 & 1)) goto label_0x30c244;
    r18 = [(id)r15 host];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x30c248;
    goto label_0x30c274;

label_0x30c248: ;
    r20 = [(id)v0 hasPrefix:@"/aweme/"];
    r21 = hook_or_fn_0x30abc0(((r20 != 0) ? v0 : @"/aweme/v1/aweme/favorite/"), @"/aweme/");
    r22 = [cursor longLongValue];
    r23 = [NSNumber numberWithInt:(r22 == 0)];
    r24 = [NSArray arrayWithObjects:&local_0x40 count:1];
    r25 = hook_or_fn_0x31301c(r13, @"paramsIsRefresh:", r24, 1);
    r26 = [NSDictionary class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, r24, 1);
    if (!(r27 & 1)) goto label_0x30c2f4;
    r28 = [(id)r25 mutableCopy];
    goto label_0x30c308;

label_0x30c2f4: ;
    r29 = [NSMutableDictionary dictionary];

label_0x30c308: ;
    r30 = [likes objectForKeyedSubscript:@"uid"];
    r31 = [(id)v0 setObject:r30 forKeyedSubscript:@"user_id"];
    r32 = [(id)v0 setObject:@(9007199261256542) forKeyedSubscript:@"count"];
    r33 = [(id)v0 setObject:cursor forKeyedSubscript:@"max_cursor"];
    r34 = [(id)v0 setObject:@(9007199261256542) forKeyedSubscript:@"min_cursor"];
    r35 = [likes objectForKeyedSubscript:@"secUID"];
    r36 = hook_or_fn_0x312d38(r35, @"secUID", @"min_cursor");
    r37 = [(id)r36 length];
    if (!r37) goto label_0x30c3c4;
    r38 = [likes objectForKeyedSubscript:@"secUID"];
    r39 = [(id)v0 setObject:r38 forKeyedSubscript:@"sec_user_id"];
    r40 = [DY778RadarNetwork shared];
    r41 = [(id)r40 get:r21 parameters:v0 owner:owner completion:&local_0x10];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x30c45c;
    return;

label_0x30c45c: ;

label_0x30c244: ;
label_0x30c274: ;
label_0x30c3c4: ;
label_0x30c438: ;
    return;
}

@end
